import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'lat_lng.dart';
import 'place.dart';
import 'uploaded_file.dart';
import '/backend/backend.dart';
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/backend/supabase/supabase.dart';
import '/auth/firebase_auth/auth_util.dart';

bool itemInCart(
  ProductsWithDetailsRow? product,
  List<CartItemsDetailsRow>? cartItems,
) {
// Check if productItem or cartItems are null
  if (product == null || cartItems == null) {
    return false;
  }

  // Iterate through each cart item
  for (final cartItem in cartItems) {
    // Check if the cart item's ID matches the product ID
    if (cartItem.productId == product.id) {
      return true;
    }
  }

  // Return false if no matching item is found
  return false;
}

double getPromocodeDiscountAmountWithoutPairs(
  CartSummaryRow cartSummary,
  bool useBonuses,
  PromocodeStruct promocode,
  String countryIso,
) {
  if (promocode == null) {
    return 0;
  }

  // Сумма НЕпарных товаров (с учётом ISKRA!)
  final double nonPairedSum = useBonuses
      ? (countryIso == 'RU'
          ? cartSummary.nonPairedSumMinusIskraRub ?? 0 // ← С ISKRA!
          : cartSummary.nonPairedSumMinusIskraByn ?? 0) // ← С ISKRA!
      : (countryIso == 'RU'
          ? cartSummary.nonPairedSumRub ?? 0
          : cartSummary.nonPairedSumByn ?? 0);

  if (nonPairedSum <= 0) {
    return 0;
  }

  double discountAmount = nonPairedSum * (promocode.discount / 100.0);

  // Округление
  if (countryIso == 'RU') {
    discountAmount = discountAmount.roundToDouble();
  } else {
    discountAmount = double.parse(discountAmount.toStringAsFixed(2));
  }

  return discountAmount;
}

double totalAfterPromocodesWithoutPairs(
  CartSummaryRow cartSummary,
  bool useBonuses,
  PromocodeStruct promocode,
  String countryIso,
) {
  // 1. Общая сумма (с учётом ISKRA)
  final double totalSum = useBonuses
      ? (countryIso == 'RU'
          ? cartSummary.totalSumMinusIskraRub ?? 0
          : cartSummary.totalSumMinusIskraByn ?? 0)
      : (countryIso == 'RU'
          ? cartSummary.totalSumRub ?? 0
          : cartSummary.totalSumByn ?? 0);

  // 2. Сумма НЕпарных товаров (с учётом ISKRA!)
  final double nonPairedSum = useBonuses
      ? (countryIso == 'RU'
          ? cartSummary.nonPairedSumMinusIskraRub ?? 0
          : cartSummary.nonPairedSumMinusIskraByn ?? 0)
      : (countryIso == 'RU'
          ? cartSummary.nonPairedSumRub ?? 0
          : cartSummary.nonPairedSumByn ?? 0);

  // 3. Логирование
  print('=== totalAfterPromocodeWithoutPairs ===');
  print('useBonuses: $useBonuses');
  print('countryIso: $countryIso');
  print('totalSum: $totalSum');
  print('nonPairedSum: $nonPairedSum');
  print('nonPairedSumMinusIskraRub: ${cartSummary.nonPairedSumMinusIskraRub}');
  print('nonPairedSumRub: ${cartSummary.nonPairedSumRub}');
  print('promocode: ${promocode?.discount}');

  // 3. Сумма парных товаров
  final double pairedSum = totalSum - nonPairedSum;

  // 4. Применяем промокод ТОЛЬКО к непарным товарам
  double subtotal = totalSum;

  if (promocode != null && nonPairedSum > 0) {
    final double discountRate = promocode.discount / 100.0;
    final double discountedNonPaired = nonPairedSum * (1 - discountRate);
    subtotal = discountedNonPaired + pairedSum;
    print('discountRate: $discountRate');
    print('discountedNonPaired: $discountedNonPaired');
    print('pairedSum: $pairedSum');
    print('subtotal before rounding: $subtotal');
  }

  // 5. Округление
  if (countryIso == 'RU') {
    subtotal = subtotal.roundToDouble();
  } else {
    subtotal = double.parse(subtotal.toStringAsFixed(2));
  }

  print('final subtotal: $subtotal');
  print('======================================');

  return subtotal;
}

