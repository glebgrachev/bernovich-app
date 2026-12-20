import 'package:equatable/equatable.dart';

/// Immutable state for cart item count, favorites, and waitlist IDs.
class CartCounterState extends Equatable {
  const CartCounterState({
    this.count = 0,
    this.cartProductIds = const {},
    this.favoriteIds = const {},
    this.waitlistIds = const {},
    this.isSyncing = false,
  });

  final int count;
  final Set<int> cartProductIds;
  final Set<int> favoriteIds;
  final Set<int> waitlistIds;
  final bool isSyncing;

  bool containsProduct(int productId) => cartProductIds.contains(productId);
  bool isFavorite(int productId) => favoriteIds.contains(productId);

  CartCounterState copyWith({
    int? count,
    Set<int>? cartProductIds,
    Set<int>? favoriteIds,
    Set<int>? waitlistIds,
    bool? isSyncing,
  }) {
    return CartCounterState(
      count: count ?? this.count,
      cartProductIds: cartProductIds ?? this.cartProductIds,
      favoriteIds: favoriteIds ?? this.favoriteIds,
      waitlistIds: waitlistIds ?? this.waitlistIds,
      isSyncing: isSyncing ?? this.isSyncing,
    );
  }

  @override
  List<Object?> get props => [
        count,
        cartProductIds,
        favoriteIds,
        waitlistIds,
        isSyncing,
      ];
}
