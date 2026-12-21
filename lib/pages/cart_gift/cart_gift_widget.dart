import '/auth/firebase_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/schema/enums/enums.dart';
import '/backend/schema/structs/index.dart';
import '/backend/supabase/supabase.dart';
import '/components/cart_item/cart_item_widget.dart';
import '/components/empty_state_bern/empty_state_bern_widget.dart';
import '/components/nav_bar/nav_bar_widget.dart';
import '/components/product_component/product_component_widget.dart';
import '/components/product_gift_component/product_gift_component_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/success/suc_element/suc_element_widget.dart';
import '/success/suc_product_in_cart/suc_product_in_cart_widget.dart';
import '/success/suc_product_in_favorite/suc_product_in_favorite_widget.dart';
import '/warning/warn_delete_product_in_cart/warn_delete_product_in_cart_widget.dart';
import '/warning/warn_element_button/warn_element_button_widget.dart';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'cart_gift_model.dart';
import '/shared/index.dart';
export 'cart_gift_model.dart';

class CartGiftWidget extends StatefulWidget {
  const CartGiftWidget({super.key});

  static String routeName = 'Cart_gift';
  static String routePath = '/cartGift';

  @override
  State<CartGiftWidget> createState() => _CartGiftWidgetState();
}

class _CartGiftWidgetState extends State<CartGiftWidget> {
  late CartGiftModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CartGiftModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      Function() _navigate = () {};
      if (valueOrDefault<bool>(currentUserDocument?.disabled, false) == true) {
        await showModalBottomSheet(
          isScrollControlled: true,
          backgroundColor: Colors.transparent,
          enableDrag: false,
          context: context,
          builder: (context) {
            return WebViewAware(
              child: GestureDetector(
                onTap: () {
                  FocusScope.of(context).unfocus();
                  FocusManager.instance.primaryFocus?.unfocus();
                },
                child: Padding(
                  padding: MediaQuery.viewInsetsOf(context),
                  child: SucElementWidget(
                    text:
                        'Ваша учетная запись заблокирована. По всем вопросам обратитесь в службу поддержки sales@bernovich.by',
                  ),
                ),
              ),
            );
          },
        ).then((value) => safeSetState(() {}));

        GoRouter.of(context).prepareAuthEvent();
        await authManager.signOut();
        GoRouter.of(context).clearRedirectLocation();

        _navigate =
            () => context.goNamedAuth(LoadingWidget.routeName, context.mounted);

        _navigate();
        return;
      }
      _model.isFavorite = false;
      safeSetState(() {});
      _model.currentVersion = await actions.getCurrentVersion();
      if (AppVersionChecker.shouldPromptUpdate(_model.currentVersion, getRemoteConfigString('latestVersion'))) {
        if (isAndroid) {
          await showModalBottomSheet(
            isScrollControlled: true,
            backgroundColor: Colors.transparent,
            enableDrag: false,
            context: context,
            builder: (context) {
              return WebViewAware(
                child: GestureDetector(
                  onTap: () {
                    FocusScope.of(context).unfocus();
                    FocusManager.instance.primaryFocus?.unfocus();
                  },
                  child: Padding(
                    padding: MediaQuery.viewInsetsOf(context),
                    child: WarnElementButtonWidget(
                      text: 'Перейдите в Play market для обновления',
                      buttonTxt: 'Перейти',
                      action: () async {
                        await launchURL(
                            'https://play.google.com/store/apps/details?id=bernovich.cosmetics.app');
                        Navigator.pop(context);
                      },
                    ),
                  ),
                ),
              );
            },
          ).then((value) => safeSetState(() {}));
        } else {
          await showModalBottomSheet(
            isScrollControlled: true,
            backgroundColor: Colors.transparent,
            enableDrag: false,
            context: context,
            builder: (context) {
              return WebViewAware(
                child: GestureDetector(
                  onTap: () {
                    FocusScope.of(context).unfocus();
                    FocusManager.instance.primaryFocus?.unfocus();
                  },
                  child: Padding(
                    padding: MediaQuery.viewInsetsOf(context),
                    child: WarnElementButtonWidget(
                      text: 'Перейдите в AppStore для обновления',
                      buttonTxt: 'Перейти',
                      action: () async {
                        await launchURL(
                            'https://apps.apple.com/us/app/bernovich/id6766462438');
                        Navigator.pop(context);
                      },
                    ),
                  ),
                ),
              );
            },
          ).then((value) => safeSetState(() {}));
        }
      }