int sumOrderCartItemsRub(List<CartItemsDetailsRow> cartItems) {
  int sum = 0;
  for (var item in cartItems) {
    // если есть готовая сумма в валюте (sumPositionCur) — берём её,
    // иначе считаем как fallback (priceCur * count)
    final pos = (item.sumPositionCur != null)
        ? item.sumPositionCur!
        : ((item.priceCur ?? 0) * (item.count ?? 0));
    // Округляем до ближайшего целого и аккумулируем
    sum += pos.round();
  }
  return sum;
}

String appendAppartmentToAddressSdek(
  String address,
  String? appartment,
) {
// Регэксп для удаления квартир, этажей, подъездов в конце строки
  final cleanAddress = address
      .replaceAll(RegExp(r'(,\s*(кв\.|подъезд|этаж)\s*\d+)+$'), '')
      .trim();

  final parts = <String>[];

  if (appartment != null && appartment.trim().isNotEmpty) {
    parts.add("кв. $appartment");
  }

  if (parts.isEmpty) {
    return cleanAddress;
  }

  return "$cleanAddress, ${parts.join(', ')}";
}

List<ProductsWithDetailsRow>? searchProductView(
  String search,
  List<ProductsWithDetailsRow>? products,
) {
  if (products == null || products.isEmpty) return null;

  String normalize(String input) {
    return input.toLowerCase().replaceAll(RegExp(r'[^a-z0-9а-яё]'), '');
  }

  // Разбиваем запрос на слова и нормализуем
  final queryWords = search
      .trim()
      .toLowerCase()
      .split(RegExp(r'\s+'))
      .map(normalize)
      .where((w) => w.isNotEmpty)
      .toList();

  if (queryWords.isEmpty) return products;

  return products.where((product) {
    // Нормализуем сразу все поля, убирая пробелы и спецсимволы
    final name = normalize(product.name ?? '');
    final color = normalize(product.color ?? '');
    final subcategory = normalize(product.subcategoryName ?? '');

    final allFields = [name, color, subcategory];

    // Каждое слово запроса должно встречаться хотя бы в одном из полей
    return queryWords
        .every((qWord) => allFields.any((field) => field.contains(qWord)));
  }).toList();
}

int findCartItemIndex(
  List<CartItemStruct> cartItems,
  int productID,
) {
  for (int i = 0; i < cartItems.length; i++) {
    if (cartItems[i].productId == productID) {
      return i;
    }
  }
  return -1; // если не найдено
}

String separatedNumber(double price) {
  String s = price.toStringAsFixed(2);

  // Разделяем целую часть и копейки
  List<String> parts = s.split('.');
  String intPart = parts[0];
  String fracPart = parts[1];

  // Разделяем тысячи пробелами только если число >= 1000
  if (intPart.length > 3) {
    intPart = intPart.replaceAllMapped(
        RegExp(r'(\d)(?=(\d{3})+(?!\d))'), (match) => '${match.group(0)} ');
  }

  // Собираем обратно целую часть с копейками через запятую
  return '$intPart,$fracPart';
}

int sumToPayRub(
  double sumCart,
  double? delivery,
  int? discount,
  double currencyRate,
) {
// 1. Если доставка null, считаем 0
  final double deliveryCost = delivery ?? 0.0;

  // 2. Если скидка null, считаем 0%
  final double discountPercent = (discount ?? 0) / 100.0;

  // 3. Применяем скидку к сумме корзины (в рублях)
  final double discountedCart = sumCart * (1 - discountPercent);

  // 4. Итоговая сумма = корзина + доставка
  final double total = discountedCart + deliveryCost;

  // 5. Возвращаем целое число (округляем до ближайшего)
  return total.round();
}

