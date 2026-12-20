import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:bernovich/features/index.dart';

void main() {
  group('CartCounterCubit', () {
    blocTest<CartCounterCubit, CartCounterState>(
      'syncs backend counts and supports optimistic add/remove/favorite/clear',
      build: CartCounterCubit.new,
      act: (cubit) {
        cubit.syncFromBackend(
          count: 2,
          cartProductIds: [10, 20],
          favoriteIds: [5],
        );
        cubit.addProduct(30);
        cubit.removeProduct(10);
        cubit.toggleFavorite(5);
        cubit.toggleFavorite(9);
        cubit.clearCart();
      },
      expect: () => [
        const CartCounterState(
          count: 2,
          cartProductIds: {10, 20},
          favoriteIds: {5},
        ),
        const CartCounterState(
          count: 3,
          cartProductIds: {10, 20, 30},
          favoriteIds: {5},
        ),
        const CartCounterState(
          count: 2,
          cartProductIds: {20, 30},
          favoriteIds: {5},
        ),
        const CartCounterState(
          count: 2,
          cartProductIds: {20, 30},
          favoriteIds: {},
        ),
        const CartCounterState(
          count: 2,
          cartProductIds: {20, 30},
          favoriteIds: {9},
        ),
        const CartCounterState(
          count: 0,
          cartProductIds: {},
          favoriteIds: {9},
        ),
      ],
    );

    blocTest<CartCounterCubit, CartCounterState>(
      'never allows negative count on removeProduct',
      build: CartCounterCubit.new,
      act: (cubit) => cubit.removeProduct(999),
      expect: () => [const CartCounterState(count: 0, cartProductIds: {})],
    );
  });
}
