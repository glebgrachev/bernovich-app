import 'package:equatable/equatable.dart';

import '/entities/index.dart';

/// Deterministic startup destination derived from session and role state.
enum SessionDestination {
  loading,
  locationSetup,
  onboarding,
  home,
  blocked,
}

/// Immutable state for [SessionCubit].
class SessionState extends Equatable {
  const SessionState({
    this.session = const UserSessionEntity(),
    this.destination = SessionDestination.loading,
  });

  final UserSessionEntity session;
  final SessionDestination destination;

  SessionState copyWith({
    UserSessionEntity? session,
    SessionDestination? destination,
  }) {
    return SessionState(
      session: session ?? this.session,
      destination: destination ?? this.destination,
    );
  }

  @override
  List<Object?> get props => [session, destination];
}