double sumOrderCartItemDetails(List<CartItemsDetailsRow> cartItems) {
  double sum = 0;
  for (var item in cartItems) {
    // если уже есть рассчитанная сумма — берем её
    final pos = (item.sumPosition != null)
        ? item.sumPosition!
        : ((item.price ?? 0) * (item.count ?? 0));
    sum += pos;
  }

  // округляем до двух знаков
  return double.parse(sum.toStringAsFixed(2));
}

double sumOrderCartIDouble(List<CartItemsDetailsRow> cartItems) {
// get sum of all cartItems (price*count)
  double sum = 0;
  for (var item in cartItems) {
    sum += item.price! * item.count!;
  }

  return sum;
}

double sumToDouble(String sum) {
// безопасно парсим строку в double, если не получилось — 0.0
  final parsed = double.tryParse(sum) ?? 0.0;

  // округляем до 2 знаков после запятой через умножение/деление
  return (parsed * 100).roundToDouble() / 100;
}

int calculateBonus(
  double sum,
  int rate,
  String countryIso,
  double bynRubRate,
) {
  final sumInByn = countryIso.toUpperCase() == 'RU' ? sum / bynRubRate : sum;
  final bonus = (sumInByn * rate / 100).round();
  return bonus;
}

bool isExactAddressYandex(List<dynamic>? json) {
  if (json != null && json.isNotEmpty) {
    final geoObject = json[0]['GeoObject'];
    final precision =
        geoObject['metaDataProperty']?['GeocoderMetaData']?['precision'];

    return precision == 'exact';
  }
  return false;
}

bool checkExistingAddressUnique(
  String fullAddress,
  List<AddressesRow>? addresses,
) {
  if (addresses == null) return false;

  for (final address in addresses) {
    if (address.fullAddress == fullAddress) {
      return false;
    }
  }

  return true;
}

double getLatYandex(dynamic json) {
  if (json != null && json['GeoObject'] != null) {
    final point = json['GeoObject']['Point'];
    if (point != null) {
      final pos = point['pos'];
      if (pos != null && pos is String) {
        final parts = pos.split(' ');
        if (parts.length == 2) {
          final lat = double.tryParse(parts[1]); // Вторая часть — latitude
          if (lat != null) {
            return lat;
          }
        }
      }
    }
  }
  return 0.0;
}

double getLngYandex(dynamic json) {
  if (json != null && json['GeoObject'] != null) {
    final point = json['GeoObject']['Point'];
    if (point != null) {
      final pos = point['pos'];
      if (pos != null && pos is String) {
        final parts = pos.split(' ');
        if (parts.length == 2) {
          final lng = double.tryParse(parts[0]); // Первая часть — longitude
          if (lng != null) {
            return lng;
          }
        }
      }
    }
  }
  return 0.0;
}

String appendAppartmentToAddress(
  String address,
  String? appartment,
  String? stairwell,
  String? floor,
) {
// Регэксп для удаления квартир, этажей, подъездов в конце строки
  final cleanAddress = address
      .replaceAll(RegExp(r'(,\s*(кв\.|подъезд|этаж)\s*\d+)+$'), '')
      .trim();

  final parts = <String>[];

  if (appartment != null && appartment.trim().isNotEmpty) {
    parts.add("кв. $appartment");
  }

  if (stairwell != null && stairwell.trim().isNotEmpty) {
    parts.add("подъезд $stairwell");
  }

  if (floor != null && floor.trim().isNotEmpty) {
    parts.add("этаж $floor");
  }

  if (parts.isEmpty) {
    return cleanAddress;
  }

  return "$cleanAddress, ${parts.join(', ')}";
}

