import 'package:flutter_bloc/flutter_bloc.dart';

import '/entities/index.dart';

import 'session_state.dart';

/// Resolves startup routing state cleanly without race conditions or white screens.
class SessionCubit extends Cubit<SessionState> {
  SessionCubit() : super(const SessionState());

  /// Evaluates [session] and [isSignedIn] to emit a deterministic destination.
  void resolve({
    required UserSessionEntity session,
    required bool isSignedIn,
  }) {
    if (session.isDisabled) {
      emit(SessionState(
        session: session,
        destination: SessionDestination.blocked,
      ));
      return;
    }
    if (isSignedIn) {
      emit(SessionState(
        session: session,
        destination: SessionDestination.home,
      ));
      return;
    }
    final next = session.hasLocation
        ? SessionDestination.onboarding
        : SessionDestination.locationSetup;
    emit(SessionState(session: session, destination: next));
  }

  /// Updates the active country selection and advances destination if unauthenticated.
  void selectLocation({
    required int countryId,
    required String countryIso,
    required bool isMinsk,
  }) {
    final updated = state.session.copyWith(
      countryId: countryId,
      countryIso: countryIso,
      isMinsk: isMinsk,
    );
    final next = updated.hasLocation && state.destination == SessionDestination.locationSetup
        ? SessionDestination.onboarding
        : state.destination;
    emit(state.copyWith(session: updated, destination: next));
  }
}
