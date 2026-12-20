import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/backend/supabase/supabase.dart';

import '/auth/base_auth_user_provider.dart';

import '/backend/push_notifications/push_notifications_handler.dart'
    show PushNotificationsHandler;
import '/flutter_flow/flutter_flow_util.dart';

import '/index.dart';

export 'package:go_router/go_router.dart';
export 'serialization_util.dart';

const kTransitionInfoKey = '__transition_info__';

GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();

class AppStateNotifier extends ChangeNotifier {
  AppStateNotifier._();

  static AppStateNotifier? _instance;
  static AppStateNotifier get instance => _instance ??= AppStateNotifier._();

  BaseAuthUser? initialUser;
  BaseAuthUser? user;
  bool showSplashImage = true;
  String? _redirectLocation;

  /// Determines whether the app will refresh and build again when a sign
  /// in or sign out happens. This is useful when the app is launched or
  /// on an unexpected logout. However, this must be turned off when we
  /// intend to sign in/out and then navigate or perform any actions after.
  /// Otherwise, this will trigger a refresh and interrupt the action(s).
  bool notifyOnAuthChange = true;

  bool get loading => user == null || showSplashImage;
  bool get loggedIn => user?.loggedIn ?? false;
  bool get initiallyLoggedIn => initialUser?.loggedIn ?? false;
  bool get shouldRedirect => loggedIn && _redirectLocation != null;

  String getRedirectLocation() => _redirectLocation!;
  bool hasRedirect() => _redirectLocation != null;
  void setRedirectLocationIfUnset(String loc) => _redirectLocation ??= loc;
  void clearRedirectLocation() => _redirectLocation = null;

  /// Mark as not needing to notify on a sign in / out when we intend
  /// to perform subsequent actions (such as navigation) afterwards.
  void updateNotifyOnAuthChange(bool notify) => notifyOnAuthChange = notify;

  void update(BaseAuthUser newUser) {
    final shouldUpdate =
        user?.uid == null || newUser.uid == null || user?.uid != newUser.uid;
    initialUser ??= newUser;
    user = newUser;
    // Refresh the app on auth change unless explicitly marked otherwise.
    // No need to update unless the user has changed.
    if (notifyOnAuthChange && shouldUpdate) {
      notifyListeners();
    }
    // Once again mark the notifier as needing to update on auth change
    // (in order to catch sign in / out events).
    updateNotifyOnAuthChange(true);
  }

  void stopShowingSplashImage() {
    showSplashImage = false;
    notifyListeners();
  }
}

