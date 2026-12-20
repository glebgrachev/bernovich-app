import 'package:flutter_bloc/flutter_bloc.dart';

import 'cart_counter_state.dart';

/// Manages cart item counts and optimistic favorite/cart membership sets.
class CartCounterCubit extends Cubit<CartCounterState> {
  CartCounterCubit() : super(const CartCounterState());

  void syncFromBackend({
    required int count,
    required Iterable<int> cartProductIds,
    required Iterable<int> favoriteIds,
    Iterable<int> waitlistIds = const [],
  }) {
    emit(state.copyWith(
      count: count < 0 ? 0 : count,
      cartProductIds: Set<int>.unmodifiable(cartProductIds),
      favoriteIds: Set<int>.unmodifiable(favoriteIds),
      waitlistIds: Set<int>.unmodifiable(waitlistIds),
      isSyncing: false,
    ));
  }

  void addProduct(int productId) {
    final nextIds = {...state.cartProductIds, productId};
    emit(state.copyWith(
      count: state.count + 1,
      cartProductIds: Set<int>.unmodifiable(nextIds),
    ));
  }

  void removeProduct(int productId) {
    final nextIds = {...state.cartProductIds}..remove(productId);
    final nextCount = state.count > 0 ? state.count - 1 : 0;
    emit(state.copyWith(
      count: nextCount,
      cartProductIds: Set<int>.unmodifiable(nextIds),
    ));
  }

  void toggleFavorite(int productId) {
    final nextFavs = {...state.favoriteIds};
    if (!nextFavs.add(productId)) {
      nextFavs.remove(productId);
    }
    emit(state.copyWith(favoriteIds: Set<int>.unmodifiable(nextFavs)));
  }

  void clearCart() {
    emit(state.copyWith(count: 0, cartProductIds: const {}));
  }
}