String trimCityLine(String fullAddress) {
  final parts = fullAddress.split(',').map((p) => p.trim()).toList();

  // Удаляем "Россия" или "Беларусь"
  if (parts.isNotEmpty && (parts[0] == 'Россия' || parts[0] == 'Беларусь')) {
    parts.removeAt(0);
  }

  // Удаляем регион, если это не федеральный город
  const federalCities = ['Москва', 'Санкт-Петербург', 'Севастополь'];
  final regionPattern = RegExp(
    r'^(Республика\s.+|.+(край|область|округ|АО|РФ))$',
    caseSensitive: false,
  );
  if (parts.isNotEmpty &&
      !federalCities.contains(parts[0]) &&
      regionPattern.hasMatch(parts[0])) {
    parts.removeAt(0);
  }

  // Возьмём первые 2–3 части, чтобы получить: Город, улица, дом
  final resultParts = <String>[];
  for (var part in parts) {
    resultParts.add(part);
    if (RegExp(r'\d').hasMatch(part)) {
      break;
    }
  }

  return resultParts.join(', ');
}

String trimAddress(String fullAddress) {
// Разбиваем по запятым и убираем лишние пробелы
  final parts = fullAddress.split(',').map((p) => p.trim()).toList();

  // Если первый элемент — "Россия", убираем его
  if (parts.isNotEmpty && parts[0] == 'Россия') {
    parts.removeAt(0);
  }

  // Регулярка для регионов: Республика, край, область, округ
  final regionPattern = RegExp(
    r'^(Республика\s.+|.+(край|область|округ|АО|РФ))$',
    caseSensitive: false,
  );

  // Если теперь первый элемент попал под регион, удаляем
  if (parts.isNotEmpty && regionPattern.hasMatch(parts[0])) {
    parts.removeAt(0);
  }

  // Собираем обратно в строку
  return parts.join(', ');
}

String trimAppartmentLine(String? fullAddress) {
  if (fullAddress == null || fullAddress.trim().isEmpty) return '';

  final parts = fullAddress.split(',').map((p) => p.trim()).toList();

  if (parts.isNotEmpty && parts[0] == 'Россия') {
    parts.removeAt(0);
  }

  const federalCities = ['Москва', 'Санкт-Петербург', 'Севастополь'];
  final regionPattern = RegExp(
      r'^(Республика\s.+|.+(край|область|округ|АО|РФ))$',
      caseSensitive: false);

  if (parts.isNotEmpty &&
      !federalCities.contains(parts[0]) &&
      regionPattern.hasMatch(parts[0])) {
    parts.removeAt(0);
  }

  final houseIndex = parts.indexWhere((part) => RegExp(r'\d').hasMatch(part));
  if (houseIndex == -1 || houseIndex + 1 >= parts.length) return '';

  final afterHouse = parts.sublist(houseIndex + 1);
  return afterHouse.join(', ');
}

int sumOrderToInt(double sumOrder) {
  return (sumOrder * 100).round();
}

double calculateDeliveryCost(
  List<DeliveryRulesRow>? deliveryRules,
  double orderSum,
  String deliveryType,
  bool isPro,
  String countryIso,
) {
  if (deliveryRules == null || deliveryRules.isEmpty) {
    return 0.00;
  }

  DeliveryRulesRow? rule;
  try {
    rule = deliveryRules.firstWhere(
      (r) =>
          r.deliveryType == deliveryType &&
          r.countryIso?.toUpperCase() == countryIso.toUpperCase() &&
          (r.isActive == true),
    );
  } catch (_) {
    rule = null;
  }

  if (rule == null) {
    return 0.00;
  }

  final double basePrice = isPro
      ? (rule.basePricePro ?? rule.basePriceRegular ?? 0.0)
      : (rule.basePriceRegular ?? 0.0);

  final double freeThreshold = isPro
      ? (rule.freeShippingPro ?? rule.freeShippingRegular ?? 0.0)
      : (rule.freeShippingRegular ?? 0.0);

  // freeThreshold == 0 -> бесплатная доставка отключена
  final bool hasFreeShipping = freeThreshold > 0;

  final double cost =
      (hasFreeShipping && orderSum >= freeThreshold) ? 0.0 : basePrice;

  return double.parse(cost.toStringAsFixed(2));
}

