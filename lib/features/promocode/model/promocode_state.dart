import 'package:equatable/equatable.dart';

import '/entities/index.dart';

/// Immutable state for [PromocodeCubit].
class PromocodeState extends Equatable {
  const PromocodeState({
    this.appliedPromocode,
    this.errorMessage,
  });

  final PromocodeEntity? appliedPromocode;
  final String? errorMessage;

  bool get hasApplied => appliedPromocode != null;
  int get discountPercent => appliedPromocode?.discountPercent ?? 0;

  @override
  List<Object?> get props => [appliedPromocode, errorMessage];
}
