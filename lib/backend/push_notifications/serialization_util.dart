import 'dart:convert';

import 'package:flutter/material.dart';

import '/backend/backend.dart';
import '/backend/supabase/supabase.dart';

import '../../flutter_flow/place.dart';
import '../../flutter_flow/uploaded_file.dart';

/// SERIALIZATION HELPERS

String dateTimeRangeToString(DateTimeRange dateTimeRange) {
  final start = dateTimeRange.start;
  final end = dateTimeRange.end;
  final startStr = '${start.isUtc ? 'u' : 'l'}${start.millisecondsSinceEpoch}';
  final endStr = '${end.isUtc ? 'u' : 'l'}${end.millisecondsSinceEpoch}';
  return '$startStr|$endStr';
}

String placeToString(FFPlace place) => jsonEncode({
      'latLng': place.latLng.serialize(),
      'name': place.name,
      'address': place.address,
      'city': place.city,
      'state': place.state,
      'country': place.country,
      'zipCode': place.zipCode,
    });

String uploadedFileToString(FFUploadedFile uploadedFile) =>
    uploadedFile.serialize();

/// Converts the input value into a value that can be JSON encoded.
dynamic serializeParameter(dynamic value) {
  switch (value.runtimeType) {
    case DateTime:
      return (value as DateTime).millisecondsSinceEpoch;
    case DateTimeRange:
      return dateTimeRangeToString(value as DateTimeRange);
    case LatLng:
      return (value as LatLng).serialize();
    case Color:
      return (value as Color).toCssString();
    case FFPlace:
      return placeToString(value as FFPlace);
    case FFUploadedFile:
      return uploadedFileToString(value as FFUploadedFile);
    case SupabaseDataRow:
      return json.encode((value as SupabaseDataRow).data);
  }

  if (value is DocumentReference) {
    return value.path;
  }

  if (value is FirestoreRecord) {
    return (value as dynamic).reference.path;
  }

  return value;
}

String serializeParameterData(Map<String, dynamic> parameterData) => jsonEncode(
      parameterData.map(
        (key, value) => MapEntry(
          key,
          serializeParameter(value),
        ),
      )..removeWhere((k, v) => v == null),
    );

/// END SERIALIZATION HELPERS

/// DESERIALIZATION HELPERS

DateTimeRange? dateTimeRangeFromString(String dateTimeRangeStr) {
  final pieces = dateTimeRangeStr.split('|');
  if (pieces.length != 2) {
    return null;
  }
  DateTime? parseDateTime(String value) {
    final hasPrefix = value.startsWith('u') || value.startsWith('l');
    final milliseconds = int.tryParse(hasPrefix ? value.substring(1) : value);
    return milliseconds != null
        ? DateTime.fromMillisecondsSinceEpoch(
            milliseconds,
            isUtc: hasPrefix ? value.startsWith('u') : false,
          )
        : null;
  }

  final start = parseDateTime(pieces.first);
  final end = parseDateTime(pieces.last);
  if (start == null || end == null) {
    return null;
  }
  return DateTimeRange(
    start: start,
    end: end,
  );
}

LatLng? latLngFromString(String? latLngStr) {
  final pieces = latLngStr?.split(',');
  if (pieces == null || pieces.length != 2) {
    return null;
  }
  return LatLng(
    double.parse(pieces.first.trim()),
    double.parse(pieces.last.trim()),
  );
}

FFPlace placeFromString(String placeStr) {
  final serializedData = jsonDecode(placeStr) as Map<String, dynamic>;
  final data = {
    'latLng': serializedData.containsKey('latLng')
        ? latLngFromString(serializedData['latLng'] as String)
        : const LatLng(0.0, 0.0),
    'name': serializedData['name'] ?? '',
    'address': serializedData['address'] ?? '',
    'city': serializedData['city'] ?? '',
    'state': serializedData['state'] ?? '',
    'country': serializedData['country'] ?? '',
    'zipCode': serializedData['zipCode'] ?? '',
  };
  return FFPlace(
    latLng: data['latLng'] as LatLng,
    name: data['name'] as String,
    address: data['address'] as String,
    city: data['city'] as String,
    state: data['state'] as String,
    country: data['country'] as String,
    zipCode: data['zipCode'] as String,
  );
}

FFUploadedFile uploadedFileFromString(String uploadedFileStr) =>
    FFUploadedFile.deserialize(uploadedFileStr);

