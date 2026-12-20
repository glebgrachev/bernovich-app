import 'package:equatable/equatable.dart';

/// Immutable domain representation of the current user session & role flags.
class UserSessionEntity extends Equatable {
  const UserSessionEntity({
    this.uid = '',
    this.isGuest = true,
    this.isPro = false,
    this.isDisabled = false,
    this.countryId = 0,
    this.countryIso = '',
    this.isMinsk = false,
  });

  final String uid;
  final bool isGuest;
  final bool isPro;
  final bool isDisabled;
  final int countryId;
  final String countryIso;
  final bool isMinsk;

  bool get hasLocation => countryIso.isNotEmpty && countryId > 0;
  bool get isRussian => countryIso == 'RU';

  UserSessionEntity copyWith({
    String? uid,
    bool? isGuest,
    bool? isPro,
    bool? isDisabled,
    int? countryId,
    String? countryIso,
    bool? isMinsk,
  }) {
    return UserSessionEntity(
      uid: uid ?? this.uid,
      isGuest: isGuest ?? this.isGuest,
      isPro: isPro ?? this.isPro,
      isDisabled: isDisabled ?? this.isDisabled,
      countryId: countryId ?? this.countryId,
      countryIso: countryIso ?? this.countryIso,
      isMinsk: isMinsk ?? this.isMinsk,
    );
  }

  @override
  List<Object?> get props => [
        uid,
        isGuest,
        isPro,
        isDisabled,
        countryId,
        countryIso,
        isMinsk,
      ];
}
