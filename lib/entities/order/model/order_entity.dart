import 'package:equatable/equatable.dart';

/// Immutable domain model for a customer order.
class OrderEntity extends Equatable {
  const OrderEntity({
    required this.id,
    required this.status,
    required this.sumOrder,
    required this.sumDelivery,
    required this.sumToPay,
    this.promoCode,
    this.sumDiscountPromo = 0.0,
    this.isPaid = false,
    this.createdAt,
  });

  final int id;
  final String status;
  final double sumOrder;
  final double sumDelivery;
  final double sumToPay;
  final String? promoCode;
  final double sumDiscountPromo;
  final bool isPaid;
  final DateTime? createdAt;

  @override
  List<Object?> get props => [
        id,
        status,
        sumOrder,
        sumDelivery,
        sumToPay,
        promoCode,
        sumDiscountPromo,
        isPaid,
        createdAt,
      ];
}