GoRouter createRouter(AppStateNotifier appStateNotifier) => GoRouter(
      initialLocation: '/',
      debugLogDiagnostics: true,
      refreshListenable: appStateNotifier,
      navigatorKey: appNavigatorKey,
      errorBuilder: (context, state) =>
          appStateNotifier.loggedIn ? HomeWidget() : LoadingWidget(),
      routes: [
        FFRoute(
          name: '_initialize',
          path: '/',
          builder: (context, _) =>
              appStateNotifier.loggedIn ? HomeWidget() : LoadingWidget(),
        ),
        FFRoute(
          name: HomeOldWidget.routeName,
          path: HomeOldWidget.routePath,
          builder: (context, params) => HomeOldWidget(),
        ),
        FFRoute(
          name: EndSignupWidget.routeName,
          path: EndSignupWidget.routePath,
          builder: (context, params) => EndSignupWidget(),
        ),
        FFRoute(
          name: LoadingWidget.routeName,
          path: LoadingWidget.routePath,
          builder: (context, params) => LoadingWidget(),
        ),
        FFRoute(
          name: ResetPasswordWidget.routeName,
          path: ResetPasswordWidget.routePath,
          builder: (context, params) => ResetPasswordWidget(),
        ),
        FFRoute(
          name: AboutServiceWidget.routeName,
          path: AboutServiceWidget.routePath,
          builder: (context, params) => AboutServiceWidget(
            selected: params.getParam<About>(
              'selected',
              ParamType.Enum,
            ),
          ),
        ),
        FFRoute(
          name: DetailsProfileWidget.routeName,
          path: DetailsProfileWidget.routePath,
          builder: (context, params) => DetailsProfileWidget(),
        ),
        FFRoute(
          name: EditProfileWidget.routeName,
          path: EditProfileWidget.routePath,
          builder: (context, params) => EditProfileWidget(),
        ),
        FFRoute(
          name: CategoriesWidget.routeName,
          path: CategoriesWidget.routePath,
          builder: (context, params) => CategoriesWidget(),
        ),
        FFRoute(
          name: ListProductsWidget.routeName,
          path: ListProductsWidget.routePath,
          builder: (context, params) => ListProductsWidget(
            subcategoryID: params.getParam(
              'subcategoryID',
              ParamType.int,
            ),
            subName: params.getParam(
              'subName',
              ParamType.String,
            ),
            categoryName: params.getParam(
              'categoryName',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: SearchWidget.routeName,
          path: SearchWidget.routePath,
          builder: (context, params) => SearchWidget(),
        ),
        FFRoute(
          name: CartWidget.routeName,
          path: CartWidget.routePath,
          builder: (context, params) => CartWidget(
            isFavorite: params.getParam(
              'isFavorite',
              ParamType.bool,
            ),
          ),
        ),
        FFRoute(
          name: MakingOrderWidget.routeName,
          path: MakingOrderWidget.routePath,
          builder: (context, params) => MakingOrderWidget(),
        ),
        FFRoute(
          name: DetailsProductWidget.routeName,
          path: DetailsProductWidget.routePath,
          builder: (context, params) => DetailsProductWidget(
            productID: params.getParam(
              'productID',
              ParamType.int,
            ),
          ),
        ),
        FFRoute(
          name: ListSaleWidget.routeName,
          path: ListSaleWidget.routePath,
          builder: (context, params) => ListSaleWidget(),
        ),
        FFRoute(
          name: ListAddressesWidget.routeName,
          path: ListAddressesWidget.routePath,
          builder: (context, params) => ListAddressesWidget(),
        ),
        FFRoute(
          name: SelectAddressWidget.routeName,
          path: SelectAddressWidget.routePath,
          builder: (context, params) => SelectAddressWidget(),
        ),
        FFRoute(
          name: PaymentBepaidWidget.routeName,
          path: PaymentBepaidWidget.routePath,
          builder: (context, params) => PaymentBepaidWidget(
            urlPayment: params.getParam(
              'urlPayment',
              ParamType.String,
            ),
            orderID: params.getParam(
              'orderID',
              ParamType.int,
            ),
            orderType: params.getParam(
              'orderType',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: ProfileWidget.routeName,
          path: ProfileWidget.routePath,
          builder: (context, params) => ProfileWidget(),
        ),
        FFRoute(
          name: AboutDeliveryWidget.routeName,
          path: AboutDeliveryWidget.routePath,
          builder: (context, params) => AboutDeliveryWidget(),
        ),
        FFRoute(
          name: SighUpWidget.routeName,
          path: SighUpWidget.routePath,
          builder: (context, params) => SighUpWidget(),
        ),
        FFRoute(
          name: LoginWidget.routeName,
          path: LoginWidget.routePath,
          builder: (context, params) => LoginWidget(),
        ),
        FFRoute(
          name: AboutUsWidget.routeName,
          path: AboutUsWidget.routePath,
          builder: (context, params) => AboutUsWidget(),
        ),
        FFRoute(
          name: SupportFormWidget.routeName,
          path: SupportFormWidget.routePath,
          builder: (context, params) => SupportFormWidget(),
        ),
        FFRoute(
          name: UsersGuideWidget.routeName,
          path: UsersGuideWidget.routePath,
          builder: (context, params) => UsersGuideWidget(),
        ),
        FFRoute(
          name: ListWaitingWidget.routeName,
          path: ListWaitingWidget.routePath,
          builder: (context, params) => ListWaitingWidget(
            subcategoryID: params.getParam(
              'subcategoryID',
              ParamType.int,
            ),
            subName: params.getParam(
              'subName',
              ParamType.String,
            ),
            categoryName: params.getParam(
              'categoryName',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: SuccessOrderWidget.routeName,
          path: SuccessOrderWidget.routePath,
          builder: (context, params) => SuccessOrderWidget(
            orderID: params.getParam(
              'orderID',
              ParamType.int,
            ),
          ),
        ),
        FFRoute(
          name: ListRecipientsWidget.routeName,
          path: ListRecipientsWidget.routePath,
          builder: (context, params) => ListRecipientsWidget(),
        ),
        FFRoute(
          name: AddRecipientWidget.routeName,
          path: AddRecipientWidget.routePath,
          builder: (context, params) => AddRecipientWidget(),
        ),
        FFRoute(
          name: EditRecipientWidget.routeName,
          path: EditRecipientWidget.routePath,
          builder: (context, params) => EditRecipientWidget(
            recipientID: params.getParam(
              'recipientID',
              ParamType.int,
            ),
          ),
        ),
        FFRoute(
          name: SelectEuropostWidget.routeName,
          path: SelectEuropostWidget.routePath,
          builder: (context, params) => SelectEuropostWidget(),
        ),
        FFRoute(
          name: SelectSdekPvzWidget.routeName,
          path: SelectSdekPvzWidget.routePath,
          builder: (context, params) => SelectSdekPvzWidget(),
        ),
        FFRoute(
          name: SuccessSignUpWidget.routeName,
          path: SuccessSignUpWidget.routePath,
          builder: (context, params) => SuccessSignUpWidget(),
        ),
        FFRoute(
          name: LocationWidget.routeName,
          path: LocationWidget.routePath,
          builder: (context, params) => LocationWidget(),
        ),
        FFRoute(
          name: StartPageWidget.routeName,
          path: StartPageWidget.routePath,
          builder: (context, params) => StartPageWidget(),
        ),
        FFRoute(
          name: SelectSdekCourierWidget.routeName,
          path: SelectSdekCourierWidget.routePath,
          builder: (context, params) => SelectSdekCourierWidget(),
        ),
        FFRoute(
          name: ListOrdersWidget.routeName,
          path: ListOrdersWidget.routePath,
          builder: (context, params) => ListOrdersWidget(),
        ),
        FFRoute(
          name: DetailsOrderWidget.routeName,
          path: DetailsOrderWidget.routePath,
          builder: (context, params) => DetailsOrderWidget(
            orderRow: params.getParam<OrdersWithDataRow>(
              'orderRow',
              ParamType.SupabaseRow,
            ),
          ),
        ),
        FFRoute(
          name: ListPromocodesWidget.routeName,
          path: ListPromocodesWidget.routePath,
          builder: (context, params) => ListPromocodesWidget(),
        ),
        FFRoute(
          name: PaymentYouKassaWidget.routeName,
          path: PaymentYouKassaWidget.routePath,
          builder: (context, params) => PaymentYouKassaWidget(
            paymentUrl: params.getParam(
              'paymentUrl',
              ParamType.String,
            ),
            orderID: params.getParam(
              'orderID',
              ParamType.int,
            ),
            orderType: params.getParam(
              'orderType',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: MakingOrderCopyWidget.routeName,
          path: MakingOrderCopyWidget.routePath,
          builder: (context, params) => MakingOrderCopyWidget(),
        ),
        FFRoute(
          name: SuccessProWidget.routeName,
          path: SuccessProWidget.routePath,
          builder: (context, params) => SuccessProWidget(
            orderID: params.getParam(
              'orderID',
              ParamType.int,
            ),
          ),
        ),
        FFRoute(
          name: SelectPromoWidget.routeName,
          path: SelectPromoWidget.routePath,
          builder: (context, params) => SelectPromoWidget(),
        ),
        FFRoute(
          name: DetailsOrderCopyWidget.routeName,
          path: DetailsOrderCopyWidget.routePath,
          builder: (context, params) => DetailsOrderCopyWidget(
            orderRow: params.getParam<OrdersWithDataRow>(
              'orderRow',
              ParamType.SupabaseRow,
            ),
          ),
        ),
        FFRoute(
          name: DetailsOrderCopy2Widget.routeName,
          path: DetailsOrderCopy2Widget.routePath,
          builder: (context, params) => DetailsOrderCopy2Widget(
            orderRow: params.getParam<OrdersWithDataRow>(
              'orderRow',
              ParamType.SupabaseRow,
            ),
          ),
        ),
        FFRoute(
          name: ListProductsApiWidget.routeName,
          path: ListProductsApiWidget.routePath,
          builder: (context, params) => ListProductsApiWidget(),
        ),
        FFRoute(
          name: QRcodeWidget.routeName,
          path: QRcodeWidget.routePath,
          builder: (context, params) => QRcodeWidget(),
        ),
        FFRoute(
          name: ListOrdersCopyWidget.routeName,
          path: ListOrdersCopyWidget.routePath,
          builder: (context, params) => ListOrdersCopyWidget(),
        ),
        FFRoute(
          name: SettingsWidget.routeName,
          path: SettingsWidget.routePath,
          builder: (context, params) => SettingsWidget(),
        ),
        FFRoute(
          name: ListProductsIncreasingWidget.routeName,
          path: ListProductsIncreasingWidget.routePath,
          builder: (context, params) => ListProductsIncreasingWidget(
            subcategoryID: params.getParam(
              'subcategoryID',
              ParamType.int,
            ),
            subName: params.getParam(
              'subName',
              ParamType.String,
            ),
            categoryName: params.getParam(
              'categoryName',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: HomeWidget.routeName,
          path: HomeWidget.routePath,
          builder: (context, params) => HomeWidget(),
        ),
        FFRoute(
          name: CartCopyWidget.routeName,
          path: CartCopyWidget.routePath,
          builder: (context, params) => CartCopyWidget(
            isFavorite: params.getParam(
              'isFavorite',
              ParamType.bool,
            ),
          ),
        ),
        FFRoute(
          name: SelectPromoNewWidget.routeName,
          path: SelectPromoNewWidget.routePath,
          builder: (context, params) => SelectPromoNewWidget(),
        ),
        FFRoute(
          name: CartCopy2Widget.routeName,
          path: CartCopy2Widget.routePath,
          builder: (context, params) => CartCopy2Widget(
            isFavorite: params.getParam(
              'isFavorite',
              ParamType.bool,
            ),
          ),
        ),
        FFRoute(
          name: ListProductsBannersWidget.routeName,
          path: ListProductsBannersWidget.routePath,
          builder: (context, params) => ListProductsBannersWidget(
            subcategoryID: params.getParam(
              'subcategoryID',
              ParamType.int,
            ),
            subName: params.getParam(
              'subName',
              ParamType.String,
            ),
            categoryName: params.getParam(
              'categoryName',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: ListSaleBannersWidget.routeName,
          path: ListSaleBannersWidget.routePath,
          builder: (context, params) => ListSaleBannersWidget(),
        ),
        FFRoute(
          name: ListWaitingBsnnersWidget.routeName,
          path: ListWaitingBsnnersWidget.routePath,
          builder: (context, params) => ListWaitingBsnnersWidget(
            subcategoryID: params.getParam(
              'subcategoryID',
              ParamType.int,
            ),
            subName: params.getParam(
              'subName',
              ParamType.String,
            ),
            categoryName: params.getParam(
              'categoryName',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: CartGiftWidget.routeName,
          path: CartGiftWidget.routePath,
          builder: (context, params) => CartGiftWidget(),
        ),
        FFRoute(
          name: CartGiftOldWidget.routeName,
          path: CartGiftOldWidget.routePath,
          builder: (context, params) => CartGiftOldWidget(),
        ),
        FFRoute(
          name: DetailsDeliveryWidget.routeName,
          path: DetailsDeliveryWidget.routePath,
          builder: (context, params) => DetailsDeliveryWidget(
            statusUrl: params.getParam(
              'statusUrl',
              ParamType.String,
            ),
            trackID: params.getParam(
              'trackID',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: DetailsDelivTinkoffWidget.routeName,
          path: DetailsDelivTinkoffWidget.routePath,
          builder: (context, params) => DetailsDelivTinkoffWidget(
            statusUrl: params.getParam(
              'statusUrl',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: MakingOrderOnlinepaymentWidget.routeName,
          path: MakingOrderOnlinepaymentWidget.routePath,
          builder: (context, params) => MakingOrderOnlinepaymentWidget(),
        ),
        FFRoute(
          name: SuccessOrderCashWidget.routeName,
          path: SuccessOrderCashWidget.routePath,
          builder: (context, params) => SuccessOrderCashWidget(
            orderID: params.getParam(
              'orderID',
              ParamType.int,
            ),
          ),
        ),
        FFRoute(
          name: DetailsProductOldWidget.routeName,
          path: DetailsProductOldWidget.routePath,
          builder: (context, params) => DetailsProductOldWidget(
            productID: params.getParam(
              'productID',
              ParamType.int,
            ),
          ),
        ),
        FFRoute(
          name: ListNotificationsWidget.routeName,
          path: ListNotificationsWidget.routePath,
          builder: (context, params) => ListNotificationsWidget(),
        ),
        FFRoute(
          name: CartGiftCopyWidget.routeName,
          path: CartGiftCopyWidget.routePath,
          builder: (context, params) => CartGiftCopyWidget(),
        ),
        FFRoute(
          name: PaymentYouKassaCopyWidget.routeName,
          path: PaymentYouKassaCopyWidget.routePath,
          builder: (context, params) => PaymentYouKassaCopyWidget(
            paymentUrl: params.getParam(
              'paymentUrl',
              ParamType.String,
            ),
            orderID: params.getParam(
              'orderID',
              ParamType.int,
            ),
            orderType: params.getParam(
              'orderType',
              ParamType.String,
            ),
          ),
        )
      ].map((r) => r.toRoute(appStateNotifier)).toList(),
    );

extension NavParamExtensions on Map<String, String?> {
  Map<String, String> get withoutNulls => Map.fromEntries(
        entries
            .where((e) => e.value != null)
            .map((e) => MapEntry(e.key, e.value!)),
      );
}

extension NavigationExtensions on BuildContext {
  void goNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) =>
      !mounted || GoRouter.of(this).shouldRedirect(ignoreRedirect)
          ? null
          : goNamed(
              name,
              pathParameters: pathParameters,
              queryParameters: queryParameters,
              extra: extra,
            );

  void pushNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) =>
      !mounted || GoRouter.of(this).shouldRedirect(ignoreRedirect)
          ? null
          : pushNamed(
              name,
              pathParameters: pathParameters,
              queryParameters: queryParameters,
              extra: extra,
            );

  void safePop() {
    // If there is only one route on the stack, navigate to the initial
    // page instead of popping.
    if (canPop()) {
      pop();
    } else {
      go('/');
    }
  }
}

extension GoRouterExtensions on GoRouter {
  AppStateNotifier get appState => AppStateNotifier.instance;
  void prepareAuthEvent([bool ignoreRedirect = false]) =>
      appState.hasRedirect() && !ignoreRedirect
          ? null
          : appState.updateNotifyOnAuthChange(false);
  bool shouldRedirect(bool ignoreRedirect) =>
      !ignoreRedirect && appState.hasRedirect();
  void clearRedirectLocation() => appState.clearRedirectLocation();
  void setRedirectLocationIfUnset(String location) =>
      appState.updateNotifyOnAuthChange(false);
}

extension _GoRouterStateExtensions on GoRouterState {
  Map<String, dynamic> get extraMap =>
      extra != null ? extra as Map<String, dynamic> : {};
  Map<String, dynamic> get allParams => <String, dynamic>{}
    ..addAll(pathParameters)
    ..addAll(uri.queryParameters)
    ..addAll(extraMap);
  TransitionInfo get transitionInfo => extraMap.containsKey(kTransitionInfoKey)
      ? extraMap[kTransitionInfoKey] as TransitionInfo
      : TransitionInfo.appDefault();
}

class FFParameters {
  FFParameters(this.state, [this.asyncParams = const {}]);

  final GoRouterState state;
  final Map<String, Future<dynamic> Function(String)> asyncParams;

  Map<String, dynamic> futureParamValues = {};

  // Parameters are empty if the params map is empty or if the only parameter
  // present is the special extra parameter reserved for the transition info.
  bool get isEmpty =>
      state.allParams.isEmpty ||
      (state.allParams.length == 1 &&
          state.extraMap.containsKey(kTransitionInfoKey));
  bool isAsyncParam(MapEntry<String, dynamic> param) =>
      asyncParams.containsKey(param.key) && param.value is String;
  bool get hasFutures => state.allParams.entries.any(isAsyncParam);
  Future<bool> completeFutures() => Future.wait(
        state.allParams.entries.where(isAsyncParam).map(
          (param) async {
            final doc = await asyncParams[param.key]!(param.value)
                .onError((_, __) => null);
            if (doc != null) {
              futureParamValues[param.key] = doc;
              return true;
            }
            return false;
          },
        ),
      ).onError((_, __) => [false]).then((v) => v.every((e) => e));

  dynamic getParam<T>(
    String paramName,
    ParamType type, {
    bool isList = false,
    List<String>? collectionNamePath,
    StructBuilder<T>? structBuilder,
  }) {
    if (futureParamValues.containsKey(paramName)) {
      return futureParamValues[paramName];
    }
    if (!state.allParams.containsKey(paramName)) {
      return null;
    }
    final param = state.allParams[paramName];
    // Got parameter from `extras`, so just directly return it.
    if (param is! String) {
      return param;
    }
    // Return serialized value.
    return deserializeParam<T>(
      param,
      type,
      isList,
      collectionNamePath: collectionNamePath,
      structBuilder: structBuilder,
    );
  }
}

class FFRoute {
  const FFRoute({
    required this.name,
    required this.path,
    required this.builder,
    this.requireAuth = false,
    this.asyncParams = const {},
    this.routes = const [],
  });

  final String name;
  final String path;
  final bool requireAuth;
  final Map<String, Future<dynamic> Function(String)> asyncParams;
  final Widget Function(BuildContext, FFParameters) builder;
  final List<GoRoute> routes;

  GoRoute toRoute(AppStateNotifier appStateNotifier) => GoRoute(
        name: name,
        path: path,
        redirect: (context, state) {
          if (appStateNotifier.shouldRedirect) {
            final redirectLocation = appStateNotifier.getRedirectLocation();
            appStateNotifier.clearRedirectLocation();
            return redirectLocation;
          }

          if (requireAuth && !appStateNotifier.loggedIn) {
            appStateNotifier.setRedirectLocationIfUnset(state.uri.toString());
            return '/loading';
          }
          return null;
        },
        pageBuilder: (context, state) {
          fixStatusBarOniOS16AndBelow(context);
          final ffParams = FFParameters(state, asyncParams);
          final page = ffParams.hasFutures
              ? FutureBuilder(
                  future: ffParams.completeFutures(),
                  builder: (context, _) => builder(context, ffParams),
                )
              : builder(context, ffParams);
          final child = appStateNotifier.loading
              ? Container(
                  color: Colors.transparent,
                  child: Image.asset(
                    'assets/images/Splashscreen_(1).jpg',
                    fit: BoxFit.cover,
                  ),
                )
              : PushNotificationsHandler(child: page);

          final transitionInfo = state.transitionInfo;
          return transitionInfo.hasTransition
              ? CustomTransitionPage(
                  key: state.pageKey,
                  name: state.name,
                  child: child,
                  transitionDuration: transitionInfo.duration,
                  transitionsBuilder:
                      (context, animation, secondaryAnimation, child) =>
                          PageTransition(
                    type: transitionInfo.transitionType,
                    duration: transitionInfo.duration,
                    reverseDuration: transitionInfo.duration,
                    alignment: transitionInfo.alignment,
                    curve: transitionInfo.transitionType ==
                            PageTransitionType.scale
                        ? const Interval(0.0, 0.5)
                        : Curves.linear,
                    child: child,
                  ).buildTransitions(
                    context,
                    animation,
                    secondaryAnimation,
                    child,
                  ),
                )
              : MaterialPage(
                  key: state.pageKey, name: state.name, child: child);
        },
        routes: routes,
      );
}

class TransitionInfo {
  const TransitionInfo({
    required this.hasTransition,
    this.transitionType = PageTransitionType.fade,
    this.duration = const Duration(milliseconds: 300),
    this.alignment,
  });

  final bool hasTransition;
  final PageTransitionType transitionType;
  final Duration duration;
  final Alignment? alignment;

  static TransitionInfo appDefault() => TransitionInfo(hasTransition: false);
}

class RootPageContext {
  const RootPageContext(this.isRootPage, [this.errorRoute]);
  final bool isRootPage;
  final String? errorRoute;

  static bool isInactiveRootPage(BuildContext context) {
    final rootPageContext = context.read<RootPageContext?>();
    final isRootPage = rootPageContext?.isRootPage ?? false;
    final location = GoRouterState.of(context).uri.toString();
    return isRootPage &&
        location != '/' &&
        location != rootPageContext?.errorRoute;
  }

  static Widget wrap(Widget child, {String? errorRoute}) => Provider.value(
        value: RootPageContext(true, errorRoute),
        child: child,
      );
}

extension GoRouterLocationExtension on GoRouter {
  String getCurrentLocation() {
    final RouteMatch lastMatch = routerDelegate.currentConfiguration.last;
    final RouteMatchList matchList = lastMatch is ImperativeRouteMatch
        ? lastMatch.matches
        : routerDelegate.currentConfiguration;
    return matchList.uri.toString();
  }
}
