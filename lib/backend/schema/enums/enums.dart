import 'package:collection/collection.dart';

enum UserRole {
  customer,
  admin,
}

enum About {
  policy,
  offer,
  about,
  contacts,
  proOffer,
}

enum NotificationStatus {
  unread,
  read,
  all,
}

enum PromocodeStatus {
  active,
  used,
  overdue,
}

enum SortChips {
  all,
  active,
  done,
}

enum SortProducts {
  new_item,
  ascending,
  descending,
}

enum StatusBanner {
  active,
  notActive,
  blocked,
}

enum StatusDelivery {
  unset,
  set,
  delivered,
}

enum StatusOrder {
  created,
  confirmed,
  canceled,
  atShop,
  delivery,
  done,
}

enum StatusPayment {
  success,
  canceled,
  pending,
}

enum DeliveryType {
  courier,
  post,
  europost,
  sdek_pvz,
  sdek_courier,
}

enum ParentScreen {
  list_products,
  search,
  cart,
}

enum CountryCode {
  BY,
  RU,
  KZ,
  AM,
  KG,
  AZ,
  TR,
  IL,
}

enum TransactionType {
  income,
  outcome,
  expired,
  referral,
  adjustment,
}

enum BonusProCupon {
  bonus,
  pro,
  referal,
  cupon,
}

enum OrderType {
  product,
  pro_subscript,
}

enum ProductStatus {
  active,
  notActive,
  archived,
}

enum PaymentType {
  online,
  courier,
}

extension FFEnumExtensions<T extends Enum> on T {
  String serialize() => name;
}

extension FFEnumListExtensions<T extends Enum> on Iterable<T> {
  T? deserialize(String? value) =>
      firstWhereOrNull((e) => e.serialize() == value);
}

T? deserializeEnum<T>(String? value) {
  switch (T) {
    case (UserRole):
      return UserRole.values.deserialize(value) as T?;
    case (About):
      return About.values.deserialize(value) as T?;
    case (NotificationStatus):
      return NotificationStatus.values.deserialize(value) as T?;
    case (PromocodeStatus):
      return PromocodeStatus.values.deserialize(value) as T?;
    case (SortChips):
      return SortChips.values.deserialize(value) as T?;
    case (SortProducts):
      return SortProducts.values.deserialize(value) as T?;
    case (StatusBanner):
      return StatusBanner.values.deserialize(value) as T?;
    case (StatusDelivery):
      return StatusDelivery.values.deserialize(value) as T?;
    case (StatusOrder):
      return StatusOrder.values.deserialize(value) as T?;
    case (StatusPayment):
      return StatusPayment.values.deserialize(value) as T?;
    case (DeliveryType):
      return DeliveryType.values.deserialize(value) as T?;
    case (ParentScreen):
      return ParentScreen.values.deserialize(value) as T?;
    case (CountryCode):
      return CountryCode.values.deserialize(value) as T?;
    case (TransactionType):
      return TransactionType.values.deserialize(value) as T?;
    case (BonusProCupon):
      return BonusProCupon.values.deserialize(value) as T?;
    case (OrderType):
      return OrderType.values.deserialize(value) as T?;
    case (ProductStatus):
      return ProductStatus.values.deserialize(value) as T?;
    case (PaymentType):
      return PaymentType.values.deserialize(value) as T?;
    default:
      return null;
  }
}