double calculateDeliveryCostCopy(
  List<DeliveryRulesRow>? deliveryRules,
  double orderSum,
  String deliveryType,
  bool isPro,
) {
  if (deliveryRules == null || deliveryRules.isEmpty) {
    return 0.00;
  }

  DeliveryRulesRow? rule;
  try {
    rule = deliveryRules.firstWhere((r) => r.deliveryType == deliveryType);
  } catch (e) {
    rule = null; // если не найдено, ставим null
  }

  if (rule == null) {
    return 0.00;
  }

  // выбираем цену и порог бесплатной доставки в зависимости от isPro
  final double basePrice = isPro
      ? (rule.basePricePro ?? rule.basePriceRegular ?? 0.0)
      : (rule.basePriceRegular ?? 0.0);

  final double freeThreshold = isPro
      ? (rule.freeShippingPro ?? rule.freeShippingRegular ?? 0.0)
      : (rule.freeShippingRegular ?? 0.0);

  // рассчитываем стоимость доставки
  final double cost = orderSum >= freeThreshold ? 0.0 : basePrice;

  // возвращаем double с двумя знаками после запятой
  return double.parse(cost.toStringAsFixed(2));
}

double sumToPay(
  double sumCart,
  double? delivery,
  int? discount,
) {
  final double deliveryCost = delivery ?? 0.0;

  // Если discount null, считаем 0%
  final double discountPercent = (discount ?? 0) / 100.0;

  // Формула: (сумма корзины + доставка) * (1 - скидка)
  final double result = (sumCart + deliveryCost) * (1 - discountPercent);

  // Округляем до 2 знаков после запятой
  return double.parse(result.toStringAsFixed(2));
}

String? formatDelivery(double? deliveryCost) {
  if (deliveryCost == null) return null;

  // формируем строку с 2 знаками после запятой
  final formatted = deliveryCost.toStringAsFixed(2);

  // заменяем точку на запятую
  return formatted.replaceAll('.', ',');
}

List<DeliveryRulesRow>? filterDeliveryRules(
  List<DeliveryRulesRow>? rules,
  bool isMinsk,
) {
  // Если список пустой, возвращаем пустой
  if (rules == null || rules.isEmpty) {
    return [];
  }

  if (isMinsk) {
    return rules; // Минск видит все тарифы
  }

  // Остальные пользователи видят только тарифы, которые не ограничены Минском
  return rules.where((r) => r.forMinsk == false).toList();
}

String buildFullName(
  String name,
  String surname,
  String? lastname,
) {
// Если отчество отсутствует — просто возвращаем "Фамилия Имя"
  if (lastname == null || lastname.trim().isEmpty) {
    return '$surname $name';
  }

  // Иначе возвращаем "Фамилия Имя Отчество"
  return '$surname $name $lastname';
}

dynamic findCityFromAppState(
  List pointsList,
  String search,
) {
  if (pointsList.isEmpty || search.trim().isEmpty) {
    return null;
  }

  final lowerSearch = search.trim().toLowerCase();

  try {
    return pointsList.firstWhere((city) {
      // Убираем префиксы "г." и приводим к нижнему регистру
      final cityName =
          city.name.replaceAll(RegExp(r'^(г\.\s*)'), '').trim().toLowerCase();
      return cityName == lowerSearch;
    });
  } catch (e) {
    return null;
  }
}

List<EuropostPointsStruct> filterPointsByCity(
  List<EuropostPointsStruct>? points,
  String city,
) {
  if (points == null || points.isEmpty || city.trim().isEmpty) {
    return [];
  }

  final lowerCity = city.trim().toLowerCase();

  return points
      .where((p) => p.address5Name.trim().toLowerCase() == lowerCity)
      .toList();
}

List<SdekPointStruct> parseSdekPoints(List<dynamic> json) {
  if (json.isEmpty) return [];
  return json.map((e) {
    final location = e['location'] ?? {};
    return SdekPointStruct(
      code: e['code'] ?? '',
      name: e['name'] ?? '',
      uuid: e['uuid'] ?? '',
      cityCode: location['city_code'] ?? 0,
      city: location['city'] ?? '',
      address: location['address'] ?? '',
    );
  }).toList();
}