      _navigate();
    });

    _model.switchIskraValue = FFAppState().useBonuses;
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: PopScope(
        canPop: false,
        child: Scaffold(
          key: scaffoldKey,
          backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
          appBar: AppBar(
            backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
            automaticallyImplyLeading: false,
            title: Container(
              width: MediaQuery.sizeOf(context).width * 1.0,
              height: 28.0,
              decoration: BoxDecoration(),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8.0),
                child: Image.asset(
                  'assets/images/logo_text.png',
                  width: 200.0,
                  height: 200.0,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            actions: [],
            centerTitle: false,
            elevation: 0.0,
          ),
          body: Container(
            height: MediaQuery.sizeOf(context).height * 0.9,
            decoration: BoxDecoration(),
            child: Column(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                FutureBuilder<List<UsersWithOrdersRow>>(
                  future: (_model.requestCompleter3 ??=
                          Completer<List<UsersWithOrdersRow>>()
                            ..complete(UsersWithOrdersTable().querySingleRow(
                              queryFn: (q) => q.eqOrNull(
                                'firebase_uid',
                                currentUserUid,
                              ),
                            )))
                      .future,
                  builder: (context, snapshot) {
                    // Customize what your widget looks like when it's loading.
                    if (snapshot.hasError) {
                      return const AppErrorView();
                    }
                    if (!snapshot.hasData) {
                      return Center(
                        child: SizedBox(
                          width: 10.0,
                          height: 10.0,
                          child: CircularProgressIndicator(
                            valueColor: AlwaysStoppedAnimation<Color>(
                              Color(0xFFCD8882),
                            ),
                          ),
                        ),
                      );
                    }
                    return Container(
                      height: MediaQuery.sizeOf(context).height * 0.79,
                      decoration: BoxDecoration(),
                      child: FutureBuilder<List<CartSummaryRow>>(
                        future: (_model.requestCompleter1 ??=
                                Completer<List<CartSummaryRow>>()
                                  ..complete(CartSummaryTable().querySingleRow(
                                    queryFn: (q) => q.eqOrNull(
                                      'user_id',
                                      loggedIn
                                          ? currentUserUid
                                          : FFAppState().guestUid,
                                    ),
                                  )))
                            .future,
                        builder: (context, snapshot) {
                          // Customize what your widget looks like when it's loading.
                          if (snapshot.hasError) {
                            return const AppErrorView();
                          }
                          if (!snapshot.hasData) {
                            return Center(
                              child: SizedBox(
                                width: 10.0,
                                height: 10.0,
                                child: CircularProgressIndicator(
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    Color(0xFFCD8882),
                                  ),
                                ),
                              ),
                            );
                          }
                          List<CartSummaryRow>
                              cartSummaryGlobalCartSummaryRowList =
                              snapshot.data!;

                          final cartSummaryGlobalCartSummaryRow =
                              cartSummaryGlobalCartSummaryRowList.isNotEmpty
                                  ? cartSummaryGlobalCartSummaryRowList.first
                                  : null;

                          return Container(
                            decoration: BoxDecoration(),
                            child: FutureBuilder<List<CartItemsDetailsRow>>(
                              future: (_model.requestCompleter2 ??=
                                      Completer<List<CartItemsDetailsRow>>()
                                        ..complete(
                                            CartItemsDetailsTable().queryRows(
                                          queryFn: (q) => q
                                              .eqOrNull(
                                                'user_id',
                                                loggedIn
                                                    ? currentUserUid
                                                    : FFAppState().guestUid,
                                              )
                                              .order('id'),
                                        )))
                                  .future,
                              builder: (context, snapshot) {
                                // Customize what your widget looks like when it's loading.
                                if (snapshot.hasError) {
                                  return const AppErrorView();
                                }
                                if (!snapshot.hasData) {
                                  return Center(
                                    child: SizedBox(
                                      width: 10.0,
                                      height: 10.0,
                                      child: CircularProgressIndicator(
                                        valueColor:
                                            AlwaysStoppedAnimation<Color>(
                                          Color(0xFFCD8882),
                                        ),
                                      ),
                                    ),
                                  );
                                }
                                List<CartItemsDetailsRow>
                                    cartItemsCartItemsDetailsRowList =
                                    snapshot.data!;

                                return Container(
                                  decoration: BoxDecoration(),
                                  child: Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        20.0, 0.0, 20.0, 0.0),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        Container(
                                          width:
                                              MediaQuery.sizeOf(context).width *
                                                  1.0,
                                          decoration: BoxDecoration(
                                            color: FlutterFlowTheme.of(context)
                                                .primaryBackground,
                                          ),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              Expanded(
                                                flex: 1,
                                                child: InkWell(
                                                  splashColor:
                                                      Colors.transparent,
                                                  focusColor:
                                                      Colors.transparent,
                                                  hoverColor:
                                                      Colors.transparent,
                                                  highlightColor:
                                                      Colors.transparent,
                                                  onTap: () async {
                                                    _model.isFavorite = false;
                                                    safeSetState(() {});
                                                  },
                                                  child: Container(
                                                    width: 100.0,
                                                    decoration: BoxDecoration(),
                                                    child: Padding(
                                                      padding:
                                                          EdgeInsets.all(6.0),
                                                      child: Text(
                                                        'КОРЗИНА (${FFAppState().cartItemsCount.toString()})',
                                                        textAlign:
                                                            TextAlign.center,
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .override(
                                                                  fontFamily: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMediumFamily,
                                                                  color: _model
                                                                              .isFavorite ==
                                                                          false
                                                                      ? FlutterFlowTheme.of(
                                                                              context)
                                                                          .accent1
                                                                      : FlutterFlowTheme.of(
                                                                              context)
                                                                          .primaryText,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  useGoogleFonts:
                                                                      !FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMediumIsCustom,
                                                                ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              Expanded(
                                                flex: 1,
                                                child: InkWell(
                                                  splashColor:
                                                      Colors.transparent,
                                                  focusColor:
                                                      Colors.transparent,
                                                  hoverColor:
                                                      Colors.transparent,
                                                  highlightColor:
                                                      Colors.transparent,
                                                  onTap: () async {
                                                    _model.isFavorite = true;
                                                    safeSetState(() {});
                                                  },
                                                  child: Container(
                                                    width: 100.0,
                                                    decoration: BoxDecoration(),
                                                    child: Padding(
                                                      padding:
                                                          EdgeInsets.all(6.0),
                                                      child: Text(
                                                        'ИЗБРАННОЕ (${valueOrDefault<String>(
                                                          FFAppState()
                                                              .favorites
                                                              .length
                                                              .toString(),
                                                          '0',
                                                        )})',
                                                        textAlign:
                                                            TextAlign.center,
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .override(
                                                                  fontFamily: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMediumFamily,
                                                                  color: _model
                                                                              .isFavorite ==
                                                                          true
                                                                      ? FlutterFlowTheme.of(
                                                                              context)
                                                                          .accent1
                                                                      : FlutterFlowTheme.of(
                                                                              context)
                                                                          .primaryText,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  useGoogleFonts:
                                                                      !FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMediumIsCustom,
                                                                ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ].divide(SizedBox(width: 12.0)),
                                          ),
                                        ),
                                        Container(
                                          width:
                                              MediaQuery.sizeOf(context).width *
                                                  1.0,
                                          height: 1.0,
                                          decoration: BoxDecoration(
                                            color: FlutterFlowTheme.of(context)
                                                .secondaryText,
                                          ),
                                        ),
                                        FutureBuilder<List<CurrencyRatesRow>>(
                                          future: CurrencyRatesTable()
                                              .querySingleRow(
                                            queryFn: (q) => q,
                                          ),
                                          builder: (context, snapshot) {
                                            // Customize what your widget looks like when it's loading.
                                            if (snapshot.hasError) {
                                              return const AppErrorView();
                                            }
                                            if (snapshot.hasError) {
                                              return const AppErrorView();
                                            }
                                            if (!snapshot.hasData) {
                                              return Center(
                                                child: SizedBox(
                                                  width: 10.0,
                                                  height: 10.0,
                                                  child:
                                                      CircularProgressIndicator(
                                                    valueColor:
                                                        AlwaysStoppedAnimation<
                                                            Color>(
                                                      Color(0xFFCD8882),
                                                    ),
                                                  ),
                                                ),
                                              );
                                            }
                                            List<CurrencyRatesRow>
                                                currencyRateCurrencyRatesRowList =
                                                snapshot.data!;

                                            final currencyRateCurrencyRatesRow =
                                                currencyRateCurrencyRatesRowList
                                                        .isNotEmpty
                                                    ? currencyRateCurrencyRatesRowList
                                                        .first
                                                    : null;

                                            return Container(
                                              width: MediaQuery.sizeOf(context)
                                                      .width *
                                                  1.0,
                                              height: MediaQuery.sizeOf(context)
                                                      .height *
                                                  0.77,
                                              decoration: BoxDecoration(),
                                              child: Builder(
                                                builder: (context) {
                                                  if (_model.isFavorite) {
                                                    return Container(
                                                      decoration:
                                                          BoxDecoration(),
                                                      child: Builder(
                                                        builder: (context) {
                                                          if (FFAppState()
                                                                  .favorites
                                                                  .length >
                                                              0) {
                                                            return Builder(
                                                              builder:
                                                                  (context) {
                                                                final favorites =
                                                                    FFAppState()
                                                                        .favorites
                                                                        .toList();

                                                                return GridView
                                                                    .builder(
                                                                  padding:
                                                                      EdgeInsets
                                                                          .fromLTRB(
                                                                    0,
                                                                    0,
                                                                    0,
                                                                    70.0,
                                                                  ),
                                                                  gridDelegate:
                                                                      SliverGridDelegateWithFixedCrossAxisCount(
                                                                    crossAxisCount:
                                                                        2,
                                                                    crossAxisSpacing:
                                                                        10.0,
                                                                    mainAxisSpacing:
                                                                        30.0,
                                                                    childAspectRatio:
                                                                        0.56,
                                                                  ),
                                                                  scrollDirection:
                                                                      Axis.vertical,
                                                                  itemCount:
                                                                      favorites
                                                                          .length,
                                                                  itemBuilder:
                                                                      (context,
                                                                          favoritesIndex) {
                                                                    final favoritesItem =
                                                                        favorites[
                                                                            favoritesIndex];
                                                                    return FutureBuilder<
                                                                        List<
                                                                            ProductsWithDetailsRow>>(
                                                                      future: ProductsWithDetailsTable()
                                                                          .querySingleRow(
                                                                        queryFn:
                                                                            (q) =>
                                                                                q.eqOrNull(
                                                                          'id',
                                                                          favoritesItem,
                                                                        ),
                                                                      ),
                                                                      builder:
                                                                          (context,
                                                                              snapshot) {
                                                                        // Customize what your widget looks like when it's loading.
                                                                        if (snapshot.hasError) {
                                                                          return const AppErrorView();
                                                                        }
                                                                        if (!snapshot
                                                                            .hasData) {
                                                                          return Center(
                                                                            child:
                                                                                SizedBox(
                                                                              width: 10.0,
                                                                              height: 10.0,
                                                                              child: CircularProgressIndicator(
                                                                                valueColor: AlwaysStoppedAnimation<Color>(
                                                                                  Color(0xFFCD8882),
                                                                                ),
                                                                              ),
                                                                            ),
                                                                          );
                                                                        }
                                                                        List<ProductsWithDetailsRow>
                                                                            productComponentProductsWithDetailsRowList =
                                                                            snapshot.data!;

                                                                        final productComponentProductsWithDetailsRow = productComponentProductsWithDetailsRowList.isNotEmpty
                                                                            ? productComponentProductsWithDetailsRowList.first
                                                                            : null;

                                                                        return ProductComponentWidget(
                                                                          key: Key(
                                                                              'Keybsf_${favoritesIndex}_of_${favorites.length}'),
                                                                          productRow:
                                                                              productComponentProductsWithDetailsRow!,
                                                                          cartItemsRows:
                                                                              cartItemsCartItemsDetailsRowList,
                                                                          currencyRate:
                                                                              currencyRateCurrencyRatesRow!.rate,
                                                                          addToCart:
                                                                              () async {
                                                                            if (loggedIn) {
                                                                              if (productComponentProductsWithDetailsRow.countInStock! > 0) {
                                                                                _model.newItemFavorites = await CartItemsTable().insert({
                                                                                  'name': productComponentProductsWithDetailsRow.name,
                                                                                  'count': 1,
                                                                                  'user_id': currentUserUid,
                                                                                  'weight': productComponentProductsWithDetailsRow.weight,
                                                                                  'product_id': productComponentProductsWithDetailsRow.id,
                                                                                  'color': productComponentProductsWithDetailsRow.color,
                                                                                  'cover': productComponentProductsWithDetailsRow.photo,
                                                                                  'price_full': 1.0,
                                                                                });
                                                                                if (valueOrDefault(currentUserDocument?.countryIso, '') == 'RU') {
                                                                                  await CartItemsTable().update(
                                                                                    data: {
                                                                                      'price_cur': functions.getRoublePrice(productComponentProductsWithDetailsRow.discountPrice!, currencyRateCurrencyRatesRow.rate).toDouble(),
                                                                                      'sum_position_cur': functions.getRoublePrice(productComponentProductsWithDetailsRow.discountPrice!, currencyRateCurrencyRatesRow.rate).toDouble(),
                                                                                      'currency_code': 'RUB',
                                                                                      'price_full_cur': functions.getRoublePrice(productComponentProductsWithDetailsRow.priceBel!, currencyRateCurrencyRatesRow.rate).toDouble(),
                                                                                      'sum_pos_full_cur': functions.getRoublePrice(productComponentProductsWithDetailsRow.priceBel!, currencyRateCurrencyRatesRow.rate).toDouble(),
                                                                                    },
                                                                                    matchingRows: (rows) => rows.eqOrNull(
                                                                                      'id',
                                                                                      _model.newItemFavorites?.id,
                                                                                    ),
                                                                                  );
                                                                                }
                                                                                safeSetState(() => _model.requestCompleter2 = null);
                                                                                await _model.waitForRequestCompleted2();
                                                                                safeSetState(() => _model.requestCompleter1 = null);
                                                                                await _model.waitForRequestCompleted1();
                                                                                await Future.delayed(
                                                                                  Duration(
                                                                                    milliseconds: 200,
                                                                                  ),
                                                                                );
                                                                                _model.cartItemsCount12 = await UsersWithOrdersTable().queryRows(
                                                                                  queryFn: (q) => q.eqOrNull(
                                                                                    'firebase_uid',
                                                                                    currentUserUid,
                                                                                  ),
                                                                                );
                                                                                FFAppState().addToCartItems(productComponentProductsWithDetailsRow.id!);
                                                                                FFAppState().cartItemsCount = (_model.cartItemsCount12?.firstOrNull?.cartItems ?? 0);
                                                                                safeSetState(() {});
                                                                                await showModalBottomSheet(
                                                                                  isScrollControlled: true,
                                                                                  backgroundColor: Colors.transparent,
                                                                                  barrierColor: Color(0x80FCFBFB),
                                                                                  enableDrag: false,
                                                                                  context: context,
                                                                                  builder: (context) {
                                                                                    return WebViewAware(
                                                                                      child: GestureDetector(
                                                                                        onTap: () {
                                                                                          FocusScope.of(context).unfocus();
                                                                                          FocusManager.instance.primaryFocus?.unfocus();
                                                                                        },
                                                                                        child: Padding(
                                                                                          padding: MediaQuery.viewInsetsOf(context),
                                                                                          child: SucProductInCartWidget(
                                                                                            cartItem: _model.newItemFavorites!,
                                                                                          ),
                                                                                        ),
                                                                                      ),
                                                                                    );
                                                                                  },
                                                                                ).then((value) => safeSetState(() {}));
                                                                              }
                                                                            } else {
                                                                              if (productComponentProductsWithDetailsRow.countInStock! > 0) {
                                                                                _model.newItemFavoritesGuest = await CartItemsTable().insert({
                                                                                  'name': productComponentProductsWithDetailsRow.name,
                                                                                  'count': 1,
                                                                                  'price': productComponentProductsWithDetailsRow.discountPrice,
                                                                                  'sum_position': 1 * (productComponentProductsWithDetailsRow.discountPrice!),
                                                                                  'user_id': FFAppState().guestUid,
                                                                                  'weight': productComponentProductsWithDetailsRow.weight,
                                                                                  'product_id': productComponentProductsWithDetailsRow.id,
                                                                                  'color': productComponentProductsWithDetailsRow.color,
                                                                                  'cover': productComponentProductsWithDetailsRow.photo,
                                                                                  'price_full': productComponentProductsWithDetailsRow.priceBel,
                                                                                  'sum_position_full': productComponentProductsWithDetailsRow.priceBel,
                                                                                });
                                                                                if (valueOrDefault(currentUserDocument?.countryIso, '') == 'RU') {
                                                                                  await CartItemsTable().update(
                                                                                    data: {
                                                                                      'price_cur': functions.getRoublePrice(productComponentProductsWithDetailsRow.discountPrice!, currencyRateCurrencyRatesRow.rate).toDouble(),
                                                                                      'sum_position_cur': functions.getRoublePrice(productComponentProductsWithDetailsRow.discountPrice!, currencyRateCurrencyRatesRow.rate).toDouble(),
                                                                                      'currency_code': 'RUB',
                                                                                      'price_full_cur': functions.getRoublePrice(productComponentProductsWithDetailsRow.priceBel!, currencyRateCurrencyRatesRow.rate).toDouble(),
                                                                                      'sum_pos_full_cur': functions.getRoublePrice(productComponentProductsWithDetailsRow.priceBel!, currencyRateCurrencyRatesRow.rate).toDouble(),
                                                                                    },
                                                                                    matchingRows: (rows) => rows.eqOrNull(
                                                                                      'id',
                                                                                      _model.newItemFavoritesGuest?.id,
                                                                                    ),
                                                                                  );
                                                                                }
                                                                                safeSetState(() => _model.requestCompleter2 = null);
                                                                                await _model.waitForRequestCompleted2();
                                                                                await Future.delayed(
                                                                                  Duration(
                                                                                    milliseconds: 200,
                                                                                  ),
                                                                                );
                                                                                _model.cartItemsCountGuestFavorite = await GuestsWithDataTable().queryRows(
                                                                                  queryFn: (q) => q.eqOrNull(
                                                                                    'guest_uid',
                                                                                    FFAppState().guestUid,
                                                                                  ),
                                                                                );
                                                                                FFAppState().addToCartItems(productComponentProductsWithDetailsRow.id!);
                                                                                FFAppState().cartItemsCount = (_model.cartItemsCountGuestFavorite?.firstOrNull?.totalItems ?? 0);
                                                                                safeSetState(() {});
                                                                                await showModalBottomSheet(
                                                                                  isScrollControlled: true,
                                                                                  backgroundColor: Colors.transparent,
                                                                                  barrierColor: Color(0x80FCFBFB),
                                                                                  enableDrag: false,
                                                                                  context: context,
                                                                                  builder: (context) {
                                                                                    return WebViewAware(
                                                                                      child: GestureDetector(
                                                                                        onTap: () {
                                                                                          FocusScope.of(context).unfocus();
                                                                                          FocusManager.instance.primaryFocus?.unfocus();
                                                                                        },
                                                                                        child: Padding(
                                                                                          padding: MediaQuery.viewInsetsOf(context),
                                                                                          child: SucProductInCartWidget(
                                                                                            cartItem: _model.newItemFavoritesGuest!,
                                                                                          ),
                                                                                        ),
                                                                                      ),
                                                                                    );
                                                                                  },
                                                                                ).then((value) => safeSetState(() {}));
                                                                              } else {
                                                                                await showModalBottomSheet(
                                                                                  isScrollControlled: true,
                                                                                  backgroundColor: Colors.transparent,
                                                                                  enableDrag: false,
                                                                                  context: context,
                                                                                  builder: (context) {
                                                                                    return WebViewAware(
                                                                                      child: GestureDetector(
                                                                                        onTap: () {
                                                                                          FocusScope.of(context).unfocus();
                                                                                          FocusManager.instance.primaryFocus?.unfocus();
                                                                                        },
                                                                                        child: Padding(
                                                                                          padding: MediaQuery.viewInsetsOf(context),
                                                                                          child: WarnElementButtonWidget(
                                                                                            text: 'Войдите, чтобы отслеживать товар',
                                                                                            buttonTxt: 'Войти',
                                                                                            action: () async {
                                                                                              context.pushNamed(LoginWidget.routeName);
                                                                                            },
                                                                                          ),
                                                                                        ),
                                                                                      ),
                                                                                    );
                                                                                  },
                                                                                ).then((value) => safeSetState(() {}));
                                                                              }
                                                                            }

                                                                            safeSetState(() {});
                                                                          },
                                                                          removeCart:
                                                                              () async {
                                                                            safeSetState(() =>
                                                                                _model.requestCompleter2 = null);
                                                                            await _model.waitForRequestCompleted2();
                                                                            safeSetState(() =>
                                                                                _model.requestCompleter1 = null);
                                                                            await _model.waitForRequestCompleted1();
                                                                            await CartItemsTable().delete(
                                                                              matchingRows: (rows) => rows.eqOrNull(
                                                                                'id',
                                                                                cartItemsCartItemsDetailsRowList.where((e) => e.productId == productComponentProductsWithDetailsRow.id).toList().firstOrNull?.id,
                                                                              ),
                                                                            );
                                                                            safeSetState(() =>
                                                                                _model.requestCompleter2 = null);
                                                                            await _model.waitForRequestCompleted2();
                                                                            await Future.delayed(
                                                                              Duration(
                                                                                milliseconds: 200,
                                                                              ),
                                                                            );
                                                                            if (loggedIn) {
                                                                              _model.cartItemsCount13 = await UsersWithOrdersTable().queryRows(
                                                                                queryFn: (q) => q.eqOrNull(
                                                                                  'firebase_uid',
                                                                                  currentUserUid,
                                                                                ),
                                                                              );
                                                                              FFAppState().removeFromCartItems(productComponentProductsWithDetailsRow.id!);
                                                                              FFAppState().cartItemsCount = (_model.cartItemsCount13?.firstOrNull?.cartItems ?? 0);
                                                                              safeSetState(() {});
                                                                            } else {
                                                                              _model.cartItemsCountFevoriteRemove = await GuestsWithDataTable().queryRows(
                                                                                queryFn: (q) => q.eqOrNull(
                                                                                  'guest_uid',
                                                                                  FFAppState().guestUid,
                                                                                ),
                                                                              );
                                                                              FFAppState().removeFromCartItems(productComponentProductsWithDetailsRow.id!);
                                                                              FFAppState().cartItemsCount = (_model.cartItemsCountFevoriteRemove?.firstOrNull?.totalItems ?? 0);
                                                                              safeSetState(() {});
                                                                            }

                                                                            safeSetState(() {});
                                                                          },
                                                                          favorite:
                                                                              () async {
                                                                            FFAppState().removeFromFavorites(productComponentProductsWithDetailsRow.id!);
                                                                            safeSetState(() {});
                                                                          },
                                                                          unfavorite:
                                                                              () async {
                                                                            FFAppState().addToFavorites(productComponentProductsWithDetailsRow.id!);
                                                                            safeSetState(() {});
                                                                          },
                                                                          removeWaitlist:
                                                                              () async {
                                                                            if (loggedIn) {
                                                                              await showModalBottomSheet(
                                                                                isScrollControlled: true,
                                                                                backgroundColor: Colors.transparent,
                                                                                enableDrag: false,
                                                                                context: context,
                                                                                builder: (context) {
                                                                                  return WebViewAware(
                                                                                    child: GestureDetector(
                                                                                      onTap: () {
                                                                                        FocusScope.of(context).unfocus();
                                                                                        FocusManager.instance.primaryFocus?.unfocus();
                                                                                      },
                                                                                      child: Padding(
                                                                                        padding: MediaQuery.viewInsetsOf(context),
                                                                                        child: WarnElementButtonWidget(
                                                                                          text: 'Вы отслеживаете данный товар',
                                                                                          buttonTxt: 'Не отслеживать',
                                                                                          action: () async {
                                                                                            FFAppState().removeFromWaitlist(productComponentProductsWithDetailsRow.id!);
                                                                                            _model.waitItemEmptyFavorites2 = await WaitlistTable().queryRows(
                                                                                              queryFn: (q) => q
                                                                                                  .eqOrNull(
                                                                                                    'user_id',
                                                                                                    currentUserUid,
                                                                                                  )
                                                                                                  .eqOrNull(
                                                                                                    'product_id',
                                                                                                    favoritesItem,
                                                                                                  ),
                                                                                            );
                                                                                            await WaitlistTable().delete(
                                                                                              matchingRows: (rows) => rows.eqOrNull(
                                                                                                'id',
                                                                                                _model.waitItemEmptyFavorites2?.firstOrNull?.id,
                                                                                              ),
                                                                                            );
                                                                                            await showModalBottomSheet(
                                                                                              isScrollControlled: true,
                                                                                              backgroundColor: Colors.transparent,
                                                                                              enableDrag: false,
                                                                                              context: context,
                                                                                              builder: (context) {
                                                                                                return WebViewAware(
                                                                                                  child: GestureDetector(
                                                                                                    onTap: () {
                                                                                                      FocusScope.of(context).unfocus();
                                                                                                      FocusManager.instance.primaryFocus?.unfocus();
                                                                                                    },
                                                                                                    child: Padding(
                                                                                                      padding: MediaQuery.viewInsetsOf(context),
                                                                                                      child: SucElementWidget(
                                                                                                        text: 'Вы больше не отслеживаете товар.',
                                                                                                      ),
                                                                                                    ),
                                                                                                  ),
                                                                                                );
                                                                                              },
                                                                                            ).then((value) => safeSetState(() {}));

                                                                                            Navigator.pop(context);
                                                                                          },
                                                                                        ),
                                                                                      ),
                                                                                    ),
                                                                                  );
                                                                                },
                                                                              ).then((value) => safeSetState(() {}));
                                                                            } else {
                                                                              await showModalBottomSheet(
                                                                                isScrollControlled: true,
                                                                                backgroundColor: Colors.transparent,
                                                                                enableDrag: false,
                                                                                context: context,
                                                                                builder: (context) {
                                                                                  return WebViewAware(
                                                                                    child: GestureDetector(
                                                                                      onTap: () {
                                                                                        FocusScope.of(context).unfocus();
                                                                                        FocusManager.instance.primaryFocus?.unfocus();
                                                                                      },
                                                                                      child: Padding(
                                                                                        padding: MediaQuery.viewInsetsOf(context),
                                                                                        child: WarnElementButtonWidget(
                                                                                          text: 'Войдите, чтобы отслеживать товар.',
                                                                                          buttonTxt: 'Войти',
                                                                                          action: () async {
                                                                                            context.pushNamed(LoginWidget.routeName);
                                                                                          },
                                                                                        ),
                                                                                      ),
                                                                                    ),
                                                                                  );
                                                                                },
                                                                              ).then((value) => safeSetState(() {}));
                                                                            }

                                                                            safeSetState(() {});
                                                                          },
                                                                          addWaitlist:
                                                                              () async {
                                                                            if (loggedIn) {
                                                                              await showModalBottomSheet(
                                                                                isScrollControlled: true,
                                                                                backgroundColor: Colors.transparent,
                                                                                enableDrag: false,
                                                                                context: context,
                                                                                builder: (context) {
                                                                                  return WebViewAware(
                                                                                    child: GestureDetector(
                                                                                      onTap: () {
                                                                                        FocusScope.of(context).unfocus();
                                                                                        FocusManager.instance.primaryFocus?.unfocus();
                                                                                      },
                                                                                      child: Padding(
                                                                                        padding: MediaQuery.viewInsetsOf(context),
                                                                                        child: WarnElementButtonWidget(
                                                                                          text: 'Товар не в наличии. Следить за поступлением?',
                                                                                          buttonTxt: 'Следить',
                                                                                          action: () async {
                                                                                            FFAppState().addToWaitlist(productComponentProductsWithDetailsRow.id!);
                                                                                            safeSetState(() {});
                                                                                            await WaitlistTable().insert({
                                                                                              'product_id': productComponentProductsWithDetailsRow.id,
                                                                                              'user_id': currentUserUid,
                                                                                            });
                                                                                            await showModalBottomSheet(
                                                                                              isScrollControlled: true,
                                                                                              backgroundColor: Colors.transparent,
                                                                                              enableDrag: false,
                                                                                              context: context,
                                                                                              builder: (context) {
                                                                                                return WebViewAware(
                                                                                                  child: GestureDetector(
                                                                                                    onTap: () {
                                                                                                      FocusScope.of(context).unfocus();
                                                                                                      FocusManager.instance.primaryFocus?.unfocus();
                                                                                                    },
                                                                                                    child: Padding(
                                                                                                      padding: MediaQuery.viewInsetsOf(context),
                                                                                                      child: SucElementWidget(
                                                                                                        text: 'Вы получите уведомление о поступлении товара.',
                                                                                                      ),
                                                                                                    ),
                                                                                                  ),
                                                                                                );
                                                                                              },
                                                                                            ).then((value) => safeSetState(() {}));

                                                                                            Navigator.pop(context);
                                                                                          },
                                                                                        ),
                                                                                      ),
                                                                                    ),
                                                                                  );
                                                                                },
                                                                              ).then((value) => safeSetState(() {}));
                                                                            } else {
                                                                              await showModalBottomSheet(
                                                                                isScrollControlled: true,
                                                                                backgroundColor: Colors.transparent,
                                                                                enableDrag: false,
                                                                                context: context,
                                                                                builder: (context) {
                                                                                  return WebViewAware(
                                                                                    child: GestureDetector(
                                                                                      onTap: () {
                                                                                        FocusScope.of(context).unfocus();
                                                                                        FocusManager.instance.primaryFocus?.unfocus();
                                                                                      },
                                                                                      child: Padding(
                                                                                        padding: MediaQuery.viewInsetsOf(context),
                                                                                        child: WarnElementButtonWidget(
                                                                                          text: 'Войдите, чтобы отслеживать товар.',
                                                                                          buttonTxt: 'Войти',
                                                                                          action: () async {
                                                                                            context.pushNamed(LoginWidget.routeName);
                                                                                          },
                                                                                        ),
                                                                                      ),
                                                                                    ),
                                                                                  );
                                                                                },
                                                                              ).then((value) => safeSetState(() {}));
                                                                            }
                                                                          },
                                                                        );
                                                                      },
                                                                    );
                                                                  },
                                                                );
                                                              },
                                                            );
                                                          } else {
                                                            return Column(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              children: [
                                                                wrapWithModel(
                                                                  model: _model
                                                                      .emptyStateBernModel1,
                                                                  updateCallback: () =>
                                                                      safeSetState(
                                                                          () {}),
                                                                  child:
                                                                      EmptyStateBernWidget(
                                                                    title:
                                                                        'Избранное пусто',
                                                                    body:
                                                                        'Самые желанные находки впереди. Добавляйте товары в избранное, чтобы не потерять',
                                                                  ),
                                                                ),
                                                                Align(
                                                                  alignment:
                                                                      AlignmentDirectional(
                                                                          -1.0,
                                                                          0.0),
                                                                  child:
                                                                      Padding(
                                                                    padding: EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            0.0,
                                                                            0.0,
                                                                            0.0,
                                                                            20.0),
                                                                    child: Text(
                                                                      'ВАС МОЖЕТ ЗАИНТЕРЕСОВАТЬ',
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .override(
                                                                            fontFamily:
                                                                                FlutterFlowTheme.of(context).bodyMediumFamily,
                                                                            fontSize:
                                                                                12.0,
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FontWeight.w500,
                                                                            useGoogleFonts:
                                                                                !FlutterFlowTheme.of(context).bodyMediumIsCustom,
                                                                          ),
                                                                    ),
                                                                  ),
                                                                ),
                                                                Container(
                                                                  decoration:
                                                                      BoxDecoration(),
                                                                  child: FutureBuilder<
                                                                      List<
                                                                          ConstantsRow>>(
                                                                    future: ConstantsTable()
                                                                        .querySingleRow(
                                                                      queryFn:
                                                                          (q) =>
                                                                              q,
                                                                    ),
                                                                    builder:
                                                                        (context,
                                                                            snapshot) {
                                                                      // Customize what your widget looks like when it's loading.
                                                                      if (snapshot.hasError) {
                                                                        return const AppErrorView();
                                                                      }
                                                                      if (!snapshot
                                                                          .hasData) {
                                                                        return Center(
                                                                          child:
                                                                              SizedBox(
                                                                            width:
                                                                                10.0,
                                                                            height:
                                                                                10.0,
                                                                            child:
                                                                                CircularProgressIndicator(
                                                                              valueColor: AlwaysStoppedAnimation<Color>(
                                                                                Color(0xFFCD8882),
                                                                              ),
                                                                            ),
                                                                          ),
                                                                        );
                                                                      }
                                                                      List<ConstantsRow>
                                                                          containerConstantsRowList =
                                                                          snapshot
                                                                              .data!;

                                                                      final containerConstantsRow = containerConstantsRowList
                                                                              .isNotEmpty
                                                                          ? containerConstantsRowList
                                                                              .first
                                                                          : null;

                                                                      return Container(
                                                                        width: MediaQuery.sizeOf(context).width *
                                                                            1.0,
                                                                        height:
                                                                            280.0,
                                                                        decoration:
                                                                            BoxDecoration(
                                                                          color:
                                                                              FlutterFlowTheme.of(context).primaryBackground,
                                                                        ),
                                                                        child: FutureBuilder<
                                                                            List<ProductsWithDetailsRow>>(
                                                                          future:
                                                                              AppQueryCache.instance.getOrFetch(
                                                                            'products_active_created',
                                                                            () => ProductsWithDetailsTable().queryRows(
                                                                              queryFn: (q) => q
                                                                                  .eqOrNull(
                                                                                    'status',
                                                                                    ProductStatus.active.name,
                                                                                  )
                                                                                  .order('created_at'),
                                                                            ),
                                                                            ttl: const Duration(minutes: 2),
                                                                          ),
                                                                          builder:
                                                                              (context, snapshot) {
                                                                            // Customize what your widget looks like when it's loading.
                                                                            if (snapshot.hasError) {
                                                                              return const AppErrorView();
                                                                            }
                                                                            if (snapshot.hasError) {
                                                                              return const AppErrorView();
                                                                            }
                                                                            if (!snapshot.hasData) {
                                                                              return Center(
                                                                                child: SizedBox(
                                                                                  width: 10.0,
                                                                                  height: 10.0,
                                                                                  child: CircularProgressIndicator(
                                                                                    valueColor: AlwaysStoppedAnimation<Color>(
                                                                                      Color(0xFFCD8882),
                                                                                    ),
                                                                                  ),
                                                                                ),
                                                                              );
                                                                            }
                                                                            List<ProductsWithDetailsRow>
                                                                                listViewFavoritesProductsWithDetailsRowList =
                                                                                snapshot.data!;

                                                                            return ListView.separated(
                                                                              padding: EdgeInsets.zero,
                                                                              scrollDirection: Axis.horizontal,
                                                                              itemCount: listViewFavoritesProductsWithDetailsRowList.length,
                                                                              separatorBuilder: (_, __) => SizedBox(width: 10.0),
                                                                              itemBuilder: (context, listViewFavoritesIndex) {
                                                                                final listViewFavoritesProductsWithDetailsRow = listViewFavoritesProductsWithDetailsRowList[listViewFavoritesIndex];
                                                                                return ProductComponentWidget(
                                                                                  key: Key('Keybnp_${listViewFavoritesIndex}_of_${listViewFavoritesProductsWithDetailsRowList.length}'),
                                                                                  currencyRate: currencyRateCurrencyRatesRow!.rate,
                                                                                  productRow: listViewFavoritesProductsWithDetailsRow,
                                                                                  cartItemsRows: cartItemsCartItemsDetailsRowList,
                                                                                  addToCart: () async {
                                                                                    if (loggedIn) {
                                                                                      if (listViewFavoritesProductsWithDetailsRow.countInStock! > 0) {
                                                                                        _model.newItemEmptyFavories = await CartItemsTable().insert({
                                                                                          'name': listViewFavoritesProductsWithDetailsRow.name,
                                                                                          'count': 1,
                                                                                          'user_id': currentUserUid,
                                                                                          'weight': listViewFavoritesProductsWithDetailsRow.weight,
                                                                                          'product_id': listViewFavoritesProductsWithDetailsRow.id,
                                                                                          'color': '${listViewFavoritesProductsWithDetailsRow.subcategoryName} ${listViewFavoritesProductsWithDetailsRow.color}',
                                                                                          'cover': listViewFavoritesProductsWithDetailsRow.photo,
                                                                                          'price_full': listViewFavoritesProductsWithDetailsRow.priceBel,
                                                                                        });
                                                                                        if (valueOrDefault(currentUserDocument?.countryIso, '') == 'RU') {
                                                                                          await CartItemsTable().update(
                                                                                            data: {
                                                                                              'price_cur': functions.getRoublePrice(listViewFavoritesProductsWithDetailsRow.discountPrice!, containerConstantsRow?.bynRubRate).toDouble(),
                                                                                              'sum_position_cur': functions.getRoublePrice(listViewFavoritesProductsWithDetailsRow.discountPrice!, containerConstantsRow?.bynRubRate).toDouble(),
                                                                                              'currency_code': 'RUB',
                                                                                              'price_full_cur': functions.getRoublePrice(listViewFavoritesProductsWithDetailsRow.priceBel!, containerConstantsRow?.bynRubRate).toDouble(),
                                                                                              'sum_pos_full_cur': functions.getRoublePrice(listViewFavoritesProductsWithDetailsRow.priceBel!, containerConstantsRow?.bynRubRate).toDouble(),
                                                                                            },
                                                                                            matchingRows: (rows) => rows.eqOrNull(
                                                                                              'id',
                                                                                              _model.newItemEmptyFavories?.id,
                                                                                            ),
                                                                                          );
                                                                                        }
                                                                                        safeSetState(() => _model.requestCompleter2 = null);
                                                                                        await _model.waitForRequestCompleted2();
                                                                                        safeSetState(() => _model.requestCompleter1 = null);
                                                                                        await _model.waitForRequestCompleted1();
                                                                                        await Future.delayed(
                                                                                          Duration(
                                                                                            milliseconds: 200,
                                                                                          ),
                                                                                        );
                                                                                        _model.cartItemsCountEmptyFavorites = await UsersWithOrdersTable().queryRows(
                                                                                          queryFn: (q) => q.eqOrNull(
                                                                                            'firebase_uid',
                                                                                            currentUserUid,
                                                                                          ),
                                                                                        );
                                                                                        FFAppState().addToCartItems(listViewFavoritesProductsWithDetailsRow.id!);
                                                                                        FFAppState().cartItemsCount = (_model.cartItemsCountEmptyFavorites?.firstOrNull?.cartItems ?? 0);
                                                                                        safeSetState(() {});
                                                                                        await showModalBottomSheet(
                                                                                          isScrollControlled: true,
                                                                                          backgroundColor: Colors.transparent,
                                                                                          barrierColor: Color(0x80FCFBFB),
                                                                                          enableDrag: false,
                                                                                          context: context,
                                                                                          builder: (context) {
                                                                                            return WebViewAware(
                                                                                              child: GestureDetector(
                                                                                                onTap: () {
                                                                                                  FocusScope.of(context).unfocus();
                                                                                                  FocusManager.instance.primaryFocus?.unfocus();
                                                                                                },
                                                                                                child: Padding(
                                                                                                  padding: MediaQuery.viewInsetsOf(context),
                                                                                                  child: SucProductInCartWidget(
                                                                                                    cartItem: _model.newItemEmptyFavories!,
                                                                                                  ),
                                                                                                ),
                                                                                              ),
                                                                                            );
                                                                                          },
                                                                                        ).then((value) => safeSetState(() {}));
                                                                                      }
                                                                                    } else {
                                                                                      _model.newItemGuestEmptyFavorites = await CartItemsTable().insert({
                                                                                        'name': listViewFavoritesProductsWithDetailsRow.name,
                                                                                        'count': 1,
                                                                                        'user_id': FFAppState().guestUid,
                                                                                        'weight': listViewFavoritesProductsWithDetailsRow.weight,
                                                                                        'product_id': listViewFavoritesProductsWithDetailsRow.id,
                                                                                        'color': '${listViewFavoritesProductsWithDetailsRow.subcategoryName} ${listViewFavoritesProductsWithDetailsRow.color}',
                                                                                        'cover': listViewFavoritesProductsWithDetailsRow.photo,
                                                                                        'price_full': listViewFavoritesProductsWithDetailsRow.priceBel,
                                                                                      });
                                                                                      if (FFAppState().selectedCountry.isoCode == 'RU') {
                                                                                        await CartItemsTable().update(
                                                                                          data: {
                                                                                            'price_cur': functions.getRoublePrice(listViewFavoritesProductsWithDetailsRow.discountPrice!, containerConstantsRow?.bynRubRate).toDouble(),
                                                                                            'sum_position_cur': functions.getRoublePrice(listViewFavoritesProductsWithDetailsRow.discountPrice!, containerConstantsRow?.bynRubRate).toDouble(),
                                                                                            'currency_code': 'RUB',
                                                                                            'price_full_cur': functions.getRoublePrice(listViewFavoritesProductsWithDetailsRow.priceBel!, containerConstantsRow?.bynRubRate).toDouble(),
                                                                                            'sum_pos_full_cur': functions.getRoublePrice(listViewFavoritesProductsWithDetailsRow.priceBel!, containerConstantsRow?.bynRubRate).toDouble(),
                                                                                          },
                                                                                          matchingRows: (rows) => rows.eqOrNull(
                                                                                            'id',
                                                                                            _model.newItemGuestEmptyFavorites?.id,
                                                                                          ),
                                                                                        );
                                                                                      }
                                                                                      safeSetState(() => _model.requestCompleter2 = null);
                                                                                      await _model.waitForRequestCompleted2();
                                                                                      safeSetState(() => _model.requestCompleter1 = null);
                                                                                      await _model.waitForRequestCompleted1();
                                                                                      await Future.delayed(
                                                                                        Duration(
                                                                                          milliseconds: 200,
                                                                                        ),
                                                                                      );
                                                                                      _model.cartItemsCountGuestFavoriteEmpty = await GuestsWithDataTable().queryRows(
                                                                                        queryFn: (q) => q.eqOrNull(
                                                                                          'guest_uid',
                                                                                          FFAppState().guestUid,
                                                                                        ),
                                                                                      );
                                                                                      FFAppState().addToCartItems(listViewFavoritesProductsWithDetailsRow.id!);
                                                                                      FFAppState().cartItemsCount = (_model.cartItemsCountGuestFavoriteEmpty?.firstOrNull?.totalItems ?? 0);
                                                                                      safeSetState(() {});
                                                                                      await showModalBottomSheet(
                                                                                        isScrollControlled: true,
                                                                                        backgroundColor: Colors.transparent,
                                                                                        barrierColor: Color(0x80FCFBFB),
                                                                                        enableDrag: false,
                                                                                        context: context,
                                                                                        builder: (context) {
                                                                                          return WebViewAware(
                                                                                            child: GestureDetector(
                                                                                              onTap: () {
                                                                                                FocusScope.of(context).unfocus();
                                                                                                FocusManager.instance.primaryFocus?.unfocus();
                                                                                              },
                                                                                              child: Padding(
                                                                                                padding: MediaQuery.viewInsetsOf(context),
                                                                                                child: SucProductInCartWidget(
                                                                                                  cartItem: _model.newItemGuestEmptyFavorites!,
                                                                                                ),
                                                                                              ),
                                                                                            ),
                                                                                          );
                                                                                        },
                                                                                      ).then((value) => safeSetState(() {}));
                                                                                    }

                                                                                    safeSetState(() {});
                                                                                  },
                                                                                  removeCart: () async {
                                                                                    safeSetState(() => _model.requestCompleter2 = null);
                                                                                    await _model.waitForRequestCompleted2();
                                                                                    safeSetState(() => _model.requestCompleter1 = null);
                                                                                    await _model.waitForRequestCompleted1();
                                                                                    await CartItemsTable().delete(
                                                                                      matchingRows: (rows) => rows.eqOrNull(
                                                                                        'id',
                                                                                        cartItemsCartItemsDetailsRowList.where((e) => e.productId == listViewFavoritesProductsWithDetailsRow.id).toList().firstOrNull?.id,
                                                                                      ),
                                                                                    );
                                                                                    safeSetState(() => _model.requestCompleter2 = null);
                                                                                    await _model.waitForRequestCompleted2();
                                                                                    await Future.delayed(
                                                                                      Duration(
                                                                                        milliseconds: 200,
                                                                                      ),
                                                                                    );
                                                                                    if (loggedIn) {
                                                                                      _model.cartItemsCountFavoriteEmptyRemove = await UsersWithOrdersTable().queryRows(
                                                                                        queryFn: (q) => q.eqOrNull(
                                                                                          'firebase_uid',
                                                                                          currentUserUid,
                                                                                        ),
                                                                                      );
                                                                                      FFAppState().removeFromCartItems(listViewFavoritesProductsWithDetailsRow.id!);
                                                                                      FFAppState().cartItemsCount = (_model.cartItemsCountFavoriteEmptyRemove?.firstOrNull?.cartItems ?? 0);
                                                                                      safeSetState(() {});
                                                                                    } else {
                                                                                      _model.cartItemsCountFevoriteEmptyRemove = await GuestsWithDataTable().queryRows(
                                                                                        queryFn: (q) => q.eqOrNull(
                                                                                          'guest_uid',
                                                                                          FFAppState().guestUid,
                                                                                        ),
                                                                                      );
                                                                                      FFAppState().removeFromCartItems(listViewFavoritesProductsWithDetailsRow.id!);
                                                                                      FFAppState().cartItemsCount = (_model.cartItemsCountFevoriteEmptyRemove?.firstOrNull?.totalItems ?? 0);
                                                                                      safeSetState(() {});
                                                                                    }

                                                                                    safeSetState(() {});
                                                                                  },
                                                                                  favorite: () async {
                                                                                    FFAppState().removeFromFavorites(listViewFavoritesProductsWithDetailsRow.id!);
                                                                                    safeSetState(() {});
                                                                                  },
                                                                                  unfavorite: () async {
                                                                                    FFAppState().addToFavorites(listViewFavoritesProductsWithDetailsRow.id!);
                                                                                    safeSetState(() {});
                                                                                  },
                                                                                  removeWaitlist: () async {
                                                                                    if (loggedIn) {
                                                                                      await showModalBottomSheet(
                                                                                        isScrollControlled: true,
                                                                                        backgroundColor: Colors.transparent,
                                                                                        enableDrag: false,
                                                                                        context: context,
                                                                                        builder: (context) {
                                                                                          return WebViewAware(
                                                                                            child: GestureDetector(
                                                                                              onTap: () {
                                                                                                FocusScope.of(context).unfocus();
                                                                                                FocusManager.instance.primaryFocus?.unfocus();
                                                                                              },
                                                                                              child: Padding(
                                                                                                padding: MediaQuery.viewInsetsOf(context),
                                                                                                child: WarnElementButtonWidget(
                                                                                                  text: 'Вы отслеживаете данный товар',
                                                                                                  buttonTxt: 'Не отслеживать',
                                                                                                  action: () async {
                                                                                                    FFAppState().removeFromWaitlist(listViewFavoritesProductsWithDetailsRow.id!);
                                                                                                    _model.waitItemEmptyFavorites = await WaitlistTable().queryRows(
                                                                                                      queryFn: (q) => q
                                                                                                          .eqOrNull(
                                                                                                            'user_id',
                                                                                                            currentUserUid,
                                                                                                          )
                                                                                                          .eqOrNull(
                                                                                                            'product_id',
                                                                                                            listViewFavoritesProductsWithDetailsRow.id,
                                                                                                          ),
                                                                                                    );
                                                                                                    await WaitlistTable().delete(
                                                                                                      matchingRows: (rows) => rows.eqOrNull(
                                                                                                        'id',
                                                                                                        _model.waitItemEmptyFavorites?.firstOrNull?.id,
                                                                                                      ),
                                                                                                    );
                                                                                                    await showModalBottomSheet(
                                                                                                      isScrollControlled: true,
                                                                                                      backgroundColor: Colors.transparent,
                                                                                                      enableDrag: false,
                                                                                                      context: context,
                                                                                                      builder: (context) {
                                                                                                        return WebViewAware(
                                                                                                          child: GestureDetector(
                                                                                                            onTap: () {
                                                                                                              FocusScope.of(context).unfocus();
                                                                                                              FocusManager.instance.primaryFocus?.unfocus();
                                                                                                            },
                                                                                                            child: Padding(
                                                                                                              padding: MediaQuery.viewInsetsOf(context),
                                                                                                              child: SucElementWidget(
                                                                                                                text: 'Вы больше не отслеживаете товар.',
                                                                                                              ),
                                                                                                            ),
                                                                                                          ),
                                                                                                        );
                                                                                                      },
                                                                                                    ).then((value) => safeSetState(() {}));

                                                                                                    Navigator.pop(context);
                                                                                                  },
                                                                                                ),
                                                                                              ),
                                                                                            ),
                                                                                          );
                                                                                        },
                                                                                      ).then((value) => safeSetState(() {}));
                                                                                    } else {
                                                                                      await showModalBottomSheet(
                                                                                        isScrollControlled: true,
                                                                                        backgroundColor: Colors.transparent,
                                                                                        enableDrag: false,
                                                                                        context: context,
                                                                                        builder: (context) {
                                                                                          return WebViewAware(
                                                                                            child: GestureDetector(
                                                                                              onTap: () {
                                                                                                FocusScope.of(context).unfocus();
                                                                                                FocusManager.instance.primaryFocus?.unfocus();
                                                                                              },
                                                                                              child: Padding(
                                                                                                padding: MediaQuery.viewInsetsOf(context),
                                                                                                child: WarnElementButtonWidget(
                                                                                                  text: 'Войдите, чтобы отслеживать товар.',
                                                                                                  buttonTxt: 'Войти',
                                                                                                  action: () async {
                                                                                                    context.pushNamed(LoginWidget.routeName);
                                                                                                  },
                                                                                                ),
                                                                                              ),
                                                                                            ),
                                                                                          );
                                                                                        },
                                                                                      ).then((value) => safeSetState(() {}));
                                                                                    }

                                                                                    safeSetState(() {});
                                                                                  },
                                                                                  addWaitlist: () async {
                                                                                    if (loggedIn) {
                                                                                      await showModalBottomSheet(
                                                                                        isScrollControlled: true,
                                                                                        backgroundColor: Colors.transparent,
                                                                                        enableDrag: false,
                                                                                        context: context,
                                                                                        builder: (context) {
                                                                                          return WebViewAware(
                                                                                            child: GestureDetector(
                                                                                              onTap: () {
                                                                                                FocusScope.of(context).unfocus();
                                                                                                FocusManager.instance.primaryFocus?.unfocus();
                                                                                              },
                                                                                              child: Padding(
                                                                                                padding: MediaQuery.viewInsetsOf(context),
                                                                                                child: WarnElementButtonWidget(
                                                                                                  text: 'Товар не в наличии. Следить за поступлением?',
                                                                                                  buttonTxt: 'Следить',
                                                                                                  action: () async {
                                                                                                    FFAppState().addToWaitlist(listViewFavoritesProductsWithDetailsRow.id!);
                                                                                                    safeSetState(() {});
                                                                                                    await WaitlistTable().insert({
                                                                                                      'product_id': listViewFavoritesProductsWithDetailsRow.id,
                                                                                                      'user_id': currentUserUid,
                                                                                                    });
                                                                                                    await showModalBottomSheet(
                                                                                                      isScrollControlled: true,
                                                                                                      backgroundColor: Colors.transparent,
                                                                                                      enableDrag: false,
                                                                                                      context: context,
                                                                                                      builder: (context) {
                                                                                                        return WebViewAware(
                                                                                                          child: GestureDetector(
                                                                                                            onTap: () {
                                                                                                              FocusScope.of(context).unfocus();
                                                                                                              FocusManager.instance.primaryFocus?.unfocus();
                                                                                                            },
                                                                                                            child: Padding(
                                                                                                              padding: MediaQuery.viewInsetsOf(context),
                                                                                                              child: SucElementWidget(
                                                                                                                text: 'Вы получите уведомление о поступлении товара.',
                                                                                                              ),
                                                                                                            ),
                                                                                                          ),
                                                                                                        );
                                                                                                      },
                                                                                                    ).then((value) => safeSetState(() {}));

                                                                                                    Navigator.pop(context);
                                                                                                  },
                                                                                                ),
                                                                                              ),
                                                                                            ),
                                                                                          );
                                                                                        },
                                                                                      ).then((value) => safeSetState(() {}));
                                                                                    } else {
                                                                                      await showModalBottomSheet(
                                                                                        isScrollControlled: true,
                                                                                        backgroundColor: Colors.transparent,
                                                                                        enableDrag: false,
                                                                                        context: context,
                                                                                        builder: (context) {
                                                                                          return WebViewAware(
                                                                                            child: GestureDetector(
                                                                                              onTap: () {
                                                                                                FocusScope.of(context).unfocus();
                                                                                                FocusManager.instance.primaryFocus?.unfocus();
                                                                                              },
                                                                                              child: Padding(
                                                                                                padding: MediaQuery.viewInsetsOf(context),
                                                                                                child: WarnElementButtonWidget(
                                                                                                  text: 'Войдите, чтобы отслеживать товар.',
                                                                                                  buttonTxt: 'Войти',
                                                                                                  action: () async {
                                                                                                    context.pushNamed(LoginWidget.routeName);
                                                                                                  },
                                                                                                ),
                                                                                              ),
                                                                                            ),
                                                                                          );
                                                                                        },
                                                                                      ).then((value) => safeSetState(() {}));
                                                                                    }
                                                                                  },
                                                                                );
                                                                              },
                                                                            );
                                                                          },
                                                                        ),
                                                                      );
                                                                    },
                                                                  ),
                                                                ),
                                                              ],
                                                            );
                                                          }
                                                        },
                                                      ),
                                                    );
                                                  } else {
                                                    return Container(
                                                      width: MediaQuery.sizeOf(
                                                                  context)
                                                              .width *
                                                          1.0,
                                                      decoration: BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(16.0),
                                                        border: Border.all(
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .primaryBackground,
                                                          width: 1.0,
                                                        ),
                                                      ),
                                                      child: Builder(
                                                        builder: (context) {
                                                          if (cartItemsCartItemsDetailsRowList
                                                                  .length >
                                                              0) {
                                                            return SingleChildScrollView(
                                                              child: Column(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                children: [
                                                                  Padding(
                                                                    padding: EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            0.0,
                                                                            0.0,
                                                                            0.0,
                                                                            12.0),
                                                                    child:
                                                                        Builder(
                                                                      builder:
                                                                          (context) {
                                                                        final cartItems =
                                                                            cartItemsCartItemsDetailsRowList.toList();

                                                                        return Column(
                                                                          mainAxisSize:
                                                                              MainAxisSize.max,
                                                                          children: List.generate(
                                                                              cartItems.length,
                                                                              (cartItemsIndex) {
                                                                            final cartItemsItem =
                                                                                cartItems[cartItemsIndex];
                                                                            return CartItemWidget(
                                                                              key: Key('Key3z9_${cartItemsIndex}_of_${cartItems.length}'),
                                                                              cartItem: cartItemsItem,
                                                                              currencyRating: currencyRateCurrencyRatesRow!.rate,
                                                                              minus: () async {
                                                                                if (cartItemsItem.count! > 1) {
                                                                                  await CartItemsTable().update(
                                                                                    data: {
                                                                                      'count': (cartItemsItem.count!) - 1,
                                                                                    },
                                                                                    matchingRows: (rows) => rows.eqOrNull(
                                                                                      'id',
                                                                                      cartItemsItem.id,
                                                                                    ),
                                                                                  );
                                                                                  safeSetState(() => _model.requestCompleter2 = null);
                                                                                  await _model.waitForRequestCompleted2();
                                                                                  safeSetState(() => _model.requestCompleter1 = null);
                                                                                  await _model.waitForRequestCompleted1();
                                                                                  await Future.delayed(
                                                                                    Duration(
                                                                                      milliseconds: 200,
                                                                                    ),
                                                                                  );
                                                                                  if (loggedIn) {
                                                                                    _model.cartItemsCount9 = await UsersWithOrdersTable().queryRows(
                                                                                      queryFn: (q) => q.eqOrNull(
                                                                                        'firebase_uid',
                                                                                        currentUserUid,
                                                                                      ),
                                                                                    );
                                                                                    FFAppState().cartItemsCount = (_model.cartItemsCount9?.firstOrNull?.cartItems ?? 0);
                                                                                    safeSetState(() {});
                                                                                    if (FFAppState().giftCartItems.length > 0) {
                                                                                      FFAppState().giftCartItems = [];
                                                                                      safeSetState(() {});
                                                                                    }
                                                                                    if (cartItemsItem.isGift!) {
                                                                                      FFAppState().removeFromGiftCartItems(cartItemsItem.productId!);
                                                                                      safeSetState(() {});
                                                                                    }
                                                                                  } else {
                                                                                    _model.cartItemsCountGuestCartMinus = await GuestsWithDataTable().queryRows(
                                                                                      queryFn: (q) => q.eqOrNull(
                                                                                        'guest_uid',
                                                                                        FFAppState().guestUid,
                                                                                      ),
                                                                                    );
                                                                                    FFAppState().cartItemsCount = (_model.cartItemsCountGuestCartMinus?.firstOrNull?.totalItems ?? 0);
                                                                                    safeSetState(() {});
                                                                                    if (FFAppState().giftCartItems.length > 0) {
                                                                                      FFAppState().giftCartItems = [];
                                                                                      safeSetState(() {});
                                                                                    }
                                                                                    if (cartItemsItem.isGift!) {
                                                                                      FFAppState().removeFromGiftCartItems(cartItemsItem.productId!);
                                                                                      safeSetState(() {});
                                                                                    }
                                                                                  }
                                                                                }

                                                                                safeSetState(() {});
                                                                              },
                                                                              plus: () async {
                                                                                var _shouldSetState = false;
                                                                                if (cartItemsItem.countInStock! > cartItemsItem.count!) {
                                                                                  if (cartItemsItem.addedAsGift!) {
                                                                                    if (cartSummaryGlobalCartSummaryRow!.availableGiftsCount! > 0.0) {
                                                                                      await CartItemsTable().update(
                                                                                        data: {
                                                                                          'count': (cartItemsItem.count!) + 1,
                                                                                        },
                                                                                        matchingRows: (rows) => rows.eqOrNull(
                                                                                          'id',
                                                                                          cartItemsItem.id,
                                                                                        ),
                                                                                      );
                                                                                    } else {
                                                                                      return;
                                                                                    }
                                                                                  } else {
                                                                                    await CartItemsTable().update(
                                                                                      data: {
                                                                                        'count': (cartItemsItem.count!) + 1,
                                                                                      },
                                                                                      matchingRows: (rows) => rows.eqOrNull(
                                                                                        'id',
                                                                                        cartItemsItem.id,
                                                                                      ),
                                                                                    );
                                                                                  }

                                                                                  safeSetState(() => _model.requestCompleter2 = null);
                                                                                  await _model.waitForRequestCompleted2();
                                                                                  safeSetState(() => _model.requestCompleter1 = null);
                                                                                  await _model.waitForRequestCompleted1();
                                                                                  await Future.delayed(
                                                                                    Duration(
                                                                                      milliseconds: 200,
                                                                                    ),
                                                                                  );
                                                                                  if (loggedIn) {
                                                                                    _model.cartItemsCount10 = await UsersWithOrdersTable().queryRows(
                                                                                      queryFn: (q) => q.eqOrNull(
                                                                                        'firebase_uid',
                                                                                        currentUserUid,
                                                                                      ),
                                                                                    );
                                                                                    _shouldSetState = true;
                                                                                    FFAppState().cartItemsCount = (_model.cartItemsCount10?.firstOrNull?.cartItems ?? 0);
                                                                                    safeSetState(() {});
                                                                                  } else {
                                                                                    _model.cartItemsCountGuestCartPlus = await GuestsWithDataTable().queryRows(
                                                                                      queryFn: (q) => q.eqOrNull(
                                                                                        'guest_uid',
                                                                                        FFAppState().guestUid,
                                                                                      ),
                                                                                    );
                                                                                    _shouldSetState = true;
                                                                                    FFAppState().cartItemsCount = (_model.cartItemsCountGuestCartPlus?.firstOrNull?.totalItems ?? 0);
                                                                                    safeSetState(() {});
                                                                                  }
                                                                                } else {
                                                                                  await showModalBottomSheet(
                                                                                    isScrollControlled: true,
                                                                                    backgroundColor: Colors.transparent,
                                                                                    enableDrag: false,
                                                                                    context: context,
                                                                                    builder: (context) {
                                                                                      return WebViewAware(
                                                                                        child: GestureDetector(
                                                                                          onTap: () {
                                                                                            FocusScope.of(context).unfocus();
                                                                                            FocusManager.instance.primaryFocus?.unfocus();
                                                                                          },
                                                                                          child: Padding(
                                                                                            padding: MediaQuery.viewInsetsOf(context),
                                                                                            child: SucElementWidget(
                                                                                              text: 'Количество товара ограничено. Оформите заказ, пока товар не купил кто-то другой!',
                                                                                            ),
                                                                                          ),
                                                                                        ),
                                                                                      );
                                                                                    },
                                                                                  ).then((value) => safeSetState(() {}));
                                                                                }

                                                                                if (_shouldSetState) safeSetState(() {});
                                                                              },
                                                                              delete: () async {
                                                                                await showModalBottomSheet(
                                                                                  isScrollControlled: true,
                                                                                  backgroundColor: Colors.transparent,
                                                                                  enableDrag: false,
                                                                                  context: context,
                                                                                  builder: (context) {
                                                                                    return WebViewAware(
                                                                                      child: GestureDetector(
                                                                                        onTap: () {
                                                                                          FocusScope.of(context).unfocus();
                                                                                          FocusManager.instance.primaryFocus?.unfocus();
                                                                                        },
                                                                                        child: Padding(
                                                                                          padding: MediaQuery.viewInsetsOf(context),
                                                                                          child: WarnDeleteProductInCartWidget(
                                                                                            itemId: cartItemsItem.id!,
                                                                                          ),
                                                                                        ),
                                                                                      ),
                                                                                    );
                                                                                  },
                                                                                ).then((value) => safeSetState(() {}));

                                                                                safeSetState(() => _model.requestCompleter2 = null);
                                                                                await _model.waitForRequestCompleted2();
                                                                                safeSetState(() => _model.requestCompleter1 = null);
                                                                                await _model.waitForRequestCompleted1();
                                                                                await Future.delayed(
                                                                                  Duration(
                                                                                    milliseconds: 200,
                                                                                  ),
                                                                                );
                                                                                if (loggedIn) {
                                                                                  _model.cartItemsCount11 = await UsersWithOrdersTable().queryRows(
                                                                                    queryFn: (q) => q.eqOrNull(
                                                                                      'firebase_uid',
                                                                                      currentUserUid,
                                                                                    ),
                                                                                  );
                                                                                  FFAppState().cartItemsCount = (_model.cartItemsCount11?.firstOrNull?.cartItems ?? 0);
                                                                                  FFAppState().removeFromCartItems(cartItemsItem.productId!);
                                                                                  safeSetState(() {});
                                                                                  if (cartItemsItem.isGift!) {
                                                                                    FFAppState().removeFromGiftCartItems(cartItemsItem.productId!);
                                                                                    safeSetState(() {});
                                                                                  }
                                                                                } else {
                                                                                  _model.cartItemsCountGuestCartRemove = await GuestsWithDataTable().queryRows(
                                                                                    queryFn: (q) => q.eqOrNull(
                                                                                      'guest_uid',
                                                                                      FFAppState().guestUid,
                                                                                    ),
                                                                                  );
                                                                                  FFAppState().removeFromCartItems(cartItemsItem.productId!);
                                                                                  FFAppState().cartItemsCount = (_model.cartItemsCountGuestCartRemove?.firstOrNull?.totalItems ?? 0);
                                                                                  safeSetState(() {});
                                                                                  if (cartItemsItem.isGift!) {
                                                                                    FFAppState().removeFromGiftCartItems(cartItemsItem.productId!);
                                                                                    safeSetState(() {});
                                                                                  }
                                                                                }

                                                                                safeSetState(() {});
                                                                              },
                                                                              favorite: () async {
                                                                                FFAppState().removeFromFavorites(cartItemsItem.productId!);
                                                                                safeSetState(() {});
                                                                              },
                                                                              unfavorite: () async {
                                                                                FFAppState().addToFavorites(cartItemsItem.productId!);
                                                                                safeSetState(() {});
                                                                                await showModalBottomSheet(
                                                                                  isScrollControlled: true,
                                                                                  backgroundColor: Colors.transparent,
                                                                                  enableDrag: false,
                                                                                  context: context,
                                                                                  builder: (context) {
                                                                                    return WebViewAware(
                                                                                      child: GestureDetector(
                                                                                        onTap: () {
                                                                                          FocusScope.of(context).unfocus();
                                                                                          FocusManager.instance.primaryFocus?.unfocus();
                                                                                        },
                                                                                        child: Padding(
                                                                                          padding: MediaQuery.viewInsetsOf(context),
                                                                                          child: SucProductInFavoriteWidget(
                                                                                            productID: cartItemsItem.productId!,
                                                                                          ),
                                                                                        ),
                                                                                      ),
                                                                                    );
                                                                                  },
                                                                                ).then((value) => safeSetState(() {}));
                                                                              },
                                                                            );
                                                                          }).divide(
                                                                              SizedBox(height: 12.0)),
                                                                        );
                                                                      },
                                                                    ),
                                                                  ),
                                                                  if ((valueOrDefault<bool>(
                                                                              currentUserDocument?.pro,
                                                                              false) ==
                                                                          false) &&
                                                                      loggedIn)
                                                                    Padding(
                                                                      padding: EdgeInsetsDirectional.fromSTEB(
                                                                          0.0,
                                                                          0.0,
                                                                          0.0,
                                                                          10.0),
                                                                      child:
                                                                          AuthUserStreamWidget(
                                                                        builder:
                                                                            (context) =>
                                                                                Container(
                                                                          height:
                                                                              50.0,
                                                                          decoration:
                                                                              BoxDecoration(),
                                                                          child:
                                                                              Builder(
                                                                            builder:
                                                                                (context) {
                                                                              if (FFAppState().selectedPromocode.name != '') {
                                                                                return InkWell(
                                                                                  splashColor: Colors.transparent,
                                                                                  focusColor: Colors.transparent,
                                                                                  hoverColor: Colors.transparent,
                                                                                  highlightColor: Colors.transparent,
                                                                                  onTap: () async {
                                                                                    context.pushNamed(SelectPromoNewWidget.routeName);
                                                                                  },
                                                                                  child: Container(
                                                                                    decoration: BoxDecoration(
                                                                                      border: Border.all(
                                                                                        color: FlutterFlowTheme.of(context).secondaryOld,
                                                                                      ),
                                                                                    ),
                                                                                    child: Row(
                                                                                      mainAxisSize: MainAxisSize.max,
                                                                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                                      children: [
                                                                                        Row(
                                                                                          mainAxisSize: MainAxisSize.max,
                                                                                          mainAxisAlignment: MainAxisAlignment.start,
                                                                                          children: [
                                                                                            FlutterFlowIconButton(
                                                                                              buttonSize: 40.0,
                                                                                              icon: Icon(
                                                                                                Icons.confirmation_num_outlined,
                                                                                                color: FlutterFlowTheme.of(context).primaryText,
                                                                                                size: 20.0,
                                                                                              ),
                                                                                              onPressed: () {
                                                                                                print('IconButton pressed ...');
                                                                                              },
                                                                                            ),
                                                                                            Text(
                                                                                              'ПРОМОКОД ${FFAppState().selectedPromocode.code}',
                                                                                              style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                    fontFamily: FlutterFlowTheme.of(context).bodyMediumFamily,
                                                                                                    color: FFAppState().deliveryAddress.fullAddress != '' ? FlutterFlowTheme.of(context).primaryText : FlutterFlowTheme.of(context).accent1,
                                                                                                    letterSpacing: 0.0,
                                                                                                    fontWeight: FontWeight.normal,
                                                                                                    useGoogleFonts: !FlutterFlowTheme.of(context).bodyMediumIsCustom,
                                                                                                  ),
                                                                                            ),
                                                                                          ],
                                                                                        ),
                                                                                        FlutterFlowIconButton(
                                                                                          borderRadius: 8.0,
                                                                                          buttonSize: 40.0,
                                                                                          icon: Icon(
                                                                                            Icons.delete_outline,
                                                                                            color: FlutterFlowTheme.of(context).secondary,
                                                                                            size: 20.0,
                                                                                          ),
                                                                                          onPressed: () async {
                                                                                            FFAppState().selectedPromocode = PromocodeStruct();
                                                                                            safeSetState(() {});
                                                                                          },
                                                                                        ),
                                                                                      ],
                                                                                    ),
                                                                                  ),
                                                                                );
                                                                              } else {
                                                                                return InkWell(
                                                                                  splashColor: Colors.transparent,
                                                                                  focusColor: Colors.transparent,
                                                                                  hoverColor: Colors.transparent,
                                                                                  highlightColor: Colors.transparent,
                                                                                  onTap: () async {
                                                                                    context.pushNamed(SelectPromoNewWidget.routeName);
                                                                                  },
                                                                                  child: Container(
                                                                                    decoration: BoxDecoration(
                                                                                      border: Border.all(
                                                                                        color: FlutterFlowTheme.of(context).secondaryOld,
                                                                                      ),
                                                                                    ),
                                                                                    child: Row(
                                                                                      mainAxisSize: MainAxisSize.max,
                                                                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                                      children: [
                                                                                        Row(
                                                                                          mainAxisSize: MainAxisSize.max,
                                                                                          mainAxisAlignment: MainAxisAlignment.start,
                                                                                          children: [
                                                                                            FlutterFlowIconButton(
                                                                                              buttonSize: 40.0,
                                                                                              icon: Icon(
                                                                                                Icons.confirmation_num_outlined,
                                                                                                color: FlutterFlowTheme.of(context).secondaryOld,
                                                                                                size: 20.0,
                                                                                              ),
                                                                                              onPressed: () {
                                                                                                print('IconButton pressed ...');
                                                                                              },
                                                                                            ),
                                                                                            Text(
                                                                                              'Выбрать Промокод',
                                                                                              style: FlutterFlowTheme.of(context).bodySmall.override(
                                                                                                    fontFamily: FlutterFlowTheme.of(context).bodySmallFamily,
                                                                                                    color: FlutterFlowTheme.of(context).secondaryOld,
                                                                                                    letterSpacing: 0.0,
                                                                                                    fontWeight: FontWeight.w600,
                                                                                                    useGoogleFonts: !FlutterFlowTheme.of(context).bodySmallIsCustom,
                                                                                                  ),
                                                                                            ),
                                                                                          ],
                                                                                        ),
                                                                                        FlutterFlowIconButton(
                                                                                          borderRadius: 8.0,
                                                                                          buttonSize: 40.0,
                                                                                          icon: Icon(
                                                                                            Icons.send,
                                                                                            color: FlutterFlowTheme.of(context).secondaryOld,
                                                                                            size: 20.0,
                                                                                          ),
                                                                                          onPressed: () async {
                                                                                            context.pushNamed(SelectPromoWidget.routeName);
                                                                                          },
                                                                                        ),
                                                                                      ],
                                                                                    ),
                                                                                  ),
                                                                                );
                                                                              }
                                                                            },
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  if ((valueOrDefault<bool>(
                                                                              currentUserDocument
                                                                                  ?.pro,
                                                                              false) ==
                                                                          false) &&
                                                                      (loggedIn ==
                                                                          true))
                                                                    Padding(
                                                                      padding: EdgeInsetsDirectional.fromSTEB(
                                                                          0.0,
                                                                          0.0,
                                                                          0.0,
                                                                          10.0),
                                                                      child:
                                                                          AuthUserStreamWidget(
                                                                        builder:
                                                                            (context) =>
                                                                                Container(
                                                                          height:
                                                                              40.0,
                                                                          decoration:
                                                                              BoxDecoration(
                                                                            color:
                                                                                Color(0xFFE5A09F),
                                                                            image:
                                                                                DecorationImage(
                                                                              fit: BoxFit.cover,
                                                                              image: Image.asset(
                                                                                'assets/images/o1rvf__.png',
                                                                              ).image,
                                                                            ),
                                                                          ),
                                                                          child:
                                                                              Padding(
                                                                            padding: EdgeInsetsDirectional.fromSTEB(
                                                                                12.0,
                                                                                0.0,
                                                                                12.0,
                                                                                0.0),
                                                                            child:
                                                                                Row(
                                                                              mainAxisSize: MainAxisSize.max,
                                                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                              children: [
                                                                                Text(
                                                                                  'Списать ${cartSummaryGlobalCartSummaryRow?.maxIskra?.toString()} ISKRA',
                                                                                  style: FlutterFlowTheme.of(context).bodyLarge.override(
                                                                                        fontFamily: FlutterFlowTheme.of(context).bodyLargeFamily,
                                                                                        fontSize: 16.0,
                                                                                        letterSpacing: 0.0,
                                                                                        useGoogleFonts: !FlutterFlowTheme.of(context).bodyLargeIsCustom,
                                                                                      ),
                                                                                ),
                                                                                Switch.adaptive(
                                                                                  value: _model.switchIskraValue!,
                                                                                  onChanged: (cartSummaryGlobalCartSummaryRow?.maxIskra == 0)
                                                                                      ? null
                                                                                      : (newValue) async {
                                                                                          safeSetState(() => _model.switchIskraValue = newValue);
                                                                                          if (newValue) {
                                                                                            FFAppState().useBonuses = true;
                                                                                            safeSetState(() {});
                                                                                          } else {
                                                                                            FFAppState().useBonuses = false;
                                                                                            safeSetState(() {});
                                                                                          }
                                                                                        },
                                                                                  activeColor: FlutterFlowTheme.of(context).primaryBackground,
                                                                                  activeTrackColor: FlutterFlowTheme.of(context).secondary,
                                                                                  inactiveTrackColor: Color(0xFFE5A09F),
                                                                                  inactiveThumbColor: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                ),
                                                                              ],
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  Align(
                                                                    alignment:
                                                                        AlignmentDirectional(
                                                                            0.0,
                                                                            -1.0),
                                                                    child:
                                                                        Padding(
                                                                      padding: EdgeInsetsDirectional.fromSTEB(
                                                                          0.0,
                                                                          0.0,
                                                                          0.0,
                                                                          8.0),
                                                                      child:
                                                                          Row(
                                                                        mainAxisSize:
                                                                            MainAxisSize.max,
                                                                        mainAxisAlignment:
                                                                            MainAxisAlignment.spaceBetween,
                                                                        crossAxisAlignment:
                                                                            CrossAxisAlignment.end,
                                                                        children: [
                                                                          Container(
                                                                            width:
                                                                                MediaQuery.sizeOf(context).width * 0.6,
                                                                            decoration:
                                                                                BoxDecoration(),
                                                                            child:
                                                                                AuthUserStreamWidget(
                                                                              builder: (context) => Text(
                                                                                valueOrDefault<String>(
                                                                                  valueOrDefault<bool>(currentUserDocument?.pro, false) == true ? 'Стоимость продуктов без PRO подписки' : 'Стоимость продуктов без скидки',
                                                                                  'Стоимость продуктов  без скидки',
                                                                                ),
                                                                                style: FlutterFlowTheme.of(context).bodyLarge.override(
                                                                                      fontFamily: FlutterFlowTheme.of(context).bodyLargeFamily,
                                                                                      color: FlutterFlowTheme.of(context).secondary,
                                                                                      letterSpacing: 0.0,
                                                                                      useGoogleFonts: !FlutterFlowTheme.of(context).bodyLargeIsCustom,
                                                                                    ),
                                                                              ),
                                                                            ),
                                                                          ),
                                                                          Builder(
                                                                            builder:
                                                                                (context) {
                                                                              if (loggedIn) {
                                                                                return Builder(
                                                                                  builder: (context) {
                                                                                    if (valueOrDefault<bool>(currentUserDocument?.pro, false)) {
                                                                                      return Text(
                                                                                        valueOrDefault<String>(
                                                                                          valueOrDefault(currentUserDocument?.countryIso, '') == 'RU' ? '${functions.getRoublePrice(cartSummaryGlobalCartSummaryRow!.totalSumRub!, 1.0).toString()} ₽' : '${functions.formatDelivery(cartSummaryGlobalCartSummaryRow?.totalSumByn)} BYN',
                                                                                          '0',
                                                                                        ),
                                                                                        style: FlutterFlowTheme.of(context).bodyLarge.override(
                                                                                              font: GoogleFonts.manrope(
                                                                                                fontWeight: FontWeight.w500,
                                                                                                fontStyle: FlutterFlowTheme.of(context).bodyLarge.fontStyle,
                                                                                              ),
                                                                                              color: FlutterFlowTheme.of(context).primaryText,
                                                                                              letterSpacing: 0.0,
                                                                                              fontWeight: FontWeight.w500,
                                                                                              fontStyle: FlutterFlowTheme.of(context).bodyLarge.fontStyle,
                                                                                            ),
                                                                                      );
                                                                                    } else {
                                                                                      return AuthUserStreamWidget(
                                                                                        builder: (context) => Text(
                                                                                          valueOrDefault(currentUserDocument?.countryIso, '') == 'RU' ? '${functions.priceToInt(cartSummaryGlobalCartSummaryRow!.totalFullRub!).toString()} ₽' : '${functions.formatDelivery(cartSummaryGlobalCartSummaryRow?.totalFullByn)} BYN',
                                                                                          style: FlutterFlowTheme.of(context).bodyLarge.override(
                                                                                                font: GoogleFonts.manrope(
                                                                                                  fontWeight: FontWeight.w500,
                                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyLarge.fontStyle,
                                                                                                ),
                                                                                                color: FlutterFlowTheme.of(context).primaryText,
                                                                                                letterSpacing: 0.0,
                                                                                                fontWeight: FontWeight.w500,
                                                                                                fontStyle: FlutterFlowTheme.of(context).bodyLarge.fontStyle,
                                                                                              ),
                                                                                        ),
                                                                                      );
                                                                                    }
                                                                                  },
                                                                                );
                                                                              } else {
                                                                                return Text(
                                                                                  FFAppState().selectedCountry.isoCode == 'RU' ? '${functions.priceToInt(cartSummaryGlobalCartSummaryRow!.totalFullRub!).toString()} ₽' : '${functions.formatDelivery(cartSummaryGlobalCartSummaryRow?.totalSumByn)} BYN',
                                                                                  style: FlutterFlowTheme.of(context).bodyLarge.override(
                                                                                        font: GoogleFonts.manrope(
                                                                                          fontWeight: FontWeight.w500,
                                                                                          fontStyle: FlutterFlowTheme.of(context).bodyLarge.fontStyle,
                                                                                        ),
                                                                                        color: FlutterFlowTheme.of(context).primaryText,
                                                                                        letterSpacing: 0.0,
                                                                                        fontWeight: FontWeight.w500,
                                                                                        fontStyle: FlutterFlowTheme.of(context).bodyLarge.fontStyle,
                                                                                      ),
                                                                                );
                                                                              }
                                                                            },
                                                                          ),
                                                                        ],
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  if (loggedIn &&
                                                                      (valueOrDefault<bool>(
                                                                              currentUserDocument?.pro,
                                                                              false) ==
                                                                          false))
                                                                    Align(
                                                                      alignment:
                                                                          AlignmentDirectional(
                                                                              0.0,
                                                                              -1.0),
                                                                      child:
                                                                          Padding(
                                                                        padding: EdgeInsetsDirectional.fromSTEB(
                                                                            0.0,
                                                                            0.0,
                                                                            0.0,
                                                                            8.0),
                                                                        child:
                                                                            AuthUserStreamWidget(
                                                                          builder: (context) =>
                                                                              Row(
                                                                            mainAxisSize:
                                                                                MainAxisSize.max,
                                                                            mainAxisAlignment:
                                                                                MainAxisAlignment.spaceBetween,
                                                                            children: [
                                                                              Text(
                                                                                'Скидка по акциям',
                                                                                style: FlutterFlowTheme.of(context).bodyLarge.override(
                                                                                      fontFamily: FlutterFlowTheme.of(context).bodyLargeFamily,
                                                                                      color: FlutterFlowTheme.of(context).secondary,
                                                                                      letterSpacing: 0.0,
                                                                                      useGoogleFonts: !FlutterFlowTheme.of(context).bodyLargeIsCustom,
                                                                                    ),
                                                                              ),
                                                                              Text(
                                                                                valueOrDefault(currentUserDocument?.countryIso, '') == 'RU' ? '${cartSummaryGlobalCartSummaryRow?.discountRub?.toString()} ₽' : '${functions.formatDelivery(cartSummaryGlobalCartSummaryRow?.discountByn)} BYN',
                                                                                style: FlutterFlowTheme.of(context).bodyLarge.override(
                                                                                      font: GoogleFonts.manrope(
                                                                                        fontWeight: FontWeight.w500,
                                                                                        fontStyle: FlutterFlowTheme.of(context).bodyLarge.fontStyle,
                                                                                      ),
                                                                                      color: FlutterFlowTheme.of(context).secondary,
                                                                                      letterSpacing: 0.0,
                                                                                      fontWeight: FontWeight.w500,
                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyLarge.fontStyle,
                                                                                    ),
                                                                              ),
                                                                            ],
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  if ((valueOrDefault<bool>(
                                                                              currentUserDocument
                                                                                  ?.pro,
                                                                              false) ==
                                                                          false) &&
                                                                      (FFAppState()
                                                                              .useBonuses ==
                                                                          true))
                                                                    Align(
                                                                      alignment:
                                                                          AlignmentDirectional(
                                                                              0.0,
                                                                              -1.0),
                                                                      child:
                                                                          Padding(
                                                                        padding: EdgeInsetsDirectional.fromSTEB(
                                                                            0.0,
                                                                            0.0,
                                                                            0.0,
                                                                            8.0),
                                                                        child:
                                                                            AuthUserStreamWidget(
                                                                          builder: (context) =>
                                                                              Row(
                                                                            mainAxisSize:
                                                                                MainAxisSize.max,
                                                                            mainAxisAlignment:
                                                                                MainAxisAlignment.spaceBetween,
                                                                            children: [
                                                                              Text(
                                                                                'Скидка по ISKRA',
                                                                                style: FlutterFlowTheme.of(context).bodyLarge.override(
                                                                                      fontFamily: FlutterFlowTheme.of(context).bodyLargeFamily,
                                                                                      color: FlutterFlowTheme.of(context).secondary,
                                                                                      letterSpacing: 0.0,
                                                                                      useGoogleFonts: !FlutterFlowTheme.of(context).bodyLargeIsCustom,
                                                                                    ),
                                                                              ),
                                                                              Text(
                                                                                valueOrDefault(currentUserDocument?.countryIso, '') == 'RU' ? '${cartSummaryGlobalCartSummaryRow?.maxIskraRub?.toString()} ₽' : '${functions.formatDelivery(cartSummaryGlobalCartSummaryRow?.maxIskraByn)} BYN',
                                                                                style: FlutterFlowTheme.of(context).bodyLarge.override(
                                                                                      font: GoogleFonts.manrope(
                                                                                        fontWeight: FontWeight.w500,
                                                                                        fontStyle: FlutterFlowTheme.of(context).bodyLarge.fontStyle,
                                                                                      ),
                                                                                      color: FlutterFlowTheme.of(context).secondary,
                                                                                      letterSpacing: 0.0,
                                                                                      fontWeight: FontWeight.w500,
                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyLarge.fontStyle,
                                                                                    ),
                                                                              ),
                                                                            ],
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  if ((FFAppState().selectedPromocode.name !=
                                                                              '') &&
                                                                      (valueOrDefault<bool>(
                                                                              currentUserDocument?.pro,
                                                                              false) ==
                                                                          false) &&
                                                                      loggedIn)
                                                                    Align(
                                                                      alignment:
                                                                          AlignmentDirectional(
                                                                              0.0,
                                                                              -1.0),
                                                                      child:
                                                                          Padding(
                                                                        padding: EdgeInsetsDirectional.fromSTEB(
                                                                            0.0,
                                                                            0.0,
                                                                            0.0,
                                                                            8.0),
                                                                        child:
                                                                            AuthUserStreamWidget(
                                                                          builder: (context) =>
                                                                              Row(
                                                                            mainAxisSize:
                                                                                MainAxisSize.max,
                                                                            mainAxisAlignment:
                                                                                MainAxisAlignment.spaceBetween,
                                                                            children: [
                                                                              Text(
                                                                                'Скидка по промокоду',
                                                                                style: FlutterFlowTheme.of(context).bodyLarge.override(
                                                                                      fontFamily: FlutterFlowTheme.of(context).bodyLargeFamily,
                                                                                      color: FlutterFlowTheme.of(context).secondary,
                                                                                      letterSpacing: 0.0,
                                                                                      useGoogleFonts: !FlutterFlowTheme.of(context).bodyLargeIsCustom,
                                                                                    ),
                                                                              ),
                                                                              Text(
                                                                                valueOrDefault(currentUserDocument?.countryIso, '') == 'RU' ? '${functions.getPromocodeDiscountAmountWithoutPairs(cartSummaryGlobalCartSummaryRow!, FFAppState().useBonuses, FFAppState().selectedPromocode, valueOrDefault(currentUserDocument?.countryIso, '')).toString()} ₽' : '${functions.formatDelivery(functions.getPromocodeDiscountAmountWithoutPairs(cartSummaryGlobalCartSummaryRow!, FFAppState().useBonuses, FFAppState().selectedPromocode, valueOrDefault(currentUserDocument?.countryIso, '')))} BYN',
                                                                                style: FlutterFlowTheme.of(context).bodyLarge.override(
                                                                                      font: GoogleFonts.manrope(
                                                                                        fontWeight: FontWeight.w500,
                                                                                        fontStyle: FlutterFlowTheme.of(context).bodyLarge.fontStyle,
                                                                                      ),
                                                                                      color: FlutterFlowTheme.of(context).secondary,
                                                                                      letterSpacing: 0.0,
                                                                                      fontWeight: FontWeight.w500,
                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyLarge.fontStyle,
                                                                                    ),
                                                                              ),
                                                                            ],
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  if ((valueOrDefault<bool>(
                                                                              currentUserDocument
                                                                                  ?.pro,
                                                                              false) ==
                                                                          false) &&
                                                                      (cartSummaryGlobalCartSummaryRow!
                                                                              .availableGiftsCount! >
                                                                          0.0))
                                                                    AuthUserStreamWidget(
                                                                      builder:
                                                                          (context) =>
                                                                              Container(
                                                                        decoration:
                                                                            BoxDecoration(),
                                                                        child:
                                                                            Column(
                                                                          mainAxisSize:
                                                                              MainAxisSize.max,
                                                                          children: [
                                                                            Align(
                                                                              alignment: AlignmentDirectional(-1.0, -1.0),
                                                                              child: Padding(
                                                                                padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 8.0),
                                                                                child: Text(
                                                                                  'ТОВАРЫ В ПОДАРОК',
                                                                                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                        fontFamily: FlutterFlowTheme.of(context).bodyMediumFamily,
                                                                                        color: FlutterFlowTheme.of(context).accent1,
                                                                                        letterSpacing: 0.0,
                                                                                        fontWeight: FontWeight.w500,
                                                                                        useGoogleFonts: !FlutterFlowTheme.of(context).bodyMediumIsCustom,
                                                                                      ),
                                                                                ),
                                                                              ),
                                                                            ),
                                                                            FutureBuilder<List<ConstantsRow>>(
                                                                              future: AppQueryCache.instance.getOrFetch('constants_single', () => ConstantsTable().querySingleRow(
                                                                                queryFn: (q) => q,
                                                                              )),
                                                                              builder: (context, snapshot) {
                                                                                // Customize what your widget looks like when it's loading.
                                                                                if (snapshot.hasError) {
                                                                                  return const AppErrorView();
                                                                                }
                                                                                if (snapshot.hasError) {
                                                                                  return const AppErrorView();
                                                                                }
                                                                                if (!snapshot.hasData) {
                                                                                  return Center(
                                                                                    child: SizedBox(
                                                                                      width: 10.0,
                                                                                      height: 10.0,
                                                                                      child: CircularProgressIndicator(
                                                                                        valueColor: AlwaysStoppedAnimation<Color>(
                                                                                          Color(0xFFCD8882),
                                                                                        ),
                                                                                      ),
                                                                                    ),
                                                                                  );
                                                                                }
                                                                                List<ConstantsRow> containerConstantsRowList = snapshot.data!;

                                                                                final containerConstantsRow = containerConstantsRowList.isNotEmpty ? containerConstantsRowList.first : null;

                                                                                return Container(
                                                                                  width: MediaQuery.sizeOf(context).width * 1.0,
                                                                                  height: 280.0,
                                                                                  decoration: BoxDecoration(
                                                                                    color: FlutterFlowTheme.of(context).primaryBackground,
                                                                                  ),
                                                                                  child: FutureBuilder<List<ProductsWithDetailsRow>>(
                                                                                    future: AppQueryCache.instance.getOrFetch(
                                                                                      'products_active_gifts_true',
                                                                                      () => ProductsWithDetailsTable().queryRows(
                                                                                        queryFn: (q) => q
                                                                                            .eqOrNull(
                                                                                              'status',
                                                                                              ProductStatus.active.name,
                                                                                            )
                                                                                            .eqOrNull(
                                                                                              'is_gift',
                                                                                              true,
                                                                                            )
                                                                                            .order('created_at'),
                                                                                      ),
                                                                                      ttl: const Duration(minutes: 2),
                                                                                    ),
                                                                                    builder: (context, snapshot) {
                                                                                      // Customize what your widget looks like when it's loading.
                                                                                      if (snapshot.hasError) {
                                                                                        return const AppErrorView();
                                                                                      }
                                                                                      if (snapshot.hasError) {
                                                                                        return const AppErrorView();
                                                                                      }
                                                                                      if (!snapshot.hasData) {
                                                                                        return Center(
                                                                                          child: SizedBox(
                                                                                            width: 10.0,
                                                                                            height: 10.0,
                                                                                            child: CircularProgressIndicator(
                                                                                              valueColor: AlwaysStoppedAnimation<Color>(
                                                                                                Color(0xFFCD8882),
                                                                                              ),
                                                                                            ),
                                                                                          ),
                                                                                        );
                                                                                      }
                                                                                      List<ProductsWithDetailsRow> listGiftProductsByCartProductsWithDetailsRowList = snapshot.data!;

                                                                                      return ListView.separated(
                                                                                        padding: EdgeInsets.fromLTRB(
                                                                                          0,
                                                                                          0,
                                                                                          10.0,
                                                                                          0,
                                                                                        ),
                                                                                        scrollDirection: Axis.horizontal,
                                                                                        itemCount: listGiftProductsByCartProductsWithDetailsRowList.length,
                                                                                        separatorBuilder: (_, __) => SizedBox(width: 10.0),
                                                                                        itemBuilder: (context, listGiftProductsByCartIndex) {
                                                                                          final listGiftProductsByCartProductsWithDetailsRow = listGiftProductsByCartProductsWithDetailsRowList[listGiftProductsByCartIndex];
                                                                                          return ProductGiftComponentWidget(
                                                                                            key: Key('Keyup1_${listGiftProductsByCartIndex}_of_${listGiftProductsByCartProductsWithDetailsRowList.length}'),
                                                                                            productRow: listGiftProductsByCartProductsWithDetailsRow,
                                                                                            cartItemsRows: cartItemsCartItemsDetailsRowList,
                                                                                            priceBYN: containerConstantsRow!.giftPriceByn,
                                                                                            priceRUB: containerConstantsRow.giftPriceRub,
                                                                                            addToCart: () async {
                                                                                              if (loggedIn) {
                                                                                                if (listGiftProductsByCartProductsWithDetailsRow.countInStock! > 0) {
                                                                                                  _model.newItemGift = await CartItemsTable().insert({
                                                                                                    'name': listGiftProductsByCartProductsWithDetailsRow.name,
                                                                                                    'count': 1,
                                                                                                    'user_id': currentUserUid,
                                                                                                    'weight': listGiftProductsByCartProductsWithDetailsRow.weight,
                                                                                                    'product_id': listGiftProductsByCartProductsWithDetailsRow.id,
                                                                                                    'color': '${listGiftProductsByCartProductsWithDetailsRow.subcategory?.toString()} ${listGiftProductsByCartProductsWithDetailsRow.color}',
                                                                                                    'cover': listGiftProductsByCartProductsWithDetailsRow.photo,
                                                                                                    'price_full': containerConstantsRow.giftPriceByn,
                                                                                                    'added_as_gift': true,
                                                                                                  });
                                                                                                  if (valueOrDefault(currentUserDocument?.countryIso, '') == 'RU') {
                                                                                                    await CartItemsTable().update(
                                                                                                      data: {
                                                                                                        'price_cur': containerConstantsRow.giftPriceRub,
                                                                                                        'sum_position_cur': containerConstantsRow.giftPriceRub,
                                                                                                        'currency_code': 'RUB',
                                                                                                        'price_full_cur': containerConstantsRow.giftPriceRub,
                                                                                                        'sum_pos_full_cur': containerConstantsRow.giftPriceRub,
                                                                                                      },
                                                                                                      matchingRows: (rows) => rows.eqOrNull(
                                                                                                        'id',
                                                                                                        _model.newItemGift?.id,
                                                                                                      ),
                                                                                                    );
                                                                                                  }
                                                                                                  safeSetState(() => _model.requestCompleter2 = null);
                                                                                                  await _model.waitForRequestCompleted2();
                                                                                                  safeSetState(() => _model.requestCompleter1 = null);
                                                                                                  await _model.waitForRequestCompleted1();
                                                                                                  await Future.delayed(
                                                                                                    Duration(
                                                                                                      milliseconds: 200,
                                                                                                    ),
                                                                                                  );
                                                                                                  _model.cartItemsCountGift = await UsersWithOrdersTable().queryRows(
                                                                                                    queryFn: (q) => q.eqOrNull(
                                                                                                      'firebase_uid',
                                                                                                      currentUserUid,
                                                                                                    ),
                                                                                                  );
                                                                                                  FFAppState().cartItemsCount = (_model.cartItemsCountGift?.firstOrNull?.cartItems ?? 0);
                                                                                                  FFAppState().addToGiftCartItems(listGiftProductsByCartProductsWithDetailsRow.id!);
                                                                                                  safeSetState(() {});
                                                                                                  await showModalBottomSheet(
                                                                                                    isScrollControlled: true,
                                                                                                    backgroundColor: Colors.transparent,
                                                                                                    barrierColor: Color(0x80FCFBFB),
                                                                                                    enableDrag: false,
                                                                                                    context: context,
                                                                                                    builder: (context) {
                                                                                                      return WebViewAware(
                                                                                                        child: GestureDetector(
                                                                                                          onTap: () {
                                                                                                            FocusScope.of(context).unfocus();
                                                                                                            FocusManager.instance.primaryFocus?.unfocus();
                                                                                                          },
                                                                                                          child: Padding(
                                                                                                            padding: MediaQuery.viewInsetsOf(context),
                                                                                                            child: SucProductInCartWidget(
                                                                                                              cartItem: _model.newItemGift!,
                                                                                                            ),
                                                                                                          ),
                                                                                                        ),
                                                                                                      );
                                                                                                    },
                                                                                                  ).then((value) => safeSetState(() {}));
                                                                                                }
                                                                                              } else {
                                                                                                _model.newItemGuestGift = await CartItemsTable().insert({
                                                                                                  'name': listGiftProductsByCartProductsWithDetailsRow.name,
                                                                                                  'count': 1,
                                                                                                  'user_id': FFAppState().guestUid,
                                                                                                  'weight': listGiftProductsByCartProductsWithDetailsRow.weight,
                                                                                                  'product_id': listGiftProductsByCartProductsWithDetailsRow.id,
                                                                                                  'color': '${listGiftProductsByCartProductsWithDetailsRow.subcategoryName} ${listGiftProductsByCartProductsWithDetailsRow.color}',
                                                                                                  'cover': listGiftProductsByCartProductsWithDetailsRow.photo,
                                                                                                  'price_full': containerConstantsRow.giftPriceByn,
                                                                                                  'added_as_gift': true,
                                                                                                });
                                                                                                if (FFAppState().selectedCountry.isoCode == 'RU') {
                                                                                                  await CartItemsTable().update(
                                                                                                    data: {
                                                                                                      'price_cur': containerConstantsRow.giftPriceRub,
                                                                                                      'sum_position_cur': containerConstantsRow.giftPriceRub,
                                                                                                      'currency_code': 'RUB',
                                                                                                      'price_full_cur': containerConstantsRow.giftPriceRub,
                                                                                                      'sum_pos_full_cur': containerConstantsRow.giftPriceRub,
                                                                                                    },
                                                                                                    matchingRows: (rows) => rows.eqOrNull(
                                                                                                      'id',
                                                                                                      _model.newItemGuestGift?.id,
                                                                                                    ),
                                                                                                  );
                                                                                                }
                                                                                                safeSetState(() => _model.requestCompleter2 = null);
                                                                                                await _model.waitForRequestCompleted2();
                                                                                                safeSetState(() => _model.requestCompleter1 = null);
                                                                                                await _model.waitForRequestCompleted1();
                                                                                                await Future.delayed(
                                                                                                  Duration(
                                                                                                    milliseconds: 200,
                                                                                                  ),
                                                                                                );
                                                                                                _model.cartItemsCountGuestCartGift = await GuestsWithDataTable().queryRows(
                                                                                                  queryFn: (q) => q.eqOrNull(
                                                                                                    'guest_uid',
                                                                                                    FFAppState().guestUid,
                                                                                                  ),
                                                                                                );
                                                                                                FFAppState().cartItemsCount = (_model.cartItemsCountGuestCartGift?.firstOrNull?.totalItems ?? 0);
                                                                                                FFAppState().addToGiftCartItems(listGiftProductsByCartProductsWithDetailsRow.id!);
                                                                                                safeSetState(() {});
                                                                                                await showModalBottomSheet(
                                                                                                  isScrollControlled: true,
                                                                                                  backgroundColor: Colors.transparent,
                                                                                                  barrierColor: Color(0x80FCFBFB),
                                                                                                  enableDrag: false,
                                                                                                  context: context,
                                                                                                  builder: (context) {
                                                                                                    return WebViewAware(
                                                                                                      child: GestureDetector(
                                                                                                        onTap: () {
                                                                                                          FocusScope.of(context).unfocus();
                                                                                                          FocusManager.instance.primaryFocus?.unfocus();
                                                                                                        },
                                                                                                        child: Padding(
                                                                                                          padding: MediaQuery.viewInsetsOf(context),
                                                                                                          child: SucProductInCartWidget(
                                                                                                            cartItem: _model.newItemGuestGift!,
                                                                                                          ),
                                                                                                        ),
                                                                                                      ),
                                                                                                    );
                                                                                                  },
                                                                                                ).then((value) => safeSetState(() {}));
                                                                                              }

                                                                                              safeSetState(() {});
                                                                                            },
                                                                                            removeCart: () async {
                                                                                              safeSetState(() => _model.requestCompleter2 = null);
                                                                                              await _model.waitForRequestCompleted2();
                                                                                              safeSetState(() => _model.requestCompleter1 = null);
                                                                                              await _model.waitForRequestCompleted1();
                                                                                              await CartItemsTable().delete(
                                                                                                matchingRows: (rows) => rows.eqOrNull(
                                                                                                  'id',
                                                                                                  cartItemsCartItemsDetailsRowList.where((e) => e.productId == listGiftProductsByCartProductsWithDetailsRow.id).toList().firstOrNull?.id,
                                                                                                ),
                                                                                              );
                                                                                              safeSetState(() => _model.requestCompleter2 = null);
                                                                                              await _model.waitForRequestCompleted2();
                                                                                              safeSetState(() => _model.requestCompleter1 = null);
                                                                                              await _model.waitForRequestCompleted1();
                                                                                              await Future.delayed(
                                                                                                Duration(
                                                                                                  milliseconds: 200,
                                                                                                ),
                                                                                              );
                                                                                              if (loggedIn) {
                                                                                                _model.cartItemsCountGiftRemove = await UsersWithOrdersTable().queryRows(
                                                                                                  queryFn: (q) => q.eqOrNull(
                                                                                                    'firebase_uid',
                                                                                                    currentUserUid,
                                                                                                  ),
                                                                                                );
                                                                                                FFAppState().cartItemsCount = (_model.cartItemsCountGiftRemove?.firstOrNull?.cartItems ?? 0);
                                                                                                FFAppState().removeFromGiftCartItems(listGiftProductsByCartProductsWithDetailsRow.id!);
                                                                                                safeSetState(() {});
                                                                                              } else {
                                                                                                _model.cartItemsCountGuestCartGiftRemove = await GuestsWithDataTable().queryRows(
                                                                                                  queryFn: (q) => q.eqOrNull(
                                                                                                    'guest_uid',
                                                                                                    FFAppState().guestUid,
                                                                                                  ),
                                                                                                );
                                                                                                FFAppState().cartItemsCount = (_model.cartItemsCountGuestCartGiftRemove?.firstOrNull?.totalItems ?? 0);
                                                                                                FFAppState().removeFromGiftCartItems(listGiftProductsByCartProductsWithDetailsRow.id!);
                                                                                                safeSetState(() {});
                                                                                              }

                                                                                              safeSetState(() {});
                                                                                            },
                                                                                          );
                                                                                        },
                                                                                      );
                                                                                    },
                                                                                  ),
                                                                                );
                                                                              },
                                                                            ),
                                                                          ],
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  Padding(
                                                                    padding: EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            0.0,
                                                                            8.0,
                                                                            0.0,
                                                                            32.0),
                                                                    child: FutureBuilder<
                                                                        List<
                                                                            ConstantsRow>>(
                                                                      future: ConstantsTable()
                                                                          .querySingleRow(
                                                                        queryFn:
                                                                            (q) =>
                                                                                q,
                                                                      ),
                                                                      builder:
                                                                          (context,
                                                                              snapshot) {
                                                                        // Customize what your widget looks like when it's loading.
                                                                        if (snapshot.hasError) {
                                                                          return const AppErrorView();
                                                                        }
                                                                        if (!snapshot
                                                                            .hasData) {
                                                                          return Center(
                                                                            child:
                                                                                SizedBox(
                                                                              width: 10.0,
                                                                              height: 10.0,
                                                                              child: CircularProgressIndicator(
                                                                                valueColor: AlwaysStoppedAnimation<Color>(
                                                                                  Color(0xFFCD8882),
                                                                                ),
                                                                              ),
                                                                            ),
                                                                          );
                                                                        }
                                                                        List<ConstantsRow>
                                                                            buttonMakeOrderConstantsRowList =
                                                                            snapshot.data!;

                                                                        final buttonMakeOrderConstantsRow = buttonMakeOrderConstantsRowList.isNotEmpty
                                                                            ? buttonMakeOrderConstantsRowList.first
                                                                            : null;

                                                                        return InkWell(
                                                                          splashColor:
                                                                              Colors.transparent,
                                                                          focusColor:
                                                                              Colors.transparent,
                                                                          hoverColor:
                                                                              Colors.transparent,
                                                                          highlightColor:
                                                                              Colors.transparent,
                                                                          onTap:
                                                                              () async {
                                                                            if (!_model.buttonPressed) {
                                                                              if (loggedIn) {
                                                                                _model.cartCheckResult = await CheckCartItemsTimewebCall.call(
                                                                                  userId: currentUserUid,
                                                                                );

                                                                                _model.sumCart = cartSummaryGlobalCartSummaryRow?.totalSumByn;
                                                                                _model.isCartOk = CheckCartItemsTimewebCall.success(
                                                                                  (_model.cartCheckResult?.jsonBody ?? ''),
                                                                                )!;
                                                                                _model.buttonPressed = true;
                                                                                safeSetState(() {});
                                                                                if (_model.isCartOk == true) {
                                                                                  if (cartSummaryGlobalCartSummaryRow!.totalSumByn! >= buttonMakeOrderConstantsRow!.limitSumOrder.toDouble()) {
                                                                                    if (valueOrDefault(currentUserDocument?.countryIso, '') == 'RU') {
                                                                                      if (FFAppState().useBonuses == true) {
                                                                                        FFAppState().sumDelivery = 0.0;
                                                                                        FFAppState().sumCart = functions.totalAfterPromocodesWithoutPairs(cartSummaryGlobalCartSummaryRow, FFAppState().useBonuses, FFAppState().selectedPromocode, valueOrDefault(currentUserDocument?.countryIso, ''));
                                                                                        FFAppState().sumDiscountPromocode = functions.getPromocodeDiscountAmountWithoutPairs(cartSummaryGlobalCartSummaryRow, FFAppState().useBonuses, FFAppState().selectedPromocode, valueOrDefault(currentUserDocument?.countryIso, ''));
                                                                                        safeSetState(() {});
                                                                                      } else {
                                                                                        if (valueOrDefault<bool>(currentUserDocument?.pro, false)) {
                                                                                          FFAppState().sumDelivery = 0.0;
                                                                                          FFAppState().sumCart = cartSummaryGlobalCartSummaryRow.totalProRub!;
                                                                                          safeSetState(() {});
                                                                                        } else {
                                                                                          FFAppState().sumDelivery = 0.0;
                                                                                          FFAppState().sumCart = functions.totalAfterPromocodesWithoutPairs(cartSummaryGlobalCartSummaryRow, FFAppState().useBonuses, FFAppState().selectedPromocode, valueOrDefault(currentUserDocument?.countryIso, ''));
                                                                                          FFAppState().sumDiscountPromocode = functions.getPromocodeDiscountAmountWithoutPairs(cartSummaryGlobalCartSummaryRow, FFAppState().useBonuses, FFAppState().selectedPromocode, valueOrDefault(currentUserDocument?.countryIso, ''));
                                                                                          safeSetState(() {});
                                                                                        }
                                                                                      }
                                                                                    } else {
                                                                                      if (FFAppState().useBonuses == true) {
                                                                                        FFAppState().sumDelivery = 0.0;
                                                                                        FFAppState().sumCart = functions.totalAfterPromocodesWithoutPairs(cartSummaryGlobalCartSummaryRow, FFAppState().useBonuses, FFAppState().selectedPromocode, valueOrDefault(currentUserDocument?.countryIso, ''));
                                                                                        FFAppState().sumDiscountPromocode = functions.getPromocodeDiscountAmountWithoutPairs(cartSummaryGlobalCartSummaryRow, FFAppState().useBonuses, FFAppState().selectedPromocode, valueOrDefault(currentUserDocument?.countryIso, ''));
                                                                                        safeSetState(() {});
                                                                                      } else {
                                                                                        FFAppState().sumDelivery = 0.0;
                                                                                        FFAppState().sumCart = cartSummaryGlobalCartSummaryRow.totalSumByn!;
                                                                                        safeSetState(() {});
                                                                                        if (valueOrDefault<bool>(currentUserDocument?.pro, false)) {
                                                                                          FFAppState().sumDelivery = 0.0;
                                                                                          FFAppState().sumCart = cartSummaryGlobalCartSummaryRow.totalProByn!;
                                                                                          safeSetState(() {});
                                                                                        } else {
                                                                                          FFAppState().sumDelivery = 0.0;
                                                                                          FFAppState().sumCart = functions.totalAfterPromocodesWithoutPairs(cartSummaryGlobalCartSummaryRow, FFAppState().useBonuses, FFAppState().selectedPromocode, valueOrDefault(currentUserDocument?.countryIso, ''));
                                                                                          FFAppState().sumDiscountPromocode = functions.getPromocodeDiscountAmountWithoutPairs(cartSummaryGlobalCartSummaryRow, FFAppState().useBonuses, FFAppState().selectedPromocode, valueOrDefault(currentUserDocument?.countryIso, ''));
                                                                                          safeSetState(() {});
                                                                                        }
                                                                                      }
                                                                                    }

                                                                                    context.pushNamed(MakingOrderWidget.routeName);
                                                                                  } else {
                                                                                    _model.buttonPressed = false;
                                                                                    safeSetState(() {});
                                                                                    await showModalBottomSheet(
                                                                                      isScrollControlled: true,
                                                                                      backgroundColor: Colors.transparent,
                                                                                      enableDrag: false,
                                                                                      context: context,
                                                                                      builder: (context) {
                                                                                        return WebViewAware(
                                                                                          child: GestureDetector(
                                                                                            onTap: () {
                                                                                              FocusScope.of(context).unfocus();
                                                                                              FocusManager.instance.primaryFocus?.unfocus();
                                                                                            },
                                                                                            child: Padding(
                                                                                              padding: MediaQuery.viewInsetsOf(context),
                                                                                              child: SucElementWidget(
                                                                                                text: 'Минимальная сумма заказа составляет ${buttonMakeOrderConstantsRow.limitSumOrder.toString()} BYN',
                                                                                              ),
                                                                                            ),
                                                                                          ),
                                                                                        );
                                                                                      },
                                                                                    ).then((value) => safeSetState(() {}));
                                                                                  }
                                                                                } else {
                                                                                  _model.buttonPressed = false;
                                                                                  safeSetState(() {});
                                                                                  safeSetState(() => _model.requestCompleter2 = null);
                                                                                  await _model.waitForRequestCompleted2();
                                                                                  safeSetState(() => _model.requestCompleter1 = null);
                                                                                  await _model.waitForRequestCompleted1();
                                                                                  await showModalBottomSheet(
                                                                                    isScrollControlled: true,
                                                                                    backgroundColor: Colors.transparent,
                                                                                    enableDrag: false,
                                                                                    context: context,
                                                                                    builder: (context) {
                                                                                      return WebViewAware(
                                                                                        child: GestureDetector(
                                                                                          onTap: () {
                                                                                            FocusScope.of(context).unfocus();
                                                                                            FocusManager.instance.primaryFocus?.unfocus();
                                                                                          },
                                                                                          child: Padding(
                                                                                            padding: MediaQuery.viewInsetsOf(context),
                                                                                            child: SucElementWidget(
                                                                                              text: 'Количество некоторых товаров изменено. Проверьте корзину.',
                                                                                            ),
                                                                                          ),
                                                                                        ),
                                                                                      );
                                                                                    },
                                                                                  ).then((value) => safeSetState(() {}));
                                                                                }
                                                                              } else {
                                                                                await showModalBottomSheet(
                                                                                  isScrollControlled: true,
                                                                                  backgroundColor: Colors.transparent,
                                                                                  enableDrag: false,
                                                                                  context: context,
                                                                                  builder: (context) {
                                                                                    return WebViewAware(
                                                                                      child: GestureDetector(
                                                                                        onTap: () {
                                                                                          FocusScope.of(context).unfocus();
                                                                                          FocusManager.instance.primaryFocus?.unfocus();
                                                                                        },
                                                                                        child: Padding(
                                                                                          padding: MediaQuery.viewInsetsOf(context),
                                                                                          child: WarnElementButtonWidget(
                                                                                            text: 'Войдите, чтобы оформить заказ.',
                                                                                            buttonTxt: 'Войти',
                                                                                            action: () async {
                                                                                              context.pushNamed(LoginWidget.routeName);
                                                                                            },
                                                                                          ),
                                                                                        ),
                                                                                      ),
                                                                                    );
                                                                                  },
                                                                                ).then((value) => safeSetState(() {}));
                                                                              }
                                                                            }

                                                                            safeSetState(() {});
                                                                          },
                                                                          child:
                                                                              Container(
                                                                            width:
                                                                                MediaQuery.sizeOf(context).width * 1.0,
                                                                            height:
                                                                                48.0,
                                                                            decoration:
                                                                                BoxDecoration(
                                                                              color: FlutterFlowTheme.of(context).secondary,
                                                                              borderRadius: BorderRadius.circular(1.0),
                                                                            ),
                                                                            child:
                                                                                Align(
                                                                              alignment: AlignmentDirectional(0.0, 0.0),
                                                                              child: Padding(
                                                                                padding: EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 0.0),
                                                                                child: Row(
                                                                                  mainAxisSize: MainAxisSize.max,
                                                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                                  children: [
                                                                                    Text(
                                                                                      'ОФОРМИТЬ ЗАКАЗ ',
                                                                                      style: FlutterFlowTheme.of(context).bodyLarge.override(
                                                                                            fontFamily: FlutterFlowTheme.of(context).bodyLargeFamily,
                                                                                            color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                            letterSpacing: 0.0,
                                                                                            useGoogleFonts: !FlutterFlowTheme.of(context).bodyLargeIsCustom,
                                                                                          ),
                                                                                    ),
                                                                                    Builder(
                                                                                      builder: (context) {
                                                                                        if (loggedIn) {
                                                                                          return Builder(
                                                                                            builder: (context) {
                                                                                              if (valueOrDefault<bool>(currentUserDocument?.pro, false)) {
                                                                                                return Text(
                                                                                                  valueOrDefault<String>(
                                                                                                    valueOrDefault(currentUserDocument?.countryIso, '') == 'RU' ? '${functions.getRoublePrice(cartSummaryGlobalCartSummaryRow!.totalProRub!, 1.0).toString()} ₽' : '${functions.formatDelivery(cartSummaryGlobalCartSummaryRow?.totalProByn)} BYN',
                                                                                                    '0',
                                                                                                  ),
                                                                                                  style: FlutterFlowTheme.of(context).bodyLarge.override(
                                                                                                        font: GoogleFonts.manrope(
                                                                                                          fontWeight: FlutterFlowTheme.of(context).bodyLarge.fontWeight,
                                                                                                          fontStyle: FlutterFlowTheme.of(context).bodyLarge.fontStyle,
                                                                                                        ),
                                                                                                        color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                                        letterSpacing: 0.0,
                                                                                                        fontWeight: FlutterFlowTheme.of(context).bodyLarge.fontWeight,
                                                                                                        fontStyle: FlutterFlowTheme.of(context).bodyLarge.fontStyle,
                                                                                                      ),
                                                                                                );
                                                                                              } else {
                                                                                                return AuthUserStreamWidget(
                                                                                                  builder: (context) => Text(
                                                                                                    valueOrDefault(currentUserDocument?.countryIso, '') == 'RU' ? '${functions.totalAfterPromocodesWithoutPairs(cartSummaryGlobalCartSummaryRow!, FFAppState().useBonuses, FFAppState().selectedPromocode, valueOrDefault(currentUserDocument?.countryIso, '')).toString()} ₽' : '${functions.formatDelivery(functions.totalAfterPromocodesWithoutPairs(cartSummaryGlobalCartSummaryRow!, FFAppState().useBonuses, FFAppState().selectedPromocode, valueOrDefault(currentUserDocument?.countryIso, '')))} BYN',
                                                                                                    style: FlutterFlowTheme.of(context).bodyLarge.override(
                                                                                                          font: GoogleFonts.manrope(
                                                                                                            fontWeight: FlutterFlowTheme.of(context).bodyLarge.fontWeight,
                                                                                                            fontStyle: FlutterFlowTheme.of(context).bodyLarge.fontStyle,
                                                                                                          ),
                                                                                                          color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                                          letterSpacing: 0.0,
                                                                                                          fontWeight: FlutterFlowTheme.of(context).bodyLarge.fontWeight,
                                                                                                          fontStyle: FlutterFlowTheme.of(context).bodyLarge.fontStyle,
                                                                                                        ),
                                                                                                  ),
                                                                                                );
                                                                                              }
                                                                                            },
                                                                                          );
                                                                                        } else {
                                                                                          return Text(
                                                                                            FFAppState().selectedCountry.isoCode == 'RU' ? '${functions.priceToInt(functions.totalAfterPromocode(cartSummaryGlobalCartSummaryRow!, FFAppState().useBonuses, FFAppState().selectedPromocode, FFAppState().selectedCountry.isoCode)).toString()} ₽' : '${functions.formatDelivery(functions.totalAfterPromocode(cartSummaryGlobalCartSummaryRow!, FFAppState().useBonuses, FFAppState().selectedPromocode, FFAppState().selectedCountry.isoCode))} BYN',
                                                                                            style: FlutterFlowTheme.of(context).bodyLarge.override(
                                                                                                  font: GoogleFonts.manrope(
                                                                                                    fontWeight: FontWeight.w500,
                                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyLarge.fontStyle,
                                                                                                  ),
                                                                                                  color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                                  letterSpacing: 0.0,
                                                                                                  fontWeight: FontWeight.w500,
                                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyLarge.fontStyle,
                                                                                                ),
                                                                                          );
                                                                                        }
                                                                                      },
                                                                                    ),
                                                                                  ],
                                                                                ),
                                                                              ),
                                                                            ),
                                                                          ),
                                                                        );
                                                                      },
                                                                    ),
                                                                  ),
                                                                  Container(
                                                                    decoration:
                                                                        BoxDecoration(),
                                                                    child:
                                                                        Column(
                                                                      mainAxisSize:
                                                                          MainAxisSize
                                                                              .max,
                                                                      children: [
                                                                        Align(
                                                                          alignment: AlignmentDirectional(
                                                                              -1.0,
                                                                              -1.0),
                                                                          child:
                                                                              Padding(
                                                                            padding: EdgeInsetsDirectional.fromSTEB(
                                                                                0.0,
                                                                                0.0,
                                                                                0.0,
                                                                                8.0),
                                                                            child:
                                                                                Text(
                                                                              'ВАС МОЖЕТ ЗАИНТЕРЕСОВАТЬ',
                                                                              style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                    fontFamily: FlutterFlowTheme.of(context).bodyMediumFamily,
                                                                                    letterSpacing: 0.0,
                                                                                    useGoogleFonts: !FlutterFlowTheme.of(context).bodyMediumIsCustom,
                                                                                  ),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                        FutureBuilder<
                                                                            List<ConstantsRow>>(
                                                                          future:
                                                                              AppQueryCache.instance.getOrFetch('constants_single', () => ConstantsTable().querySingleRow(
                                                                            queryFn: (q) =>
                                                                                q,
                                                                          )),
                                                                          builder:
                                                                              (context, snapshot) {
                                                                            // Customize what your widget looks like when it's loading.
                                                                            if (snapshot.hasError) {
                                                                              return const AppErrorView();
                                                                            }
                                                                            if (snapshot.hasError) {
                                                                              return const AppErrorView();
                                                                            }
                                                                            if (!snapshot.hasData) {
                                                                              return Center(
                                                                                child: SizedBox(
                                                                                  width: 10.0,
                                                                                  height: 10.0,
                                                                                  child: CircularProgressIndicator(
                                                                                    valueColor: AlwaysStoppedAnimation<Color>(
                                                                                      Color(0xFFCD8882),
                                                                                    ),
                                                                                  ),
                                                                                ),
                                                                              );
                                                                            }
                                                                            List<ConstantsRow>
                                                                                containerConstantsRowList =
                                                                                snapshot.data!;

                                                                            final containerConstantsRow = containerConstantsRowList.isNotEmpty
                                                                                ? containerConstantsRowList.first
                                                                                : null;

                                                                            return Container(
                                                                              width: MediaQuery.sizeOf(context).width * 1.0,
                                                                              height: 280.0,
                                                                              decoration: BoxDecoration(
                                                                                color: FlutterFlowTheme.of(context).primaryBackground,
                                                                              ),
                                                                              child: FutureBuilder<List<ProductsWithDetailsRow>>(
                                                                                future: AppQueryCache.instance.getOrFetch(
                                                                                  'products_active_gifts_false',
                                                                                  () => ProductsWithDetailsTable().queryRows(
                                                                                    queryFn: (q) => q
                                                                                        .eqOrNull(
                                                                                          'status',
                                                                                          ProductStatus.active.name,
                                                                                        )
                                                                                        .eqOrNull(
                                                                                          'is_gift',
                                                                                          false,
                                                                                        )
                                                                                        .order('created_at'),
                                                                                  ),
                                                                                  ttl: const Duration(minutes: 2),
                                                                                ),
                                                                                builder: (context, snapshot) {
                                                                                  // Customize what your widget looks like when it's loading.
                                                                                  if (snapshot.hasError) {
                                                                                    return const AppErrorView();
                                                                                  }
                                                                                  if (snapshot.hasError) {
                                                                                    return const AppErrorView();
                                                                                  }
                                                                                  if (!snapshot.hasData) {
                                                                                    return Center(
                                                                                      child: SizedBox(
                                                                                        width: 10.0,
                                                                                        height: 10.0,
                                                                                        child: CircularProgressIndicator(
                                                                                          valueColor: AlwaysStoppedAnimation<Color>(
                                                                                            Color(0xFFCD8882),
                                                                                          ),
                                                                                        ),
                                                                                      ),
                                                                                    );
                                                                                  }
                                                                                  List<ProductsWithDetailsRow> containerProductsWithDetailsRowList = snapshot.data!;

                                                                                  return Container(
                                                                                    decoration: BoxDecoration(),
                                                                                    child: Builder(
                                                                                      builder: (context) {
                                                                                        final similarList = functions.similarProducts(containerProductsWithDetailsRowList.toList(), cartItemsCartItemsDetailsRowList.toList())?.toList() ?? [];

                                                                                        return ListView.separated(
                                                                                          padding: EdgeInsets.zero,
                                                                                          scrollDirection: Axis.horizontal,
                                                                                          itemCount: similarList.length,
                                                                                          separatorBuilder: (_, __) => SizedBox(width: 10.0),
                                                                                          itemBuilder: (context, similarListIndex) {
                                                                                            final similarListItem = similarList[similarListIndex];
                                                                                            return ProductComponentWidget(
                                                                                              key: Key('Keyjvj_${similarListIndex}_of_${similarList.length}'),
                                                                                              currencyRate: currencyRateCurrencyRatesRow!.rate,
                                                                                              productRow: similarListItem,
                                                                                              cartItemsRows: cartItemsCartItemsDetailsRowList,
                                                                                              addToCart: () async {
                                                                                                if (loggedIn) {
                                                                                                  if (similarListItem.countInStock! > 0) {
                                                                                                    _model.newItem = await CartItemsTable().insert({
                                                                                                      'name': similarListItem.name,
                                                                                                      'count': 1,
                                                                                                      'user_id': currentUserUid,
                                                                                                      'weight': similarListItem.weight,
                                                                                                      'product_id': similarListItem.id,
                                                                                                      'color': '${similarListItem.subcategoryName} ${similarListItem.color}',
                                                                                                      'cover': similarListItem.photo,
                                                                                                      'price_full': similarListItem.priceBel,
                                                                                                    });
                                                                                                    if (valueOrDefault(currentUserDocument?.countryIso, '') == 'RU') {
                                                                                                      await CartItemsTable().update(
                                                                                                        data: {
                                                                                                          'price_cur': functions.getRoublePrice(similarListItem.discountPrice!, containerConstantsRow?.bynRubRate).toDouble(),
                                                                                                          'sum_position_cur': functions.getRoublePrice(similarListItem.discountPrice!, containerConstantsRow?.bynRubRate).toDouble(),
                                                                                                          'currency_code': 'RUB',
                                                                                                          'price_full_cur': functions.getRoublePrice(similarListItem.priceBel!, containerConstantsRow?.bynRubRate).toDouble(),
                                                                                                          'sum_pos_full_cur': functions.getRoublePrice(similarListItem.priceBel!, containerConstantsRow?.bynRubRate).toDouble(),
                                                                                                        },
                                                                                                        matchingRows: (rows) => rows.eqOrNull(
                                                                                                          'id',
                                                                                                          _model.newItem?.id,
                                                                                                        ),
                                                                                                      );
                                                                                                    }
                                                                                                    safeSetState(() => _model.requestCompleter2 = null);
                                                                                                    await _model.waitForRequestCompleted2();
                                                                                                    safeSetState(() => _model.requestCompleter1 = null);
                                                                                                    await _model.waitForRequestCompleted1();
                                                                                                    await Future.delayed(
                                                                                                      Duration(
                                                                                                        milliseconds: 200,
                                                                                                      ),
                                                                                                    );
                                                                                                    _model.cartItemsCount2 = await UsersWithOrdersTable().queryRows(
                                                                                                      queryFn: (q) => q.eqOrNull(
                                                                                                        'firebase_uid',
                                                                                                        currentUserUid,
                                                                                                      ),
                                                                                                    );
                                                                                                    FFAppState().addToCartItems(similarListItem.id!);
                                                                                                    FFAppState().cartItemsCount = (_model.cartItemsCount2?.firstOrNull?.cartItems ?? 0);
                                                                                                    safeSetState(() {});
                                                                                                    await showModalBottomSheet(
                                                                                                      isScrollControlled: true,
                                                                                                      backgroundColor: Colors.transparent,
                                                                                                      barrierColor: Color(0x80FCFBFB),
                                                                                                      enableDrag: false,
                                                                                                      context: context,
                                                                                                      builder: (context) {
                                                                                                        return WebViewAware(
                                                                                                          child: GestureDetector(
                                                                                                            onTap: () {
                                                                                                              FocusScope.of(context).unfocus();
                                                                                                              FocusManager.instance.primaryFocus?.unfocus();
                                                                                                            },
                                                                                                            child: Padding(
                                                                                                              padding: MediaQuery.viewInsetsOf(context),
                                                                                                              child: SucProductInCartWidget(
                                                                                                                cartItem: _model.newItem!,
                                                                                                              ),
                                                                                                            ),
                                                                                                          ),
                                                                                                        );
                                                                                                      },
                                                                                                    ).then((value) => safeSetState(() {}));
                                                                                                  }
                                                                                                } else {
                                                                                                  _model.newItemGuest = await CartItemsTable().insert({
                                                                                                    'name': similarListItem.name,
                                                                                                    'count': 1,
                                                                                                    'user_id': FFAppState().guestUid,
                                                                                                    'weight': similarListItem.weight,
                                                                                                    'product_id': similarListItem.id,
                                                                                                    'color': '${similarListItem.subcategoryName} ${similarListItem.color}',
                                                                                                    'cover': similarListItem.photo,
                                                                                                    'price_full': similarListItem.priceBel,
                                                                                                  });
                                                                                                  if (FFAppState().selectedCountry.isoCode == 'RU') {
                                                                                                    await CartItemsTable().update(
                                                                                                      data: {
                                                                                                        'price_cur': functions.getRoublePrice(similarListItem.priceBel!, containerConstantsRow?.bynRubRate).toDouble(),
                                                                                                        'sum_position_cur': functions.getRoublePrice(similarListItem.priceBel!, containerConstantsRow?.bynRubRate).toDouble(),
                                                                                                        'currency_code': 'RUB',
                                                                                                        'price_full_cur': functions.getRoublePrice(similarListItem.priceBel!, containerConstantsRow?.bynRubRate).toDouble(),
                                                                                                        'sum_pos_full_cur': functions.getRoublePrice(similarListItem.priceBel!, containerConstantsRow?.bynRubRate).toDouble(),
                                                                                                      },
                                                                                                      matchingRows: (rows) => rows.eqOrNull(
                                                                                                        'id',
                                                                                                        _model.newItemGuest?.id,
                                                                                                      ),
                                                                                                    );
                                                                                                  }
                                                                                                  safeSetState(() => _model.requestCompleter2 = null);
                                                                                                  await _model.waitForRequestCompleted2();
                                                                                                  safeSetState(() => _model.requestCompleter1 = null);
                                                                                                  await _model.waitForRequestCompleted1();
                                                                                                  await Future.delayed(
                                                                                                    Duration(
                                                                                                      milliseconds: 200,
                                                                                                    ),
                                                                                                  );
                                                                                                  _model.cartItemsCountGuestCart = await GuestsWithDataTable().queryRows(
                                                                                                    queryFn: (q) => q.eqOrNull(
                                                                                                      'guest_uid',
                                                                                                      FFAppState().guestUid,
                                                                                                    ),
                                                                                                  );
                                                                                                  FFAppState().addToCartItems(similarListItem.id!);
                                                                                                  FFAppState().cartItemsCount = (_model.cartItemsCountGuestCart?.firstOrNull?.totalItems ?? 0);
                                                                                                  safeSetState(() {});
                                                                                                  await showModalBottomSheet(
                                                                                                    isScrollControlled: true,
                                                                                                    backgroundColor: Colors.transparent,
                                                                                                    barrierColor: Color(0x80FCFBFB),
                                                                                                    enableDrag: false,
                                                                                                    context: context,
                                                                                                    builder: (context) {
                                                                                                      return WebViewAware(
                                                                                                        child: GestureDetector(
                                                                                                          onTap: () {
                                                                                                            FocusScope.of(context).unfocus();
                                                                                                            FocusManager.instance.primaryFocus?.unfocus();
                                                                                                          },
                                                                                                          child: Padding(
                                                                                                            padding: MediaQuery.viewInsetsOf(context),
                                                                                                            child: SucProductInCartWidget(
                                                                                                              cartItem: _model.newItemGuest!,
                                                                                                            ),
                                                                                                          ),
                                                                                                        ),
                                                                                                      );
                                                                                                    },
                                                                                                  ).then((value) => safeSetState(() {}));
                                                                                                }

                                                                                                safeSetState(() {});
                                                                                              },
                                                                                              removeCart: () async {
                                                                                                safeSetState(() => _model.requestCompleter2 = null);
                                                                                                await _model.waitForRequestCompleted2();
                                                                                                safeSetState(() => _model.requestCompleter1 = null);
                                                                                                await _model.waitForRequestCompleted1();
                                                                                                await CartItemsTable().delete(
                                                                                                  matchingRows: (rows) => rows.eqOrNull(
                                                                                                    'id',
                                                                                                    cartItemsCartItemsDetailsRowList.where((e) => e.productId == similarListItem.id).toList().firstOrNull?.id,
                                                                                                  ),
                                                                                                );
                                                                                                safeSetState(() => _model.requestCompleter2 = null);
                                                                                                await _model.waitForRequestCompleted2();
                                                                                                safeSetState(() => _model.requestCompleter1 = null);
                                                                                                await _model.waitForRequestCompleted1();
                                                                                                await Future.delayed(
                                                                                                  Duration(
                                                                                                    milliseconds: 200,
                                                                                                  ),
                                                                                                );
                                                                                                if (loggedIn) {
                                                                                                  _model.cartItemsCount = await UsersWithOrdersTable().queryRows(
                                                                                                    queryFn: (q) => q.eqOrNull(
                                                                                                      'firebase_uid',
                                                                                                      currentUserUid,
                                                                                                    ),
                                                                                                  );
                                                                                                  FFAppState().removeFromCartItems(similarListItem.id!);
                                                                                                  FFAppState().cartItemsCount = (_model.cartItemsCount?.firstOrNull?.cartItems ?? 0);
                                                                                                  safeSetState(() {});
                                                                                                } else {
                                                                                                  _model.cartItemsCountGuestCart2 = await GuestsWithDataTable().queryRows(
                                                                                                    queryFn: (q) => q.eqOrNull(
                                                                                                      'guest_uid',
                                                                                                      FFAppState().guestUid,
                                                                                                    ),
                                                                                                  );
                                                                                                  FFAppState().removeFromCartItems(similarListItem.id!);
                                                                                                  FFAppState().cartItemsCount = (_model.cartItemsCountGuestCart2?.firstOrNull?.totalItems ?? 0);
                                                                                                  safeSetState(() {});
                                                                                                }

                                                                                                safeSetState(() {});
                                                                                              },
                                                                                              favorite: () async {
                                                                                                FFAppState().removeFromFavorites(similarListItem.id!);
                                                                                                safeSetState(() {});
                                                                                              },
                                                                                              unfavorite: () async {
                                                                                                FFAppState().addToFavorites(similarListItem.id!);
                                                                                                safeSetState(() {});
                                                                                              },
                                                                                              removeWaitlist: () async {
                                                                                                if (loggedIn) {
                                                                                                  await showModalBottomSheet(
                                                                                                    isScrollControlled: true,
                                                                                                    backgroundColor: Colors.transparent,
                                                                                                    enableDrag: false,
                                                                                                    context: context,
                                                                                                    builder: (context) {
                                                                                                      return WebViewAware(
                                                                                                        child: GestureDetector(
                                                                                                          onTap: () {
                                                                                                            FocusScope.of(context).unfocus();
                                                                                                            FocusManager.instance.primaryFocus?.unfocus();
                                                                                                          },
                                                                                                          child: Padding(
                                                                                                            padding: MediaQuery.viewInsetsOf(context),
                                                                                                            child: WarnElementButtonWidget(
                                                                                                              text: 'Вы отслеживаете данный товар',
                                                                                                              buttonTxt: 'Не отслеживать',
                                                                                                              action: () async {
                                                                                                                FFAppState().removeFromWaitlist(similarListItem.id!);
                                                                                                                _model.waitItemGuestCart = await WaitlistTable().queryRows(
                                                                                                                  queryFn: (q) => q
                                                                                                                      .eqOrNull(
                                                                                                                        'user_id',
                                                                                                                        currentUserUid,
                                                                                                                      )
                                                                                                                      .eqOrNull(
                                                                                                                        'product_id',
                                                                                                                        similarListItem.id,
                                                                                                                      ),
                                                                                                                );
                                                                                                                await WaitlistTable().delete(
                                                                                                                  matchingRows: (rows) => rows.eqOrNull(
                                                                                                                    'id',
                                                                                                                    _model.waitItemGuestCart?.firstOrNull?.id,
                                                                                                                  ),
                                                                                                                );
                                                                                                                await showModalBottomSheet(
                                                                                                                  isScrollControlled: true,
                                                                                                                  backgroundColor: Colors.transparent,
                                                                                                                  enableDrag: false,
                                                                                                                  context: context,
                                                                                                                  builder: (context) {
                                                                                                                    return WebViewAware(
                                                                                                                      child: GestureDetector(
                                                                                                                        onTap: () {
                                                                                                                          FocusScope.of(context).unfocus();
                                                                                                                          FocusManager.instance.primaryFocus?.unfocus();
                                                                                                                        },
                                                                                                                        child: Padding(
                                                                                                                          padding: MediaQuery.viewInsetsOf(context),
                                                                                                                          child: SucElementWidget(
                                                                                                                            text: 'Вы больше не отслеживаете товар.',
                                                                                                                          ),
                                                                                                                        ),
                                                                                                                      ),
                                                                                                                    );
                                                                                                                  },
                                                                                                                ).then((value) => safeSetState(() {}));

                                                                                                                Navigator.pop(context);
                                                                                                              },
                                                                                                            ),
                                                                                                          ),
                                                                                                        ),
                                                                                                      );
                                                                                                    },
                                                                                                  ).then((value) => safeSetState(() {}));
                                                                                                } else {
                                                                                                  await showModalBottomSheet(
                                                                                                    isScrollControlled: true,
                                                                                                    backgroundColor: Colors.transparent,
                                                                                                    enableDrag: false,
                                                                                                    context: context,
                                                                                                    builder: (context) {
                                                                                                      return WebViewAware(
                                                                                                        child: GestureDetector(
                                                                                                          onTap: () {
                                                                                                            FocusScope.of(context).unfocus();
                                                                                                            FocusManager.instance.primaryFocus?.unfocus();
                                                                                                          },
                                                                                                          child: Padding(
                                                                                                            padding: MediaQuery.viewInsetsOf(context),
                                                                                                            child: WarnElementButtonWidget(
                                                                                                              text: 'Войдите, чтобы отслеживать товар.',
                                                                                                              buttonTxt: 'Войти',
                                                                                                              action: () async {
                                                                                                                context.pushNamed(LoginWidget.routeName);
                                                                                                              },
                                                                                                            ),
                                                                                                          ),
                                                                                                        ),
                                                                                                      );
                                                                                                    },
                                                                                                  ).then((value) => safeSetState(() {}));
                                                                                                }

                                                                                                safeSetState(() {});
                                                                                              },
                                                                                              addWaitlist: () async {
                                                                                                if (loggedIn) {
                                                                                                  await showModalBottomSheet(
                                                                                                    isScrollControlled: true,
                                                                                                    backgroundColor: Colors.transparent,
                                                                                                    enableDrag: false,
                                                                                                    context: context,
                                                                                                    builder: (context) {
                                                                                                      return WebViewAware(
                                                                                                        child: GestureDetector(
                                                                                                          onTap: () {
                                                                                                            FocusScope.of(context).unfocus();
                                                                                                            FocusManager.instance.primaryFocus?.unfocus();
                                                                                                          },
                                                                                                          child: Padding(
                                                                                                            padding: MediaQuery.viewInsetsOf(context),
                                                                                                            child: WarnElementButtonWidget(
                                                                                                              text: 'Товар не в наличии. Следить за поступлением?',
                                                                                                              buttonTxt: 'Следить',
                                                                                                              action: () async {
                                                                                                                FFAppState().addToWaitlist(similarListItem.id!);
                                                                                                                safeSetState(() {});
                                                                                                                await WaitlistTable().insert({
                                                                                                                  'product_id': similarListItem.id,
                                                                                                                  'user_id': currentUserUid,
                                                                                                                });
                                                                                                                await showModalBottomSheet(
                                                                                                                  isScrollControlled: true,
                                                                                                                  backgroundColor: Colors.transparent,
                                                                                                                  enableDrag: false,
                                                                                                                  context: context,
                                                                                                                  builder: (context) {
                                                                                                                    return WebViewAware(
                                                                                                                      child: GestureDetector(
                                                                                                                        onTap: () {
                                                                                                                          FocusScope.of(context).unfocus();
                                                                                                                          FocusManager.instance.primaryFocus?.unfocus();
                                                                                                                        },
                                                                                                                        child: Padding(
                                                                                                                          padding: MediaQuery.viewInsetsOf(context),
                                                                                                                          child: SucElementWidget(
                                                                                                                            text: 'Вы получите уведомление о поступлении товара.',
                                                                                                                          ),
                                                                                                                        ),
                                                                                                                      ),
                                                                                                                    );
                                                                                                                  },
                                                                                                                ).then((value) => safeSetState(() {}));

                                                                                                                Navigator.pop(context);
                                                                                                              },
                                                                                                            ),
                                                                                                          ),
                                                                                                        ),
                                                                                                      );
                                                                                                    },
                                                                                                  ).then((value) => safeSetState(() {}));
                                                                                                } else {
                                                                                                  await showModalBottomSheet(
                                                                                                    isScrollControlled: true,
                                                                                                    backgroundColor: Colors.transparent,
                                                                                                    enableDrag: false,
                                                                                                    context: context,
                                                                                                    builder: (context) {
                                                                                                      return WebViewAware(
                                                                                                        child: GestureDetector(
                                                                                                          onTap: () {
                                                                                                            FocusScope.of(context).unfocus();
                                                                                                            FocusManager.instance.primaryFocus?.unfocus();
                                                                                                          },
                                                                                                          child: Padding(
                                                                                                            padding: MediaQuery.viewInsetsOf(context),
                                                                                                            child: WarnElementButtonWidget(
                                                                                                              text: 'Войдите, чтобы отслеживать товар.',
                                                                                                              buttonTxt: 'Войти',
                                                                                                              action: () async {
                                                                                                                context.pushNamed(LoginWidget.routeName);
                                                                                                              },
                                                                                                            ),
                                                                                                          ),
                                                                                                        ),
                                                                                                      );
                                                                                                    },
                                                                                                  ).then((value) => safeSetState(() {}));
                                                                                                }
                                                                                              },
                                                                                            );
                                                                                          },
                                                                                        );
                                                                                      },
                                                                                    ),
                                                                                  );
                                                                                },
                                                                              ),
                                                                            );
                                                                          },
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  ),
                                                                ].addToEnd(
                                                                    SizedBox(
                                                                        height:
                                                                            50.0)),
                                                              ),
                                                            );
                                                          } else {
                                                            return Column(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              children: [
                                                                wrapWithModel(
                                                                  model: _model
                                                                      .emptyStateBernModel2,
                                                                  updateCallback: () =>
                                                                      safeSetState(
                                                                          () {}),
                                                                  child:
                                                                      EmptyStateBernWidget(
                                                                    title:
                                                                        'Корзина пуста и ждёт своего часа',
                                                                    body:
                                                                        'Пока здесь пусто, но одно прикосновение и она наполнится маленькими чудесами',
                                                                  ),
                                                                ),
                                                                Align(
                                                                  alignment:
                                                                      AlignmentDirectional(
                                                                          -1.0,
                                                                          0.0),
                                                                  child:
                                                                      Padding(
                                                                    padding: EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            0.0,
                                                                            0.0,
                                                                            0.0,
                                                                            20.0),
                                                                    child: Text(
                                                                      'ВАС МОЖЕТ ЗАИНТЕРЕСОВАТЬ',
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .override(
                                                                            fontFamily:
                                                                                FlutterFlowTheme.of(context).bodyMediumFamily,
                                                                            fontSize:
                                                                                12.0,
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FontWeight.w500,
                                                                            useGoogleFonts:
                                                                                !FlutterFlowTheme.of(context).bodyMediumIsCustom,
                                                                          ),
                                                                    ),
                                                                  ),
                                                                ),
                                                                FutureBuilder<
                                                                    List<
                                                                        UsersWithOrdersRow>>(
                                                                  future: UsersWithOrdersTable()
                                                                      .querySingleRow(
                                                                    queryFn: (q) =>
                                                                        q.eqOrNull(
                                                                      'firebase_uid',
                                                                      currentUserUid,
                                                                    ),
                                                                  ),
                                                                  builder: (context,
                                                                      snapshot) {
                                                                    // Customize what your widget looks like when it's loading.
                                                                    if (snapshot.hasError) {
                                                                      return const AppErrorView();
                                                                    }
                                                                    if (!snapshot
                                                                        .hasData) {
                                                                      return Center(
                                                                        child:
                                                                            SizedBox(
                                                                          width:
                                                                              10.0,
                                                                          height:
                                                                              10.0,
                                                                          child:
                                                                              CircularProgressIndicator(
                                                                            valueColor:
                                                                                AlwaysStoppedAnimation<Color>(
                                                                              Color(0xFFCD8882),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      );
                                                                    }
                                                                    return Container(
                                                                      decoration:
                                                                          BoxDecoration(),
                                                                      child: FutureBuilder<
                                                                          List<
                                                                              ConstantsRow>>(
                                                                        future:
                                                                            AppQueryCache.instance.getOrFetch('constants_single', () => ConstantsTable().querySingleRow(
                                                                          queryFn: (q) =>
                                                                              q,
                                                                        )),
                                                                        builder:
                                                                            (context,
                                                                                snapshot) {
                                                                          // Customize what your widget looks like when it's loading.
                                                                          if (snapshot.hasError) {
                                                                            return const AppErrorView();
                                                                          }
                                                                          if (!snapshot
                                                                              .hasData) {
                                                                            return Center(
                                                                              child: SizedBox(
                                                                                width: 10.0,
                                                                                height: 10.0,
                                                                                child: CircularProgressIndicator(
                                                                                  valueColor: AlwaysStoppedAnimation<Color>(
                                                                                    Color(0xFFCD8882),
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                            );
                                                                          }
                                                                          List<ConstantsRow>
                                                                              containerConstantsRowList =
                                                                              snapshot.data!;

                                                                          final containerConstantsRow = containerConstantsRowList.isNotEmpty
                                                                              ? containerConstantsRowList.first
                                                                              : null;

                                                                          return Container(
                                                                            width:
                                                                                MediaQuery.sizeOf(context).width * 1.0,
                                                                            height:
                                                                                280.0,
                                                                            decoration:
                                                                                BoxDecoration(
                                                                              color: FlutterFlowTheme.of(context).primaryBackground,
                                                                            ),
                                                                            child:
                                                                                FutureBuilder<List<ProductsWithDetailsRow>>(
                                                                              future: AppQueryCache.instance.getOrFetch(
                                                                                'products_active_created',
                                                                                () => ProductsWithDetailsTable().queryRows(
                                                                                  queryFn: (q) => q
                                                                                      .eqOrNull(
                                                                                        'status',
                                                                                        ProductStatus.active.name,
                                                                                      )
                                                                                      .order('created_at'),
                                                                                ),
                                                                                ttl: const Duration(minutes: 2),
                                                                              ),
                                                                              builder: (context, snapshot) {
                                                                                // Customize what your widget looks like when it's loading.
                                                                                if (snapshot.hasError) {
                                                                                  return const AppErrorView();
                                                                                }
                                                                                if (snapshot.hasError) {
                                                                                  return const AppErrorView();
                                                                                }
                                                                                if (!snapshot.hasData) {
                                                                                  return Center(
                                                                                    child: SizedBox(
                                                                                      width: 10.0,
                                                                                      height: 10.0,
                                                                                      child: CircularProgressIndicator(
                                                                                        valueColor: AlwaysStoppedAnimation<Color>(
                                                                                          Color(0xFFCD8882),
                                                                                        ),
                                                                                      ),
                                                                                    ),
                                                                                  );
                                                                                }
                                                                                List<ProductsWithDetailsRow> listViewProductsWithDetailsRowList = snapshot.data!;

                                                                                return ListView.separated(
                                                                                  padding: EdgeInsets.zero,
                                                                                  scrollDirection: Axis.horizontal,
                                                                                  itemCount: listViewProductsWithDetailsRowList.length,
                                                                                  separatorBuilder: (_, __) => SizedBox(width: 10.0),
                                                                                  itemBuilder: (context, listViewIndex) {
                                                                                    final listViewProductsWithDetailsRow = listViewProductsWithDetailsRowList[listViewIndex];
                                                                                    return ProductComponentWidget(
                                                                                      key: Key('Keyr1b_${listViewIndex}_of_${listViewProductsWithDetailsRowList.length}'),
                                                                                      currencyRate: currencyRateCurrencyRatesRow!.rate,
                                                                                      productRow: listViewProductsWithDetailsRow,
                                                                                      cartItemsRows: cartItemsCartItemsDetailsRowList,
                                                                                      addToCart: () async {
                                                                                        if (loggedIn) {
                                                                                          if (listViewProductsWithDetailsRow.countInStock! > 0) {
                                                                                            _model.newItemEmptyCart = await CartItemsTable().insert({
                                                                                              'name': listViewProductsWithDetailsRow.name,
                                                                                              'count': 1,
                                                                                              'user_id': currentUserUid,
                                                                                              'weight': listViewProductsWithDetailsRow.weight,
                                                                                              'product_id': listViewProductsWithDetailsRow.id,
                                                                                              'color': '${listViewProductsWithDetailsRow.subcategoryName} ${listViewProductsWithDetailsRow.color}',
                                                                                              'cover': listViewProductsWithDetailsRow.photo,
                                                                                              'price_full': listViewProductsWithDetailsRow.priceBel,
                                                                                            });
                                                                                            if (valueOrDefault(currentUserDocument?.countryIso, '') == 'RU') {
                                                                                              await CartItemsTable().update(
                                                                                                data: {
                                                                                                  'price_cur': functions.getRoublePrice(listViewProductsWithDetailsRow.discountPrice!, containerConstantsRow?.bynRubRate).toDouble(),
                                                                                                  'sum_position_cur': functions.getRoublePrice(listViewProductsWithDetailsRow.discountPrice!, containerConstantsRow?.bynRubRate).toDouble(),
                                                                                                  'currency_code': 'RUB',
                                                                                                  'price_full_cur': functions.getRoublePrice(listViewProductsWithDetailsRow.priceBel!, containerConstantsRow?.bynRubRate).toDouble(),
                                                                                                  'sum_pos_full_cur': functions.getRoublePrice(listViewProductsWithDetailsRow.priceBel!, containerConstantsRow?.bynRubRate).toDouble(),
                                                                                                },
                                                                                                matchingRows: (rows) => rows.eqOrNull(
                                                                                                  'id',
                                                                                                  _model.newItemEmptyCart?.id,
                                                                                                ),
                                                                                              );
                                                                                            }
                                                                                            safeSetState(() => _model.requestCompleter2 = null);
                                                                                            await _model.waitForRequestCompleted2();
                                                                                            safeSetState(() => _model.requestCompleter1 = null);
                                                                                            await _model.waitForRequestCompleted1();
                                                                                            await Future.delayed(
                                                                                              Duration(
                                                                                                milliseconds: 200,
                                                                                              ),
                                                                                            );
                                                                                            _model.cartItemsCountEmptyCart = await UsersWithOrdersTable().queryRows(
                                                                                              queryFn: (q) => q.eqOrNull(
                                                                                                'firebase_uid',
                                                                                                currentUserUid,
                                                                                              ),
                                                                                            );
                                                                                            FFAppState().addToCartItems(listViewProductsWithDetailsRow.id!);
                                                                                            FFAppState().cartItemsCount = (_model.cartItemsCountEmptyCart?.firstOrNull?.cartItems ?? 0);
                                                                                            safeSetState(() {});
                                                                                            await showModalBottomSheet(
                                                                                              isScrollControlled: true,
                                                                                              backgroundColor: Colors.transparent,
                                                                                              barrierColor: Color(0x80FCFBFB),
                                                                                              enableDrag: false,
                                                                                              context: context,
                                                                                              builder: (context) {
                                                                                                return WebViewAware(
                                                                                                  child: GestureDetector(
                                                                                                    onTap: () {
                                                                                                      FocusScope.of(context).unfocus();
                                                                                                      FocusManager.instance.primaryFocus?.unfocus();
                                                                                                    },
                                                                                                    child: Padding(
                                                                                                      padding: MediaQuery.viewInsetsOf(context),
                                                                                                      child: SucProductInCartWidget(
                                                                                                        cartItem: _model.newItemEmptyCart!,
                                                                                                      ),
                                                                                                    ),
                                                                                                  ),
                                                                                                );
                                                                                              },
                                                                                            ).then((value) => safeSetState(() {}));
                                                                                          }
                                                                                        } else {
                                                                                          _model.newItemGuestEmptyCart = await CartItemsTable().insert({
                                                                                            'name': listViewProductsWithDetailsRow.name,
                                                                                            'count': 1,
                                                                                            'user_id': FFAppState().guestUid,
                                                                                            'weight': listViewProductsWithDetailsRow.weight,
                                                                                            'product_id': listViewProductsWithDetailsRow.id,
                                                                                            'color': '${listViewProductsWithDetailsRow.subcategoryName} ${listViewProductsWithDetailsRow.color}',
                                                                                            'cover': listViewProductsWithDetailsRow.photo,
                                                                                            'price_full': listViewProductsWithDetailsRow.priceBel,
                                                                                          });
                                                                                          if (FFAppState().selectedCountry.isoCode == 'RU') {
                                                                                            await CartItemsTable().update(
                                                                                              data: {
                                                                                                'price_cur': functions.getRoublePrice(listViewProductsWithDetailsRow.discountPrice!, containerConstantsRow?.bynRubRate).toDouble(),
                                                                                                'sum_position_cur': functions.getRoublePrice(listViewProductsWithDetailsRow.discountPrice!, containerConstantsRow?.bynRubRate).toDouble(),
                                                                                                'currency_code': 'RUB',
                                                                                                'price_full_cur': functions.getRoublePrice(listViewProductsWithDetailsRow.priceBel!, containerConstantsRow?.bynRubRate).toDouble(),
                                                                                                'sum_pos_full_cur': functions.getRoublePrice(listViewProductsWithDetailsRow.priceBel!, containerConstantsRow?.bynRubRate).toDouble(),
                                                                                              },
                                                                                              matchingRows: (rows) => rows.eqOrNull(
                                                                                                'id',
                                                                                                _model.newItemGuestEmptyCart?.id,
                                                                                              ),
                                                                                            );
                                                                                          }
                                                                                          safeSetState(() => _model.requestCompleter2 = null);
                                                                                          await _model.waitForRequestCompleted2();
                                                                                          safeSetState(() => _model.requestCompleter1 = null);
                                                                                          await _model.waitForRequestCompleted1();
                                                                                          await Future.delayed(
                                                                                            Duration(
                                                                                              milliseconds: 200,
                                                                                            ),
                                                                                          );
                                                                                          _model.cartItemsCountGuestCartEmpty = await GuestsWithDataTable().queryRows(
                                                                                            queryFn: (q) => q.eqOrNull(
                                                                                              'guest_uid',
                                                                                              FFAppState().guestUid,
                                                                                            ),
                                                                                          );
                                                                                          FFAppState().addToCartItems(listViewProductsWithDetailsRow.id!);
                                                                                          FFAppState().cartItemsCount = (_model.cartItemsCountGuestCartEmpty?.firstOrNull?.totalItems ?? 0);
                                                                                          safeSetState(() {});
                                                                                          await showModalBottomSheet(
                                                                                            isScrollControlled: true,
                                                                                            backgroundColor: Colors.transparent,
                                                                                            barrierColor: Color(0x80FCFBFB),
                                                                                            enableDrag: false,
                                                                                            context: context,
                                                                                            builder: (context) {
                                                                                              return WebViewAware(
                                                                                                child: GestureDetector(
                                                                                                  onTap: () {
                                                                                                    FocusScope.of(context).unfocus();
                                                                                                    FocusManager.instance.primaryFocus?.unfocus();
                                                                                                  },
                                                                                                  child: Padding(
                                                                                                    padding: MediaQuery.viewInsetsOf(context),
                                                                                                    child: SucProductInCartWidget(
                                                                                                      cartItem: _model.newItemGuestEmptyCart!,
                                                                                                    ),
                                                                                                  ),
                                                                                                ),
                                                                                              );
                                                                                            },
                                                                                          ).then((value) => safeSetState(() {}));
                                                                                        }

                                                                                        safeSetState(() {});
                                                                                      },
                                                                                      removeCart: () async {
                                                                                        safeSetState(() => _model.requestCompleter2 = null);
                                                                                        await _model.waitForRequestCompleted2();
                                                                                        safeSetState(() => _model.requestCompleter1 = null);
                                                                                        await _model.waitForRequestCompleted1();
                                                                                        await CartItemsTable().delete(
                                                                                          matchingRows: (rows) => rows.eqOrNull(
                                                                                            'id',
                                                                                            cartItemsCartItemsDetailsRowList.where((e) => e.productId == listViewProductsWithDetailsRow.id).toList().firstOrNull?.id,
                                                                                          ),
                                                                                        );
                                                                                        safeSetState(() => _model.requestCompleter2 = null);
                                                                                        await _model.waitForRequestCompleted2();
                                                                                        safeSetState(() => _model.requestCompleter3 = null);
                                                                                        await _model.waitForRequestCompleted3();
                                                                                        await Future.delayed(
                                                                                          Duration(
                                                                                            milliseconds: 200,
                                                                                          ),
                                                                                        );
                                                                                        if (loggedIn) {
                                                                                          _model.cartItemsCountEmptyStateRemove = await UsersWithOrdersTable().queryRows(
                                                                                            queryFn: (q) => q.eqOrNull(
                                                                                              'firebase_uid',
                                                                                              currentUserUid,
                                                                                            ),
                                                                                          );
                                                                                          FFAppState().removeFromCartItems(listViewProductsWithDetailsRow.id!);
                                                                                          FFAppState().cartItemsCount = (_model.cartItemsCountEmptyStateRemove?.firstOrNull?.cartItems ?? 0);
                                                                                          safeSetState(() {});
                                                                                        } else {
                                                                                          _model.cartItemsCountGuestCartEmptyRemove = await GuestsWithDataTable().queryRows(
                                                                                            queryFn: (q) => q.eqOrNull(
                                                                                              'guest_uid',
                                                                                              FFAppState().guestUid,
                                                                                            ),
                                                                                          );
                                                                                          FFAppState().removeFromCartItems(listViewProductsWithDetailsRow.id!);
                                                                                          FFAppState().cartItemsCount = (_model.cartItemsCountGuestCartEmptyRemove?.firstOrNull?.totalItems ?? 0);
                                                                                          safeSetState(() {});
                                                                                        }

                                                                                        safeSetState(() {});
                                                                                      },
                                                                                      favorite: () async {
                                                                                        FFAppState().removeFromFavorites(listViewProductsWithDetailsRow.id!);
                                                                                        safeSetState(() {});
                                                                                      },
                                                                                      unfavorite: () async {
                                                                                        FFAppState().addToFavorites(listViewProductsWithDetailsRow.id!);
                                                                                        safeSetState(() {});
                                                                                      },
                                                                                      removeWaitlist: () async {
                                                                                        if (loggedIn) {
                                                                                          await showModalBottomSheet(
                                                                                            isScrollControlled: true,
                                                                                            backgroundColor: Colors.transparent,
                                                                                            enableDrag: false,
                                                                                            context: context,
                                                                                            builder: (context) {
                                                                                              return WebViewAware(
                                                                                                child: GestureDetector(
                                                                                                  onTap: () {
                                                                                                    FocusScope.of(context).unfocus();
                                                                                                    FocusManager.instance.primaryFocus?.unfocus();
                                                                                                  },
                                                                                                  child: Padding(
                                                                                                    padding: MediaQuery.viewInsetsOf(context),
                                                                                                    child: WarnElementButtonWidget(
                                                                                                      text: 'Вы отслеживаете данный товар',
                                                                                                      buttonTxt: 'Не отслеживать',
                                                                                                      action: () async {
                                                                                                        FFAppState().removeFromWaitlist(listViewProductsWithDetailsRow.id!);
                                                                                                        _model.waitItemEmptyCart = await WaitlistTable().queryRows(
                                                                                                          queryFn: (q) => q
                                                                                                              .eqOrNull(
                                                                                                                'user_id',
                                                                                                                currentUserUid,
                                                                                                              )
                                                                                                              .eqOrNull(
                                                                                                                'product_id',
                                                                                                                listViewProductsWithDetailsRow.id,
                                                                                                              ),
                                                                                                        );
                                                                                                        await WaitlistTable().delete(
                                                                                                          matchingRows: (rows) => rows.eqOrNull(
                                                                                                            'id',
                                                                                                            _model.waitItemEmptyCart?.firstOrNull?.id,
                                                                                                          ),
                                                                                                        );
                                                                                                        await showModalBottomSheet(
                                                                                                          isScrollControlled: true,
                                                                                                          backgroundColor: Colors.transparent,
                                                                                                          enableDrag: false,
                                                                                                          context: context,
                                                                                                          builder: (context) {
                                                                                                            return WebViewAware(
                                                                                                              child: GestureDetector(
                                                                                                                onTap: () {
                                                                                                                  FocusScope.of(context).unfocus();
                                                                                                                  FocusManager.instance.primaryFocus?.unfocus();
                                                                                                                },
                                                                                                                child: Padding(
                                                                                                                  padding: MediaQuery.viewInsetsOf(context),
                                                                                                                  child: SucElementWidget(
                                                                                                                    text: 'Вы больше не отслеживаете товар.',
                                                                                                                  ),
                                                                                                                ),
                                                                                                              ),
                                                                                                            );
                                                                                                          },
                                                                                                        ).then((value) => safeSetState(() {}));

                                                                                                        Navigator.pop(context);
                                                                                                      },
                                                                                                    ),
                                                                                                  ),
                                                                                                ),
                                                                                              );
                                                                                            },
                                                                                          ).then((value) => safeSetState(() {}));
                                                                                        } else {
                                                                                          await showModalBottomSheet(
                                                                                            isScrollControlled: true,
                                                                                            backgroundColor: Colors.transparent,
                                                                                            enableDrag: false,
                                                                                            context: context,
                                                                                            builder: (context) {
                                                                                              return WebViewAware(
                                                                                                child: GestureDetector(
                                                                                                  onTap: () {
                                                                                                    FocusScope.of(context).unfocus();
                                                                                                    FocusManager.instance.primaryFocus?.unfocus();
                                                                                                  },
                                                                                                  child: Padding(
                                                                                                    padding: MediaQuery.viewInsetsOf(context),
                                                                                                    child: WarnElementButtonWidget(
                                                                                                      text: 'Войдите, чтобы отслеживать товар.',
                                                                                                      buttonTxt: 'Войти',
                                                                                                      action: () async {
                                                                                                        context.pushNamed(LoginWidget.routeName);
                                                                                                      },
                                                                                                    ),
                                                                                                  ),
                                                                                                ),
                                                                                              );
                                                                                            },
                                                                                          ).then((value) => safeSetState(() {}));
                                                                                        }

                                                                                        safeSetState(() {});
                                                                                      },
                                                                                      addWaitlist: () async {
                                                                                        if (loggedIn) {
                                                                                          await showModalBottomSheet(
                                                                                            isScrollControlled: true,
                                                                                            backgroundColor: Colors.transparent,
                                                                                            enableDrag: false,
                                                                                            context: context,
                                                                                            builder: (context) {
                                                                                              return WebViewAware(
                                                                                                child: GestureDetector(
                                                                                                  onTap: () {
                                                                                                    FocusScope.of(context).unfocus();
                                                                                                    FocusManager.instance.primaryFocus?.unfocus();
                                                                                                  },
                                                                                                  child: Padding(
                                                                                                    padding: MediaQuery.viewInsetsOf(context),
                                                                                                    child: WarnElementButtonWidget(
                                                                                                      text: 'Товар не в наличии. Следить за поступлением?',
                                                                                                      buttonTxt: 'Следить',
                                                                                                      action: () async {
                                                                                                        FFAppState().addToWaitlist(listViewProductsWithDetailsRow.id!);
                                                                                                        safeSetState(() {});
                                                                                                        await WaitlistTable().insert({
                                                                                                          'product_id': listViewProductsWithDetailsRow.id,
                                                                                                          'user_id': currentUserUid,
                                                                                                        });
                                                                                                        await showModalBottomSheet(
                                                                                                          isScrollControlled: true,
                                                                                                          backgroundColor: Colors.transparent,
                                                                                                          enableDrag: false,
                                                                                                          context: context,
                                                                                                          builder: (context) {
                                                                                                            return WebViewAware(
                                                                                                              child: GestureDetector(
                                                                                                                onTap: () {
                                                                                                                  FocusScope.of(context).unfocus();
                                                                                                                  FocusManager.instance.primaryFocus?.unfocus();
                                                                                                                },
                                                                                                                child: Padding(
                                                                                                                  padding: MediaQuery.viewInsetsOf(context),
                                                                                                                  child: SucElementWidget(
                                                                                                                    text: 'Вы получите уведомление о поступлении товара.',
                                                                                                                  ),
                                                                                                                ),
                                                                                                              ),
                                                                                                            );
                                                                                                          },
                                                                                                        ).then((value) => safeSetState(() {}));

                                                                                                        Navigator.pop(context);
                                                                                                      },
                                                                                                    ),
                                                                                                  ),
                                                                                                ),
                                                                                              );
                                                                                            },
                                                                                          ).then((value) => safeSetState(() {}));
                                                                                        } else {
                                                                                          await showModalBottomSheet(
                                                                                            isScrollControlled: true,
                                                                                            backgroundColor: Colors.transparent,
                                                                                            enableDrag: false,
                                                                                            context: context,
                                                                                            builder: (context) {
                                                                                              return WebViewAware(
                                                                                                child: GestureDetector(
                                                                                                  onTap: () {
                                                                                                    FocusScope.of(context).unfocus();
                                                                                                    FocusManager.instance.primaryFocus?.unfocus();
                                                                                                  },
                                                                                                  child: Padding(
                                                                                                    padding: MediaQuery.viewInsetsOf(context),
                                                                                                    child: WarnElementButtonWidget(
                                                                                                      text: 'Войдите, чтобы отслеживать товар.',
                                                                                                      buttonTxt: 'Войти',
                                                                                                      action: () async {
                                                                                                        context.pushNamed(LoginWidget.routeName);
                                                                                                      },
                                                                                                    ),
                                                                                                  ),
                                                                                                ),
                                                                                              );
                                                                                            },
                                                                                          ).then((value) => safeSetState(() {}));
                                                                                        }
                                                                                      },
                                                                                    );
                                                                                  },
                                                                                );
                                                                              },
                                                                            ),
                                                                          );
                                                                        },
                                                                      ),
                                                                    );
                                                                  },
                                                                ),
                                                              ],
                                                            );
                                                          }
                                                        },
                                                      ),
                                                    );
                                                  }
                                                },
                                              ),
                                            );
                                          },
                                        ),
                                      ].divide(SizedBox(height: 14.0)),
                                    ),
                                  ),
                                );
                              },
                            ),
                          );
                        },
                      ),
                    );
                  },
                ),
                Container(
                  height: MediaQuery.sizeOf(context).height * 0.075,
                  decoration: BoxDecoration(),
                  child: wrapWithModel(
                    model: _model.navBarModel,
                    updateCallback: () => safeSetState(() {}),
                    child: NavBarWidget(
                      index: 4,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
