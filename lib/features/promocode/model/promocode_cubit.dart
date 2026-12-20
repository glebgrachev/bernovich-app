import 'package:flutter_bloc/flutter_bloc.dart';

import '/entities/index.dart';

import 'promocode_state.dart';

/// Validates and applies customer promocodes without mutating unrelated state.
class PromocodeCubit extends Cubit<PromocodeState> {
  PromocodeCubit() : super(const PromocodeState());

  /// Attempts to apply [promocode] for [userId] at [now].
  void apply(
    PromocodeEntity? promocode, {
    required String userId,
    DateTime? now,
  }) {
    if (promocode == null) {
      emit(const PromocodeState(errorMessage: 'Промокод не найден'));
      return;
    }
    if (!promocode.isValidForUser(userId, now: now)) {
      emit(const PromocodeState(
        errorMessage: 'Промокод недействителен или уже использован',
      ));
      return;
    }
    emit(PromocodeState(appliedPromocode: promocode));
  }

  /// Clears any currently applied promocode and error.
  void clear() {
    emit(const PromocodeState());
  }
}