int getRoublePrice(
  double price,
  double? currencyRate,
) {
  final rate = currencyRate ?? 1.0;
  final rubles = price * rate;
  return rubles.round(); // округляем до целого
}

String getEuropostBranch(String address) {
// Находим позицию "г." и берём всё, что перед ним
  final cityIndex = address.indexOf('г.');
  if (cityIndex == -1) return address.trim();

  return address.substring(0, cityIndex).trim();
}

String getEuropostAddress(String address) {
// Находим позиции начала города и начала комментария
  final cityIndex = address.indexOf('г.');
  final commentIndex = address.indexOf('(');

  // Если нет "г.", возвращаем исходную строку
  if (cityIndex == -1) return address.trim();

  // Если нет скобок — берём до конца строки
  if (commentIndex == -1) {
    return address.substring(cityIndex).trim();
  }

  // Берём часть между "г." и "("
  return address.substring(cityIndex, commentIndex).trim();
}

String getEuropostComment(String address) {
  final start = address.indexOf('(');
  final end = address.indexOf(')');

  // Если скобок нет — возвращаем пустую строку
  if (start == -1 || end == -1 || end <= start) return "";

  // Возвращаем содержимое скобок без пробелов
  return address.substring(start + 1, end).trim();
}

int? iskraConvertation(
  int? bonuses,
  int rateByn,
  int rateRub,
  String countryCode,
) {
  if (bonuses == null || bonuses <= 0) return 0;

  final isRussia = countryCode.toUpperCase() == "RU";
  final rate = isRussia ? rateRub : rateByn;

  // Конверсия: сколько денежек выходит из бонусов
  double result = bonuses * (rate / 10);

  // Возвращаем целое значение (округляем вниз)
  return result.floor();
}

int calculateMaxBonuses(
  int? userBonuses,
  int rate,
  double sumCart,
) {
  final bonuses = userBonuses ?? 0;
  final cart = sumCart ?? 0;

  if (bonuses <= 0 || cart <= 0) return 0;

  final maxByCart = (cart * rate / 100).floor();

  return bonuses < maxByCart ? bonuses : maxByCart;
}

int priceToInt(double price) {
  if (price == null || price < 0) return 0;
  return price.round();
}

DateTime getProEnd() {
  return DateTime.now().add(const Duration(days: 365));
}

String generateProPromoCode() {
  const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  final random = math.Random();
  return String.fromCharCodes(
    Iterable.generate(
      6,
      (_) => chars.codeUnitAt(random.nextInt(chars.length)),
    ),
  );
}

bool checkProEnds15days(DateTime proEnds) {
  final now = DateTime.now();
  final difference = proEnds.difference(now);
  return difference.inDays <= 15 && difference.inDays >= 0;
}

bool checkProPromocode(
  String promocode,
  List<ProPromocodesRow>? promocodes,
) {
  if (promocodes == null || promocodes.isEmpty) {
    return false;
  }

  return promocodes.any((promo) => promo.promocode == promocode);
}

bool checkBlogerPromo(
  String promocode,
  List<PromoBloggersRow>? promocodes,
) {
  if (promocodes == null || promocodes.isEmpty) {
    return false;
  }

  return promocodes.any((promo) => promo.promocode == promocode);
}

double totalAfterPromocode(
  CartSummaryRow cartSummary,
  bool useBonuses,
  PromocodeStruct promocode,
  String countryIso,
) {
  // Базовая сумма в валюте пользователя
  double subtotal = useBonuses
      ? (countryIso == 'RU'
          ? cartSummary.totalSumMinusIskraRub ?? 0
          : cartSummary.totalSumMinusIskraByn ?? 0)
      : (countryIso == 'RU'
          ? cartSummary.totalSumRub ?? 0
          : cartSummary.totalSumByn ?? 0);

  // Применяем промокод сверху
  if (promocode != null) {
    final discountRate = promocode.discount / 100.0;
    subtotal = subtotal * (1 - discountRate);
  }

  // Округляем: RUB - до целых рублей, BYN - до 2 знаков (копеек)
  if (countryIso == 'RU') {
    subtotal = subtotal.roundToDouble();
  } else {
    subtotal = double.parse(subtotal.toStringAsFixed(2));
  }

  return subtotal;
}