T? getParameter<T>(Map<String, dynamic> data, String paramName) {
  try {
    if (!data.containsKey(paramName)) {
      return null;
    }
    final param = data[paramName];
    switch (T) {
      case String:
        return param;
      case double:
        return param.toDouble();
      case DateTime:
        return DateTime.fromMillisecondsSinceEpoch(param) as T;
      case DateTimeRange:
        return dateTimeRangeFromString(param) as T;
      case LatLng:
        return latLngFromString(param) as T;
      case Color:
        return fromCssColor(param) as T;
      case FFPlace:
        return placeFromString(param) as T;
      case FFUploadedFile:
        return uploadedFileFromString(param) as T;
      case AnalyticsCurrentMonthRow:
        return AnalyticsCurrentMonthRow(
            json.decode(param) as Map<String, dynamic>) as T;
      case TriggerDebugLogsRow:
        return TriggerDebugLogsRow(json.decode(param) as Map<String, dynamic>)
            as T;
      case BannersRow:
        return BannersRow(json.decode(param) as Map<String, dynamic>) as T;
      case BonusTransactionsRow:
        return BonusTransactionsRow(json.decode(param) as Map<String, dynamic>)
            as T;
      case OrdersWithAllDataRow:
        return OrdersWithAllDataRow(json.decode(param) as Map<String, dynamic>)
            as T;
      case AnalyticsCitiesRow:
        return AnalyticsCitiesRow(json.decode(param) as Map<String, dynamic>)
            as T;
      case PromocodesRow:
        return PromocodesRow(json.decode(param) as Map<String, dynamic>) as T;
      case ChatsWithProfilesRow:
        return ChatsWithProfilesRow(json.decode(param) as Map<String, dynamic>)
            as T;
      case AboutServiceRow:
        return AboutServiceRow(json.decode(param) as Map<String, dynamic>) as T;
      case AnalyticsCurrentPromocodesRow:
        return AnalyticsCurrentPromocodesRow(
            json.decode(param) as Map<String, dynamic>) as T;
      case GuestsWithDataRow:
        return GuestsWithDataRow(json.decode(param) as Map<String, dynamic>)
            as T;
      case OrdersRow:
        return OrdersRow(json.decode(param) as Map<String, dynamic>) as T;
      case UsersDataRow:
        return UsersDataRow(json.decode(param) as Map<String, dynamic>) as T;
      case OrdersWithDataRow:
        return OrdersWithDataRow(json.decode(param) as Map<String, dynamic>)
            as T;
      case AnalyticsMonthlyRow:
        return AnalyticsMonthlyRow(json.decode(param) as Map<String, dynamic>)
            as T;
      case ChatMessagesRow:
        return ChatMessagesRow(json.decode(param) as Map<String, dynamic>) as T;
      case ChatsRow:
        return ChatsRow(json.decode(param) as Map<String, dynamic>) as T;
      case OrdersDeletedRow:
        return OrdersDeletedRow(json.decode(param) as Map<String, dynamic>)
            as T;
      case AnalyticsCurrentCitiesRow:
        return AnalyticsCurrentCitiesRow(
            json.decode(param) as Map<String, dynamic>) as T;
      case OrderItemInfoRow:
        return OrderItemInfoRow(json.decode(param) as Map<String, dynamic>)
            as T;
      case SubcategoriesRow:
        return SubcategoriesRow(json.decode(param) as Map<String, dynamic>)
            as T;
      case GuestsRow:
        return GuestsRow(json.decode(param) as Map<String, dynamic>) as T;
      case AdminAnalyticsRow:
        return AdminAnalyticsRow(json.decode(param) as Map<String, dynamic>)
            as T;
      case OrderDebugLogRow:
        return OrderDebugLogRow(json.decode(param) as Map<String, dynamic>)
            as T;
      case RecipientsRow:
        return RecipientsRow(json.decode(param) as Map<String, dynamic>) as T;
      case CartItemsLogRow:
        return CartItemsLogRow(json.decode(param) as Map<String, dynamic>) as T;
      case ReviewsWithDataRow:
        return ReviewsWithDataRow(json.decode(param) as Map<String, dynamic>)
            as T;
      case ountryRow:
        return ountryRow(json.decode(param) as Map<String, dynamic>) as T;
      case AdminsOrdersByDayRow:
        return AdminsOrdersByDayRow(json.decode(param) as Map<String, dynamic>)
            as T;
      case FavoritesRow:
        return FavoritesRow(json.decode(param) as Map<String, dynamic>) as T;
      case BloggerApplicationsRow:
        return BloggerApplicationsRow(
            json.decode(param) as Map<String, dynamic>) as T;
      case CountriesRow:
        return CountriesRow(json.decode(param) as Map<String, dynamic>) as T;
      case AnalyticsPromocodesRow:
        return AnalyticsPromocodesRow(
            json.decode(param) as Map<String, dynamic>) as T;
      case AdminsRow:
        return AdminsRow(json.decode(param) as Map<String, dynamic>) as T;
      case UnitsMeasurementRow:
        return UnitsMeasurementRow(json.decode(param) as Map<String, dynamic>)
            as T;
      case SubcategoriesWithActiveProductCountRow:
        return SubcategoriesWithActiveProductCountRow(
            json.decode(param) as Map<String, dynamic>) as T;
      case CartSummaryRow:
        return CartSummaryRow(json.decode(param) as Map<String, dynamic>) as T;
      case ProductsRow:
        return ProductsRow(json.decode(param) as Map<String, dynamic>) as T;
      case RadioButtonsRow:
        return RadioButtonsRow(json.decode(param) as Map<String, dynamic>) as T;
      case CategoriesWithCountsRow:
        return CategoriesWithCountsRow(
            json.decode(param) as Map<String, dynamic>) as T;
      case FaqRow:
        return FaqRow(json.decode(param) as Map<String, dynamic>) as T;
      case UsersWithOrdersRow:
        return UsersWithOrdersRow(json.decode(param) as Map<String, dynamic>)
            as T;
      case CampaignsRow:
        return CampaignsRow(json.decode(param) as Map<String, dynamic>) as T;
      case WaitlistRow:
        return WaitlistRow(json.decode(param) as Map<String, dynamic>) as T;
      case UsersChatRow:
        return UsersChatRow(json.decode(param) as Map<String, dynamic>) as T;
      case StockReturnLogsRow:
        return StockReturnLogsRow(json.decode(param) as Map<String, dynamic>)
            as T;
      case CartItemsRow:
        return CartItemsRow(json.decode(param) as Map<String, dynamic>) as T;
      case DeliveryRulesRow:
        return DeliveryRulesRow(json.decode(param) as Map<String, dynamic>)
            as T;
      case CurrencyRatesRow:
        return CurrencyRatesRow(json.decode(param) as Map<String, dynamic>)
            as T;
      case ConstantsRow:
        return ConstantsRow(json.decode(param) as Map<String, dynamic>) as T;
      case WaitlistDetailsRow:
        return WaitlistDetailsRow(json.decode(param) as Map<String, dynamic>)
            as T;
      case CartItemsDetailsRow:
        return CartItemsDetailsRow(json.decode(param) as Map<String, dynamic>)
            as T;
      case ProductsWithDetailsRow:
        return ProductsWithDetailsRow(
            json.decode(param) as Map<String, dynamic>) as T;
      case AddressesRow:
        return AddressesRow(json.decode(param) as Map<String, dynamic>) as T;
      case PromoBloggersRow:
        return PromoBloggersRow(json.decode(param) as Map<String, dynamic>)
            as T;
      case UsersRow:
        return UsersRow(json.decode(param) as Map<String, dynamic>) as T;
      case AdminDataRow:
        return AdminDataRow(json.decode(param) as Map<String, dynamic>) as T;
      case CategoriesRow:
        return CategoriesRow(json.decode(param) as Map<String, dynamic>) as T;
      case ReviewsRow:
        return ReviewsRow(json.decode(param) as Map<String, dynamic>) as T;
      case NotificationsRow:
        return NotificationsRow(json.decode(param) as Map<String, dynamic>)
            as T;
      case ProPromocodesRow:
        return ProPromocodesRow(json.decode(param) as Map<String, dynamic>)
            as T;
      case ItemsRow:
        return ItemsRow(json.decode(param) as Map<String, dynamic>) as T;
    }
    if (param is String) {
      return FirebaseFirestore.instance.doc(param) as T;
    }
    return param;
  } catch (e) {
    print('Error parsing parameter "$paramName": $e');
    return null;
  }
}

Future<T?> getDocumentParameter<T>(
  Map<String, dynamic> data,
  String paramName,
  RecordBuilder<T> recordBuilder,
) {
  if (!data.containsKey(paramName)) {
    return Future.value(null);
  }
  return FirebaseFirestore.instance
      .doc(data[paramName])
      .get()
      .then((s) => recordBuilder(s));
}

/// END DESERIALIZATION HELPERS
