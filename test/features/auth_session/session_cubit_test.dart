import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:bernovich/entities/index.dart';
import 'package:bernovich/features/index.dart';

void main() {
  group('SessionCubit', () {
    test('initial state is loading', () {
      final cubit = SessionCubit();
      expect(cubit.state.destination, SessionDestination.loading);
      cubit.close();
    });

    blocTest<SessionCubit, SessionState>(
      'emits blocked when user is disabled even if signed in',
      build: SessionCubit.new,
      act: (cubit) => cubit.resolve(
        session: const UserSessionEntity(uid: 'u1', isDisabled: true),
        isSignedIn: true,
      ),
      expect: () => [
        const SessionState(
          session: UserSessionEntity(uid: 'u1', isDisabled: true),
          destination: SessionDestination.blocked,
        ),
      ],
    );

    blocTest<SessionCubit, SessionState>(
      'emits home when signed in and active',
      build: SessionCubit.new,
      act: (cubit) => cubit.resolve(
        session: const UserSessionEntity(uid: 'u1', isGuest: false),
        isSignedIn: true,
      ),
      expect: () => [
        const SessionState(
          session: UserSessionEntity(uid: 'u1', isGuest: false),
          destination: SessionDestination.home,
        ),
      ],
    );

    blocTest<SessionCubit, SessionState>(
      'emits locationSetup when unauthenticated without location, then advances on selectLocation',
      build: SessionCubit.new,
      act: (cubit) {
        cubit.resolve(
          session: const UserSessionEntity(),
          isSignedIn: false,
        );
        cubit.selectLocation(countryId: 1, countryIso: 'BY', isMinsk: true);
      },
      expect: () => [
        const SessionState(
          session: UserSessionEntity(),
          destination: SessionDestination.locationSetup,
        ),
        const SessionState(
          session: UserSessionEntity(
            countryId: 1,
            countryIso: 'BY',
            isMinsk: true,
          ),
          destination: SessionDestination.onboarding,
        ),
      ],
    );
  });
}