double getPromocodeDiscountAmount(
  CartSummaryRow cartSummary,
  bool useBonuses,
  PromocodeStruct promocode,
  String countryIso,
) {
  if (promocode == null) {
    return 0;
  }

  // Базовая сумма, к которой применяется промокод
  double baseAmount = useBonuses
      ? (countryIso == 'RU'
          ? cartSummary.totalSumMinusIskraRub ?? 0
          : cartSummary.totalSumMinusIskraByn ?? 0)
      : (countryIso == 'RU'
          ? cartSummary.totalSumRub ?? 0
          : cartSummary.totalSumByn ?? 0);

  // Рассчитываем сумму скидки
  double discountAmount = baseAmount * (promocode.discount / 100.0);

  // Округляем: RUB - до целых рублей, BYN - до 2 знаков (копеек)
  if (countryIso == 'RU') {
    discountAmount = discountAmount.roundToDouble();
  } else {
    discountAmount = double.parse(discountAmount.toStringAsFixed(2));
  }

  return discountAmount;
}

double getPromocodeSumByn(
  double amountRub,
  double bynRubRate,
) {
  if (bynRubRate <= 0) {
    return 0;
  }

  // Конвертируем рубли в белки
  double amountByn = amountRub / bynRubRate;

  // Округляем до 2 знаков (копеек)
  return double.parse(amountByn.toStringAsFixed(2));
}

DateTime get100yearsAhead() {
  final now = DateTime.now();
  return DateTime(now.year + 100, now.month, now.day, now.hour, now.minute,
      now.second, now.millisecond, now.microsecond);
}

double convertRubOrderByn(
  double sumCart,
  double rate,
) {
  if (rate <= 0) {
    throw ArgumentError('Rate must be greater than 0');
  }

  final result = sumCart / rate;
  return (result * 100).roundToDouble() / 100;
}

int? fakeNews() {
  return 0;
}

bool showPairPriceChip(int count) {
  return count % 2 == 1;
}

List<ProductsWithDetailsRow>? similarProducts(
  List<ProductsWithDetailsRow>? productsList,
  List<CartItemsDetailsRow>? cartItems,
) {
  if (productsList == null || productsList.isEmpty) {
    return [];
  }

  if (cartItems == null || cartItems.isEmpty) {
    return productsList;
  }

  // Извлекаем ID товаров из корзины
  final cartProductIds =
      cartItems.map((item) => item.productId).where((id) => id != null).toSet();

  // Фильтруем похожие товары: исключаем те, что уже в корзине
  final filtered = productsList.where((product) {
    return !cartProductIds.contains(product.id);
  }).toList();

  return filtered;
}

bool checkProductInCart(
  int productID,
  List<CartItemsDetailsRow>? cartItems,
) {
  if (cartItems == null || cartItems.isEmpty) {
    return false;
  }

  // Проверяем, есть ли товар с таким productID в корзине
  return cartItems.any((item) => item.productId == productID);
}

bool checkGiftInCart(
  int productID,
  List<CartItemsDetailsRow>? cartItems,
) {
  if (cartItems == null || cartItems.isEmpty) {
    return false;
  }

  // Проверяем, есть ли уже подарок с таким productID
  return cartItems
      .any((item) => item.productId == productID && item.addedAsGift == true);
}

List<NotificationsRow>? sortNotifications(
  List<NotificationsRow>? notificationsList,
  NotificationStatus status,
) {
  if (notificationsList == null) return null;

  if (status == NotificationStatus.all) {
    return notificationsList;
  }

  // Преобразуем enum к строковому значению: "unread", "read", и т.д.
  final statusString = status.name;

  return notificationsList
      .where((notification) => notification.status == statusString)
      .toList();
}
