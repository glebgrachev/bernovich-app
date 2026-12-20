import 'package:equatable/equatable.dart';

/// Immutable domain entity representing a Bernovich catalog product.
class ProductEntity extends Equatable {
  const ProductEntity({
    required this.id,
    required this.name,
    this.shortName = '',
    this.color = '',
    this.photoUrl = '',
    this.priceByn = 0.0,
    this.discountPriceByn = 0.0,
    this.discountPercent = 0,
    this.countInStock = 0,
    this.isActive = true,
  });

  final int id;
  final String name;
  final String shortName;
  final String color;
  final String photoUrl;
  final double priceByn;
  final double discountPriceByn;
  final int discountPercent;
  final int countInStock;
  final bool isActive;

  bool get inStock => countInStock > 0;
  bool get hasDiscount => discountPercent > 0 && discountPriceByn < priceByn;

  @override
  List<Object?> get props => [
        id,
        name,
        shortName,
        color,
        photoUrl,
        priceByn,
        discountPriceByn,
        discountPercent,
        countInStock,
        isActive,
      ];
}
