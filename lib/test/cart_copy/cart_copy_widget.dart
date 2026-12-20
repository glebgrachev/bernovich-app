import '/auth/firebase_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/schema/enums/enums.dart';
import '/backend/schema/structs/index.dart';
import '/backend/supabase/supabase.dart';
import '/components/cart_item/cart_item_widget.dart';
import '/components/empty_state_simple/empty_state_simple_widget.dart';
import '/components/nav_bar/nav_bar_widget.dart';
import '/components/product_component/product_component_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/success/suc_element/suc_element_widget.dart';
import '/success/suc_product_in_cart/suc_product_in_cart_widget.dart';
import '/success/suc_product_in_favorite/suc_product_in_favorite_widget.dart';
import '/warning/warn_delete_product_in_cart/warn_delete_product_in_cart_widget.dart';
import '/warning/warn_element_button/warn_element_button_widget.dart';
import 'dart:async';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'cart_copy_model.dart';
export 'cart_copy_model.dart';

class CartCopyWidget extends StatefulWidget {
  const CartCopyWidget({
    super.key,
    bool? isFavorite,
  }) : this.isFavorite = isFavorite ?? false;

  final bool isFavorite;

  static String routeName = 'CartCopy';
  static String routePath = '/cartCopy';

  @override
  State<CartCopyWidget> createState() => _CartCopyWidgetState();
}

class _CartCopyWidgetState extends State<CartCopyWidget> {
  late CartCopyModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();
  late StreamSubscription<bool> _keyboardVisibilitySubscription;
  bool _isKeyboardVisible = false;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CartCopyModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.isFavorite = widget.isFavorite;
      safeSetState(() {});
    });

    if (!isWeb) {
      _keyboardVisibilitySubscription =
          KeyboardVisibilityController().onChange.listen((bool visible) {
        safeSetState(() {
          _isKeyboardVisible = visible;
        });
      });
    }

    _model.switchIskraValue = false;
  }

  @override
  void dispose() {
    _model.dispose();

    if (!isWeb) {
      _keyboardVisibilitySubscription.cancel();
    }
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
          body: SafeArea(
            top: true,
            child: Stack(
              children: [
                FutureBuilder<List<CartItemsDetailsRow>>(
                  future: (_model.requestCompleter1 ??=
                          Completer<List<CartItemsDetailsRow>>()
                            ..complete(CartItemsDetailsTable().queryRows(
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
                    if (!snapshot.hasData) {
                      return Center(
                        child: SizedBox(
                          width: 10.0,
                          height: 10.0,
                          child: CircularProgressIndicator(
                            valueColor: AlwaysStoppedAnimation<Color>(
                              Color(0x00F9CAC6),
                            ),
                          ),
                        ),
                      );
                    }
                    List<CartItemsDetailsRow> cartItemsCartItemsDetailsRowList =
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
                              width: MediaQuery.sizeOf(context).width * 1.0,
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
                                      splashColor: Colors.transparent,
                                      focusColor: Colors.transparent,
                                      hoverColor: Colors.transparent,
                                      highlightColor: Colors.transparent,
                                      onTap: () async {
                                        _model.isFavorite = false;
                                        safeSetState(() {});
                                      },
                                      child: Container(
                                        width: 100.0,
                                        decoration: BoxDecoration(),
                                        child: Padding(
                                          padding: EdgeInsets.all(6.0),
                                          child: Text(
                                            'Корзина (${FFAppState().cartItemsCount.toString()})',
                                            textAlign: TextAlign.center,
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  fontFamily:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMediumFamily,
                                                  color:
                                                      _model.isFavorite == false
                                                          ? FlutterFlowTheme.of(
                                                                  context)
                                                              .accent1
                                                          : FlutterFlowTheme.of(
                                                                  context)
                                                              .primaryText,
                                                  letterSpacing: 0.0,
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
                                      splashColor: Colors.transparent,
                                      focusColor: Colors.transparent,
                                      hoverColor: Colors.transparent,
                                      highlightColor: Colors.transparent,
                                      onTap: () async {
                                        _model.isFavorite = true;
                                        safeSetState(() {});
                                      },
                                      child: Container(
                                        width: 100.0,
                                        decoration: BoxDecoration(),
                                        child: Padding(
                                          padding: EdgeInsets.all(6.0),
                                          child: Text(
                                            'Избранное (${valueOrDefault<String>(
                                              FFAppState()
                                                  .favorites
                                                  .length
                                                  .toString(),
                                              '0',
                                            )})',
                                            textAlign: TextAlign.center,
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  fontFamily:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMediumFamily,
                                                  color:
                                                      _model.isFavorite == true
                                                          ? FlutterFlowTheme.of(
                                                                  context)
                                                              .accent1
                                                          : FlutterFlowTheme.of(
                                                                  context)
                                                              .primaryText,
                                                  letterSpacing: 0.0,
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
                              width: MediaQuery.sizeOf(context).width * 1.0,
                              height: 1.0,
                              decoration: BoxDecoration(
                                color:
                                    FlutterFlowTheme.of(context).secondaryText,
                              ),
                            ),
                            FutureBuilder<List<CurrencyRatesRow>>(
                              future: CurrencyRatesTable().querySingleRow(
                                queryFn: (q) => q,
                              ),
                              builder: (context, snapshot) {
                                // Customize what your widget looks like when it's loading.
                                if (!snapshot.hasData) {
                                  return Center(
                                    child: SizedBox(
                                      width: 10.0,
                                      height: 10.0,
                                      child: CircularProgressIndicator(
                                        valueColor:
                                            AlwaysStoppedAnimation<Color>(
                                          Color(0x00F9CAC6),
                                        ),
                                      ),
                                    ),
                                  );
                                }
                                List<CurrencyRatesRow>
                                    currencyRateCurrencyRatesRowList =
                                    snapshot.data!;

                                final currencyRateCurrencyRatesRow =
                                    currencyRateCurrencyRatesRowList.isNotEmpty
                                        ? currencyRateCurrencyRatesRowList.first
                                        : null;

                                return Container(
                                  width: MediaQuery.sizeOf(context).width * 1.0,
                                  height:
                                      MediaQuery.sizeOf(context).height * 0.733,
                                  decoration: BoxDecoration(),
                                  child: Builder(
                                    builder: (context) {
                                      if (_model.isFavorite) {
                                        return Builder(
                                          builder: (context) {
                                            final favorites =
                                                FFAppState().favorites.toList();
                                            if (favorites.isEmpty) {
                                              return EmptyStateSimpleWidget(
                                                icon: Icon(
                                                  Icons.favorite_border_sharp,
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .secondaryText,
                                                  size: 100.0,
                                                ),
                                                title: 'В избранном пусто',
                                                body:
                                                    'Добавьте ваш первый товар',
                                              );
                                            }

                                            return GridView.builder(
                                              padding: EdgeInsets.fromLTRB(
                                                0,
                                                0,
                                                0,
                                                70.0,
                                              ),
                                              gridDelegate:
                                                  SliverGridDelegateWithFixedCrossAxisCount(
                                                crossAxisCount: 2,
                                                crossAxisSpacing: 10.0,
                                                mainAxisSpacing: 30.0,
                                                childAspectRatio: 0.6,
                                              ),
                                              scrollDirection: Axis.vertical,
                                              itemCount: favorites.length,
                                              itemBuilder:
                                                  (context, favoritesIndex) {
                                                final favoritesItem =
                                                    favorites[favoritesIndex];
                                                return FutureBuilder<
                                                    List<
                                                        ProductsWithDetailsRow>>(
                                                  future:
                                                      ProductsWithDetailsTable()
                                                          .querySingleRow(
                                                    queryFn: (q) => q.eqOrNull(
                                                      'id',
                                                      favoritesItem,
                                                    ),
                                                  ),
                                                  builder: (context, snapshot) {
                                                    // Customize what your widget looks like when it's loading.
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
                                                              Color(0x00F9CAC6),
                                                            ),
                                                          ),
                                                        ),
                                                      );
                                                    }
                                                    List<ProductsWithDetailsRow>
                                                        productComponentProductsWithDetailsRowList =
                                                        snapshot.data!;

                                                    final productComponentProductsWithDetailsRow =
                                                        productComponentProductsWithDetailsRowList
                                                                .isNotEmpty
                                                            ? productComponentProductsWithDetailsRowList
                                                                .first
                                                            : null;

                                                    return ProductComponentWidget(
                                                      key: Key(
                                                          'Keyvfu_${favoritesIndex}_of_${favorites.length}'),
                                                      productRow:
                                                          productComponentProductsWithDetailsRow!,
                                                      cartItemsRows:
                                                          cartItemsCartItemsDetailsRowList,
                                                      currencyRate:
                                                          currencyRateCurrencyRatesRow!
                                                              .rate,
                                                      addToCart: () async {
                                                        if (loggedIn) {
                                                          if (productComponentProductsWithDetailsRow
                                                                  .countInStock! >
                                                              0) {
                                                            _model.newItemFavorites =
                                                                await CartItemsTable()
                                                                    .insert({
                                                              'name':
                                                                  productComponentProductsWithDetailsRow
                                                                      .name,
                                                              'count': 1,
                                                              'user_id':
                                                                  currentUserUid,
                                                              'weight':
                                                                  productComponentProductsWithDetailsRow
                                                                      .weight,
                                                              'product_id':
                                                                  productComponentProductsWithDetailsRow
                                                                      .id,
                                                              'color':
                                                                  productComponentProductsWithDetailsRow
                                                                      .color,
                                                              'cover':
                                                                  productComponentProductsWithDetailsRow
                                                                      .photo,
                                                              'price_full': 1.0,
                                                            });
                                                            if (valueOrDefault(
                                                                    currentUserDocument
                                                                        ?.countryIso,
                                                                    '') ==
                                                                'RU') {
                                                              await CartItemsTable()
                                                                  .update(
                                                                data: {
                                                                  'price_cur': functions
                                                                      .getRoublePrice(
                                                                          productComponentProductsWithDetailsRow
                                                                              .discountPrice!,
                                                                          currencyRateCurrencyRatesRow
                                                                              .rate)
                                                                      .toDouble(),
                                                                  'sum_position_cur': functions
                                                                      .getRoublePrice(
                                                                          productComponentProductsWithDetailsRow
                                                                              .discountPrice!,
                                                                          currencyRateCurrencyRatesRow
                                                                              .rate)
                                                                      .toDouble(),
                                                                  'currency_code':
                                                                      'RUB',
                                                                  'price_full_cur': functions
                                                                      .getRoublePrice(
                                                                          productComponentProductsWithDetailsRow
                                                                              .priceBel!,
                                                                          currencyRateCurrencyRatesRow
                                                                              .rate)
                                                                      .toDouble(),
                                                                  'sum_pos_full_cur': functions
                                                                      .getRoublePrice(
                                                                          productComponentProductsWithDetailsRow
                                                                              .priceBel!,
                                                                          currencyRateCurrencyRatesRow
                                                                              .rate)
                                                                      .toDouble(),
                                                                },
                                                                matchingRows:
                                                                    (rows) => rows
                                                                        .eqOrNull(
                                                                  'id',
                                                                  _model
                                                                      .newItemFavorites
                                                                      ?.id,
                                                                ),
                                                              );
                                                            }
                                                            safeSetState(() =>
                                                                _model.requestCompleter1 =
                                                                    null);
                                                            await _model
                                                                .waitForRequestCompleted1();
                                                            await Future
                                                                .delayed(
                                                              Duration(
                                                                milliseconds:
                                                                    200,
                                                              ),
                                                            );
                                                            _model.cartItemsCount12 =
                                                                await UsersWithOrdersTable()
                                                                    .queryRows(
                                                              queryFn: (q) =>
                                                                  q.eqOrNull(
                                                                'firebase_uid',
                                                                currentUserUid,
                                                              ),
                                                            );
                                                            FFAppState()
                                                                .addToCartItems(
                                                                    productComponentProductsWithDetailsRow
                                                                        .id!);
                                                            FFAppState()
                                                                    .cartItemsCount =
                                                                _model
                                                                    .cartItemsCount12!
                                                                    .firstOrNull!
                                                                    .chatCount!;
                                                            safeSetState(() {});
                                                            await showModalBottomSheet(
                                                              isScrollControlled:
                                                                  true,
                                                              backgroundColor:
                                                                  Colors
                                                                      .transparent,
                                                              barrierColor: Color(
                                                                  0x80FCFBFB),
                                                              enableDrag: false,
                                                              context: context,
                                                              builder:
                                                                  (context) {
                                                                return WebViewAware(
                                                                  child:
                                                                      GestureDetector(
                                                                    onTap: () {
                                                                      FocusScope.of(
                                                                              context)
                                                                          .unfocus();
                                                                      FocusManager
                                                                          .instance
                                                                          .primaryFocus
                                                                          ?.unfocus();
                                                                    },
                                                                    child:
                                                                        Padding(
                                                                      padding: MediaQuery
                                                                          .viewInsetsOf(
                                                                              context),
                                                                      child:
                                                                          SucProductInCartWidget(
                                                                        cartItem:
                                                                            _model.newItemFavorites!,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                );
                                                              },
                                                            ).then((value) =>
                                                                safeSetState(
                                                                    () {}));
                                                          } else {
                                                            await showModalBottomSheet(
                                                              isScrollControlled:
                                                                  true,
                                                              backgroundColor:
                                                                  Colors
                                                                      .transparent,
                                                              enableDrag: false,
                                                              context: context,
                                                              builder:
                                                                  (context) {
                                                                return WebViewAware(
                                                                  child:
                                                                      GestureDetector(
                                                                    onTap: () {
                                                                      FocusScope.of(
                                                                              context)
                                                                          .unfocus();
                                                                      FocusManager
                                                                          .instance
                                                                          .primaryFocus
                                                                          ?.unfocus();
                                                                    },
                                                                    child:
                                                                        Padding(
                                                                      padding: MediaQuery
                                                                          .viewInsetsOf(
                                                                              context),
                                                                      child:
                                                                          WarnElementButtonWidget(
                                                                        text:
                                                                            'Товар не в наличии. Следить за поступлением',
                                                                        buttonTxt:
                                                                            'Следить',
                                                                        action:
                                                                            () async {
                                                                          if (FFAppState()
                                                                              .waitlist
                                                                              .contains(productComponentProductsWithDetailsRow.id)) {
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
                                                                                        text: 'Вы уже отслеживаете этот товар.',
                                                                                      ),
                                                                                    ),
                                                                                  ),
                                                                                );
                                                                              },
                                                                            ).then((value) =>
                                                                                safeSetState(() {}));
                                                                          } else {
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
                                                                            ).then((value) =>
                                                                                safeSetState(() {}));

                                                                            Navigator.pop(context);
                                                                          }
                                                                        },
                                                                      ),
                                                                    ),
                                                                  ),
                                                                );
                                                              },
                                                            ).then((value) =>
                                                                safeSetState(
                                                                    () {}));
                                                          }
                                                        } else {
                                                          if (productComponentProductsWithDetailsRow
                                                                  .countInStock! >
                                                              0) {
                                                            _model.newItemFavoritesGuest =
                                                                await CartItemsTable()
                                                                    .insert({
                                                              'name':
                                                                  productComponentProductsWithDetailsRow
                                                                      .name,
                                                              'count': 1,
                                                              'price':
                                                                  productComponentProductsWithDetailsRow
                                                                      .discountPrice,
                                                              'sum_position': 1 *
                                                                  (productComponentProductsWithDetailsRow
                                                                      .discountPrice!),
                                                              'user_id':
                                                                  FFAppState()
                                                                      .guestUid,
                                                              'weight':
                                                                  productComponentProductsWithDetailsRow
                                                                      .weight,
                                                              'product_id':
                                                                  productComponentProductsWithDetailsRow
                                                                      .id,
                                                              'color':
                                                                  productComponentProductsWithDetailsRow
                                                                      .color,
                                                              'cover':
                                                                  productComponentProductsWithDetailsRow
                                                                      .photo,
                                                              'price_full':
                                                                  productComponentProductsWithDetailsRow
                                                                      .priceBel,
                                                              'sum_position_full':
                                                                  productComponentProductsWithDetailsRow
                                                                      .priceBel,
                                                            });
                                                            if (valueOrDefault(
                                                                    currentUserDocument
                                                                        ?.countryIso,
                                                                    '') ==
                                                                'RU') {
                                                              await CartItemsTable()
                                                                  .update(
                                                                data: {
                                                                  'price_cur': functions
                                                                      .getRoublePrice(
                                                                          productComponentProductsWithDetailsRow
                                                                              .discountPrice!,
                                                                          currencyRateCurrencyRatesRow
                                                                              .rate)
                                                                      .toDouble(),
                                                                  'sum_position_cur': functions
                                                                      .getRoublePrice(
                                                                          productComponentProductsWithDetailsRow
                                                                              .discountPrice!,
                                                                          currencyRateCurrencyRatesRow
                                                                              .rate)
                                                                      .toDouble(),
                                                                  'currency_code':
                                                                      'RUB',
                                                                  'price_full_cur': functions
                                                                      .getRoublePrice(
                                                                          productComponentProductsWithDetailsRow
                                                                              .priceBel!,
                                                                          currencyRateCurrencyRatesRow
                                                                              .rate)
                                                                      .toDouble(),
                                                                  'sum_pos_full_cur': functions
                                                                      .getRoublePrice(
                                                                          productComponentProductsWithDetailsRow
                                                                              .priceBel!,
                                                                          currencyRateCurrencyRatesRow
                                                                              .rate)
                                                                      .toDouble(),
                                                                },
                                                                matchingRows:
                                                                    (rows) => rows
                                                                        .eqOrNull(
                                                                  'id',
                                                                  _model
                                                                      .newItemFavoritesGuest
                                                                      ?.id,
                                                                ),
                                                              );
                                                            }
                                                            safeSetState(() =>
                                                                _model.requestCompleter1 =
                                                                    null);
                                                            await _model
                                                                .waitForRequestCompleted1();
                                                            await Future
                                                                .delayed(
                                                              Duration(
                                                                milliseconds:
                                                                    200,
                                                              ),
                                                            );
                                                            _model.cartItemsCountGuestFavorite =
                                                                await GuestsWithDataTable()
                                                                    .queryRows(
                                                              queryFn: (q) =>
                                                                  q.eqOrNull(
                                                                'guest_uid',
                                                                FFAppState()
                                                                    .guestUid,
                                                              ),
                                                            );
                                                            FFAppState()
                                                                .addToCartItems(
                                                                    productComponentProductsWithDetailsRow
                                                                        .id!);
                                                            FFAppState()
                                                                    .cartItemsCount =
                                                                _model
                                                                    .cartItemsCountGuestFavorite!
                                                                    .firstOrNull!
                                                                    .totalItems!;
                                                            safeSetState(() {});
                                                            await showModalBottomSheet(
                                                              isScrollControlled:
                                                                  true,
                                                              backgroundColor:
                                                                  Colors
                                                                      .transparent,
                                                              barrierColor: Color(
                                                                  0x80FCFBFB),
                                                              enableDrag: false,
                                                              context: context,
                                                              builder:
                                                                  (context) {
                                                                return WebViewAware(
                                                                  child:
                                                                      GestureDetector(
                                                                    onTap: () {
                                                                      FocusScope.of(
                                                                              context)
                                                                          .unfocus();
                                                                      FocusManager
                                                                          .instance
                                                                          .primaryFocus
                                                                          ?.unfocus();
                                                                    },
                                                                    child:
                                                                        Padding(
                                                                      padding: MediaQuery
                                                                          .viewInsetsOf(
                                                                              context),
                                                                      child:
                                                                          SucProductInCartWidget(
                                                                        cartItem:
                                                                            _model.newItemFavoritesGuest!,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                );
                                                              },
                                                            ).then((value) =>
                                                                safeSetState(
                                                                    () {}));
                                                          } else {
                                                            await showModalBottomSheet(
                                                              isScrollControlled:
                                                                  true,
                                                              backgroundColor:
                                                                  Colors
                                                                      .transparent,
                                                              enableDrag: false,
                                                              context: context,
                                                              builder:
                                                                  (context) {
                                                                return WebViewAware(
                                                                  child:
                                                                      GestureDetector(
                                                                    onTap: () {
                                                                      FocusScope.of(
                                                                              context)
                                                                          .unfocus();
                                                                      FocusManager
                                                                          .instance
                                                                          .primaryFocus
                                                                          ?.unfocus();
                                                                    },
                                                                    child:
                                                                        Padding(
                                                                      padding: MediaQuery
                                                                          .viewInsetsOf(
                                                                              context),
                                                                      child:
                                                                          WarnElementButtonWidget(
                                                                        text:
                                                                            'Войдите, чтобы отслеживать товар',
                                                                        buttonTxt:
                                                                            'Войти',
                                                                        action:
                                                                            () async {
                                                                          context
                                                                              .pushNamed(LoginWidget.routeName);
                                                                        },
                                                                      ),
                                                                    ),
                                                                  ),
                                                                );
                                                              },
                                                            ).then((value) =>
                                                                safeSetState(
                                                                    () {}));
                                                          }
                                                        }

                                                        safeSetState(() {});
                                                      },
                                                      removeCart: () async {
                                                        safeSetState(() => _model
                                                                .requestCompleter1 =
                                                            null);
                                                        await _model
                                                            .waitForRequestCompleted1();
                                                        await CartItemsTable()
                                                            .delete(
                                                          matchingRows:
                                                              (rows) =>
                                                                  rows.eqOrNull(
                                                            'id',
                                                            cartItemsCartItemsDetailsRowList
                                                                .where((e) =>
                                                                    e.productId ==
                                                                    productComponentProductsWithDetailsRow
                                                                        .id)
                                                                .toList()
                                                                .firstOrNull
                                                                ?.id,
                                                          ),
                                                        );
                                                        safeSetState(() => _model
                                                                .requestCompleter1 =
                                                            null);
                                                        await _model
                                                            .waitForRequestCompleted1();
                                                        await Future.delayed(
                                                          Duration(
                                                            milliseconds: 200,
                                                          ),
                                                        );
                                                        _model.cartItemsCount13 =
                                                            await UsersWithOrdersTable()
                                                                .queryRows(
                                                          queryFn: (q) =>
                                                              q.eqOrNull(
                                                            'firebase_uid',
                                                            currentUserUid,
                                                          ),
                                                        );
                                                        FFAppState()
                                                            .removeFromCartItems(
                                                                productComponentProductsWithDetailsRow
                                                                    .id!);
                                                        FFAppState()
                                                                .cartItemsCount =
                                                            _model
                                                                .cartItemsCount13!
                                                                .firstOrNull!
                                                                .chatCount!;
                                                        safeSetState(() {});

                                                        safeSetState(() {});
                                                      },
                                                      favorite: () async {
                                                        FFAppState()
                                                            .removeFromFavorites(
                                                                productComponentProductsWithDetailsRow
                                                                    .id!);
                                                        safeSetState(() {});
                                                      },
                                                      unfavorite: () async {
                                                        FFAppState().addToFavorites(
                                                            productComponentProductsWithDetailsRow
                                                                .id!);
                                                        safeSetState(() {});
                                                      },
                                                      removeWaitlist:
                                                          () async {},
                                                      addWaitlist: () async {},
                                                    );
                                                  },
                                                );
                                              },
                                            );
                                          },
                                        );
                                      } else {
                                        return FutureBuilder<
                                            List<CartSummaryRow>>(
                                          future: (_model.requestCompleter2 ??=
                                                  Completer<
                                                      List<CartSummaryRow>>()
                                                    ..complete(
                                                        CartSummaryTable()
                                                            .querySingleRow(
                                                      queryFn: (q) =>
                                                          q.eqOrNull(
                                                        'user_id',
                                                        loggedIn
                                                            ? currentUserUid
                                                            : FFAppState()
                                                                .guestUid,
                                                      ),
                                                    )))
                                              .future,
                                          builder: (context, snapshot) {
                                            // Customize what your widget looks like when it's loading.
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
                                                      Color(0x00F9CAC6),
                                                    ),
                                                  ),
                                                ),
                                              );
                                            }
                                            List<CartSummaryRow>
                                                cartSummaryCartSummaryRowList =
                                                snapshot.data!;

                                            final cartSummaryCartSummaryRow =
                                                cartSummaryCartSummaryRowList
                                                        .isNotEmpty
                                                    ? cartSummaryCartSummaryRowList
                                                        .first
                                                    : null;

                                            return Container(
                                              width: MediaQuery.sizeOf(context)
                                                      .width *
                                                  1.0,
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(16.0),
                                                border: Border.all(
                                                  color: FlutterFlowTheme.of(
                                                          context)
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
                                                            MainAxisSize.max,
                                                        children: [
                                                          Padding(
                                                            padding:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        0.0,
                                                                        0.0,
                                                                        0.0,
                                                                        12.0),
                                                            child: Builder(
                                                              builder:
                                                                  (context) {
                                                                final cartItems =
                                                                    cartItemsCartItemsDetailsRowList
                                                                        .toList();

                                                                return Column(
                                                                  mainAxisSize:
                                                                      MainAxisSize
                                                                          .max,
                                                                  children: List.generate(
                                                                      cartItems
                                                                          .length,
                                                                      (cartItemsIndex) {
                                                                    final cartItemsItem =
                                                                        cartItems[
                                                                            cartItemsIndex];
                                                                    return CartItemWidget(
                                                                      key: Key(
                                                                          'Keyov0_${cartItemsIndex}_of_${cartItems.length}'),
                                                                      cartItem:
                                                                          cartItemsItem,
                                                                      currencyRating:
                                                                          currencyRateCurrencyRatesRow!
                                                                              .rate,
                                                                      minus:
                                                                          () async {
                                                                        if (cartItemsItem.count! >
                                                                            1) {
                                                                          await CartItemsTable()
                                                                              .update(
                                                                            data: {
                                                                              'count': (cartItemsItem.count!) - 1,
                                                                            },
                                                                            matchingRows: (rows) =>
                                                                                rows.eqOrNull(
                                                                              'id',
                                                                              cartItemsItem.id,
                                                                            ),
                                                                          );
                                                                          safeSetState(() =>
                                                                              _model.requestCompleter1 = null);
                                                                          await _model
                                                                              .waitForRequestCompleted1();
                                                                          safeSetState(() =>
                                                                              _model.requestCompleter2 = null);
                                                                          await _model
                                                                              .waitForRequestCompleted2();
                                                                          await Future
                                                                              .delayed(
                                                                            Duration(
                                                                              milliseconds: 200,
                                                                            ),
                                                                          );
                                                                          _model.cartItemsCount9 =
                                                                              await UsersWithOrdersTable().queryRows(
                                                                            queryFn: (q) =>
                                                                                q.eqOrNull(
                                                                              'firebase_uid',
                                                                              currentUserUid,
                                                                            ),
                                                                          );
                                                                          FFAppState().cartItemsCount = _model
                                                                              .cartItemsCount9!
                                                                              .firstOrNull!
                                                                              .cartItems!;
                                                                          safeSetState(
                                                                              () {});
                                                                        }

                                                                        safeSetState(
                                                                            () {});
                                                                      },
                                                                      plus:
                                                                          () async {
                                                                        if (cartItemsItem.countInStock! >
                                                                            cartItemsItem.count!) {
                                                                          await CartItemsTable()
                                                                              .update(
                                                                            data: {
                                                                              'count': (cartItemsItem.count!) + 1,
                                                                            },
                                                                            matchingRows: (rows) =>
                                                                                rows.eqOrNull(
                                                                              'id',
                                                                              cartItemsItem.id,
                                                                            ),
                                                                          );
                                                                          safeSetState(() =>
                                                                              _model.requestCompleter1 = null);
                                                                          await _model
                                                                              .waitForRequestCompleted1();
                                                                          safeSetState(() =>
                                                                              _model.requestCompleter2 = null);
                                                                          await _model
                                                                              .waitForRequestCompleted2();
                                                                          await Future
                                                                              .delayed(
                                                                            Duration(
                                                                              milliseconds: 200,
                                                                            ),
                                                                          );
                                                                          _model.cartItemsCount10 =
                                                                              await UsersWithOrdersTable().queryRows(
                                                                            queryFn: (q) =>
                                                                                q.eqOrNull(
                                                                              'firebase_uid',
                                                                              currentUserUid,
                                                                            ),
                                                                          );
                                                                          FFAppState().cartItemsCount = _model
                                                                              .cartItemsCount10!
                                                                              .firstOrNull!
                                                                              .cartItems!;
                                                                          safeSetState(
                                                                              () {});
                                                                        } else {
                                                                          await showModalBottomSheet(
                                                                            isScrollControlled:
                                                                                true,
                                                                            backgroundColor:
                                                                                Colors.transparent,
                                                                            enableDrag:
                                                                                false,
                                                                            context:
                                                                                context,
                                                                            builder:
                                                                                (context) {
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
                                                                          ).then((value) =>
                                                                              safeSetState(() {}));
                                                                        }

                                                                        safeSetState(
                                                                            () {});
                                                                      },
                                                                      delete:
                                                                          () async {
                                                                        await showModalBottomSheet(
                                                                          isScrollControlled:
                                                                              true,
                                                                          backgroundColor:
                                                                              Colors.transparent,
                                                                          enableDrag:
                                                                              false,
                                                                          context:
                                                                              context,
                                                                          builder:
                                                                              (context) {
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
                                                                        ).then((value) =>
                                                                            safeSetState(() {}));

                                                                        safeSetState(() =>
                                                                            _model.requestCompleter1 =
                                                                                null);
                                                                        await _model
                                                                            .waitForRequestCompleted1();
                                                                        await Future
                                                                            .delayed(
                                                                          Duration(
                                                                            milliseconds:
                                                                                200,
                                                                          ),
                                                                        );
                                                                        _model.cartItemsCount11 =
                                                                            await UsersWithOrdersTable().queryRows(
                                                                          queryFn: (q) =>
                                                                              q.eqOrNull(
                                                                            'firebase_uid',
                                                                            currentUserUid,
                                                                          ),
                                                                        );
                                                                        FFAppState().cartItemsCount = _model
                                                                            .cartItemsCount11!
                                                                            .firstOrNull!
                                                                            .cartItems!;
                                                                        FFAppState()
                                                                            .removeFromCartItems(cartItemsItem.productId!);
                                                                        safeSetState(
                                                                            () {});

                                                                        safeSetState(
                                                                            () {});
                                                                      },
                                                                      favorite:
                                                                          () async {
                                                                        FFAppState()
                                                                            .removeFromFavorites(cartItemsItem.productId!);
                                                                        safeSetState(
                                                                            () {});
                                                                      },
                                                                      unfavorite:
                                                                          () async {
                                                                        FFAppState()
                                                                            .addToFavorites(cartItemsItem.productId!);
                                                                        safeSetState(
                                                                            () {});
                                                                        await showModalBottomSheet(
                                                                          isScrollControlled:
                                                                              true,
                                                                          backgroundColor:
                                                                              Colors.transparent,
                                                                          enableDrag:
                                                                              false,
                                                                          context:
                                                                              context,
                                                                          builder:
                                                                              (context) {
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
                                                                        ).then((value) =>
                                                                            safeSetState(() {}));
                                                                      },
                                                                    );
                                                                  }).divide(SizedBox(
                                                                      height:
                                                                          12.0)),
                                                                );
                                                              },
                                                            ),
                                                          ),
                                                          if ((valueOrDefault<
                                                                          bool>(
                                                                      currentUserDocument
                                                                          ?.pro,
                                                                      false) ==
                                                                  false) &&
                                                              loggedIn)
                                                            Padding(
                                                              padding:
                                                                  EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          0.0,
                                                                          0.0,
                                                                          0.0,
                                                                          10.0),
                                                              child:
                                                                  AuthUserStreamWidget(
                                                                builder:
                                                                    (context) =>
                                                                        Container(
                                                                  height: 50.0,
                                                                  decoration:
                                                                      BoxDecoration(),
                                                                  child:
                                                                      Builder(
                                                                    builder:
                                                                        (context) {
                                                                      if (FFAppState().selectedPromocode.name !=
                                                                              '') {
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
                                                                            context.pushNamed(SelectPromoWidget.routeName);
                                                                          },
                                                                          child:
                                                                              Container(
                                                                            decoration:
                                                                                BoxDecoration(
                                                                              color: FlutterFlowTheme.of(context).alternate,
                                                                            ),
                                                                            child:
                                                                                Padding(
                                                                              padding: EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 0.0, 0.0),
                                                                              child: Row(
                                                                                mainAxisSize: MainAxisSize.max,
                                                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                                children: [
                                                                                  Flexible(
                                                                                    child: Column(
                                                                                      mainAxisSize: MainAxisSize.max,
                                                                                      mainAxisAlignment: MainAxisAlignment.center,
                                                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                                                      children: [
                                                                                        Text(
                                                                                          'Промокод: ${FFAppState().selectedPromocode.name}',
                                                                                          style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                fontFamily: FlutterFlowTheme.of(context).bodyMediumFamily,
                                                                                                color: FFAppState().deliveryAddress.fullAddress != '' ? FlutterFlowTheme.of(context).primaryText : FlutterFlowTheme.of(context).accent1,
                                                                                                letterSpacing: 0.0,
                                                                                                fontWeight: FontWeight.normal,
                                                                                                useGoogleFonts: !FlutterFlowTheme.of(context).bodyMediumIsCustom,
                                                                                              ),
                                                                                        ),
                                                                                        Text(
                                                                                          'Скидка: ${FFAppState().selectedPromocode.discount.toString()}%',
                                                                                          style: FlutterFlowTheme.of(context).bodySmall.override(
                                                                                                fontFamily: FlutterFlowTheme.of(context).bodySmallFamily,
                                                                                                color: FFAppState().deliveryAddress.fullAddress != '' ? FlutterFlowTheme.of(context).primaryText : FlutterFlowTheme.of(context).accent1,
                                                                                                letterSpacing: 0.0,
                                                                                                fontWeight: FontWeight.normal,
                                                                                                useGoogleFonts: !FlutterFlowTheme.of(context).bodySmallIsCustom,
                                                                                              ),
                                                                                        ),
                                                                                      ].divide(SizedBox(height: 4.0)),
                                                                                    ),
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
                                                                                ].divide(SizedBox(width: 8.0)),
                                                                              ),
                                                                            ),
                                                                          ),
                                                                        );
                                                                      } else {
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
                                                                            context.pushNamed(SelectPromoWidget.routeName);
                                                                          },
                                                                          child:
                                                                              Container(
                                                                            decoration:
                                                                                BoxDecoration(),
                                                                            child:
                                                                                Row(
                                                                              mainAxisSize: MainAxisSize.max,
                                                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                              children: [
                                                                                Text(
                                                                                  'Выберите промокод',
                                                                                  style: FlutterFlowTheme.of(context).bodySmall.override(
                                                                                        fontFamily: FlutterFlowTheme.of(context).bodySmallFamily,
                                                                                        color: FlutterFlowTheme.of(context).accent1,
                                                                                        letterSpacing: 0.0,
                                                                                        fontWeight: FontWeight.w600,
                                                                                        useGoogleFonts: !FlutterFlowTheme.of(context).bodySmallIsCustom,
                                                                                      ),
                                                                                ),
                                                                                FlutterFlowIconButton(
                                                                                  borderRadius: 8.0,
                                                                                  buttonSize: 40.0,
                                                                                  icon: Icon(
                                                                                    Icons.arrow_forward,
                                                                                    color: FlutterFlowTheme.of(context).secondary,
                                                                                    size: 20.0,
                                                                                  ),
                                                                                  onPressed: () async {
                                                                                    context.pushNamed(SelectPromoWidget.routeName);
                                                                                  },
                                                                                ),
                                                                              ].divide(SizedBox(width: 8.0)),
                                                                            ),
                                                                          ),
                                                                        );
                                                                      }
                                                                    },
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                          if ((valueOrDefault<
                                                                          bool>(
                                                                      currentUserDocument
                                                                          ?.pro,
                                                                      false) ==
                                                                  false) &&
                                                              (loggedIn ==
                                                                  true))
                                                            Padding(
                                                              padding:
                                                                  EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          0.0,
                                                                          0.0,
                                                                          0.0,
                                                                          10.0),
                                                              child:
                                                                  AuthUserStreamWidget(
                                                                builder:
                                                                    (context) =>
                                                                        Container(
                                                                  height: 40.0,
                                                                  decoration:
                                                                      BoxDecoration(
                                                                    color: Color(
                                                                        0xFFE5A09F),
                                                                    image:
                                                                        DecorationImage(
                                                                      fit: BoxFit
                                                                          .cover,
                                                                      image: Image
                                                                          .asset(
                                                                        'assets/images/o1rvf__.png',
                                                                      ).image,
                                                                    ),
                                                                  ),
                                                                  child:
                                                                      Padding(
                                                                    padding: EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            12.0,
                                                                            0.0,
                                                                            12.0,
                                                                            0.0),
                                                                    child: Row(
                                                                      mainAxisSize:
                                                                          MainAxisSize
                                                                              .max,
                                                                      mainAxisAlignment:
                                                                          MainAxisAlignment
                                                                              .spaceBetween,
                                                                      children: [
                                                                        Text(
                                                                          'Списать ${cartSummaryCartSummaryRow?.maxIskra?.toString()} ISKRA',
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .bodyLarge
                                                                              .override(
                                                                                fontFamily: FlutterFlowTheme.of(context).bodyLargeFamily,
                                                                                fontSize: 16.0,
                                                                                letterSpacing: 0.0,
                                                                                useGoogleFonts: !FlutterFlowTheme.of(context).bodyLargeIsCustom,
                                                                              ),
                                                                        ),
                                                                        Switch
                                                                            .adaptive(
                                                                          value:
                                                                              _model.switchIskraValue!,
                                                                          onChanged:
                                                                              (newValue) async {
                                                                            safeSetState(() =>
                                                                                _model.switchIskraValue = newValue);
                                                                            if (newValue) {
                                                                              FFAppState().useBonuses = true;
                                                                              safeSetState(() {});
                                                                            } else {
                                                                              FFAppState().useBonuses = false;
                                                                              safeSetState(() {});
                                                                            }
                                                                          },
                                                                          activeColor:
                                                                              FlutterFlowTheme.of(context).primaryBackground,
                                                                          activeTrackColor:
                                                                              FlutterFlowTheme.of(context).secondary,
                                                                          inactiveTrackColor:
                                                                              Color(0xFFE5A09F),
                                                                          inactiveThumbColor:
                                                                              FlutterFlowTheme.of(context).secondaryBackground,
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
                                                                    0.0, -1.0),
                                                            child: Padding(
                                                              padding:
                                                                  EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          0.0,
                                                                          0.0,
                                                                          0.0,
                                                                          8.0),
                                                              child: Row(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .spaceBetween,
                                                                children: [
                                                                  Text(
                                                                    'Стоимость продуктов',
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyLarge
                                                                        .override(
                                                                          fontFamily:
                                                                              FlutterFlowTheme.of(context).bodyLargeFamily,
                                                                          color:
                                                                              FlutterFlowTheme.of(context).secondary,
                                                                          letterSpacing:
                                                                              0.0,
                                                                          useGoogleFonts:
                                                                              !FlutterFlowTheme.of(context).bodyLargeIsCustom,
                                                                        ),
                                                                  ),
                                                                  Builder(
                                                                    builder:
                                                                        (context) {
                                                                      if (loggedIn) {
                                                                        return Builder(
                                                                          builder:
                                                                              (context) {
                                                                            if (valueOrDefault<bool>(currentUserDocument?.pro,
                                                                                false)) {
                                                                              return Text(
                                                                                valueOrDefault<String>(
                                                                                  valueOrDefault(currentUserDocument?.countryIso, '') == 'RU' ? '${functions.getRoublePrice(cartSummaryCartSummaryRow!.totalProRub!, 1.0).toString()} ₽' : '${cartSummaryCartSummaryRow?.totalProByn?.toString()} BYN',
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
                                                                              return Text(
                                                                                FFAppState().selectedCountry.isoCode == 'RU' ? '${functions.priceToInt(cartSummaryCartSummaryRow!.totalFullRub!).toString()} ₽' : '${cartSummaryCartSummaryRow?.totalFullByn?.toString()} BYN',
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
                                                                        );
                                                                      } else {
                                                                        return Text(
                                                                          FFAppState().selectedCountry.isoCode == 'RU'
                                                                              ? '${functions.priceToInt(cartSummaryCartSummaryRow!.totalFullRub!).toString()} ₽'
                                                                              : '${cartSummaryCartSummaryRow?.totalFullByn?.toString()} BYN',
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .bodyLarge
                                                                              .override(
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
                                                          if ((cartSummaryCartSummaryRow!
                                                                      .discountByn! >
                                                                  0.0) &&
                                                              (valueOrDefault<
                                                                          bool>(
                                                                      currentUserDocument
                                                                          ?.pro,
                                                                      false) ==
                                                                  false))
                                                            Align(
                                                              alignment:
                                                                  AlignmentDirectional(
                                                                      0.0,
                                                                      -1.0),
                                                              child: Padding(
                                                                padding:
                                                                    EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            0.0,
                                                                            0.0,
                                                                            0.0,
                                                                            8.0),
                                                                child:
                                                                    AuthUserStreamWidget(
                                                                  builder:
                                                                      (context) =>
                                                                          Row(
                                                                    mainAxisSize:
                                                                        MainAxisSize
                                                                            .max,
                                                                    mainAxisAlignment:
                                                                        MainAxisAlignment
                                                                            .spaceBetween,
                                                                    children: [
                                                                      Text(
                                                                        'Скидка',
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodyLarge
                                                                            .override(
                                                                              fontFamily: FlutterFlowTheme.of(context).bodyLargeFamily,
                                                                              color: FlutterFlowTheme.of(context).secondary,
                                                                              letterSpacing: 0.0,
                                                                              useGoogleFonts: !FlutterFlowTheme.of(context).bodyLargeIsCustom,
                                                                            ),
                                                                      ),
                                                                      Builder(
                                                                        builder:
                                                                            (context) {
                                                                          if (FFAppState().useBonuses ==
                                                                              true) {
                                                                            return Text(
                                                                              valueOrDefault(currentUserDocument?.countryIso, '') == 'RU' ? '${cartSummaryCartSummaryRow.discountPlusIskraRub?.toString()} ₽' : '${cartSummaryCartSummaryRow.discountPlusIskraByn?.toString()} BYN',
                                                                              style: FlutterFlowTheme.of(context).bodyLarge.override(
                                                                                    fontFamily: FlutterFlowTheme.of(context).bodyLargeFamily,
                                                                                    color: FlutterFlowTheme.of(context).secondary,
                                                                                    letterSpacing: 0.0,
                                                                                    useGoogleFonts: !FlutterFlowTheme.of(context).bodyLargeIsCustom,
                                                                                  ),
                                                                            );
                                                                          } else {
                                                                            return Text(
                                                                              valueOrDefault(currentUserDocument?.countryIso, '') == 'RU' ? '${functions.getRoublePrice(cartSummaryCartSummaryRow.discountRub!, 1.0).toString()} ₽' : '${cartSummaryCartSummaryRow.discountByn?.toString()} BYN',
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
                                                                            );
                                                                          }
                                                                        },
                                                                      ),
                                                                    ],
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                          if ((FFAppState()
                                                                          .selectedPromocode
                                                                          .name !=
                                                                      '') &&
                                                              (valueOrDefault<
                                                                          bool>(
                                                                      currentUserDocument
                                                                          ?.pro,
                                                                      false) ==
                                                                  false) &&
                                                              loggedIn)
                                                            Align(
                                                              alignment:
                                                                  AlignmentDirectional(
                                                                      0.0,
                                                                      -1.0),
                                                              child:
                                                                  AuthUserStreamWidget(
                                                                builder:
                                                                    (context) =>
                                                                        Row(
                                                                  mainAxisSize:
                                                                      MainAxisSize
                                                                          .max,
                                                                  mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .spaceBetween,
                                                                  children: [
                                                                    Text(
                                                                      'Скидка по промокоду',
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyLarge
                                                                          .override(
                                                                            fontFamily:
                                                                                FlutterFlowTheme.of(context).bodyLargeFamily,
                                                                            color:
                                                                                FlutterFlowTheme.of(context).secondary,
                                                                            letterSpacing:
                                                                                0.0,
                                                                            useGoogleFonts:
                                                                                !FlutterFlowTheme.of(context).bodyLargeIsCustom,
                                                                          ),
                                                                    ),
                                                                    Text(
                                                                      '${functions.getPromocodeDiscountAmount(cartSummaryCartSummaryRow, FFAppState().useBonuses, FFAppState().selectedPromocode, valueOrDefault(currentUserDocument?.countryIso, '')).toString()}${valueOrDefault(currentUserDocument?.countryIso, '') == 'RU' ? ' ₽' : ' BYN'}',
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyLarge
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.manrope(
                                                                              fontWeight: FontWeight.w500,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyLarge.fontStyle,
                                                                            ),
                                                                            color:
                                                                                FlutterFlowTheme.of(context).secondary,
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FontWeight.w500,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyLarge.fontStyle,
                                                                          ),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                            ),
                                                          Padding(
                                                            padding:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        0.0,
                                                                        16.0,
                                                                        0.0,
                                                                        16.0),
                                                            child: FutureBuilder<
                                                                List<
                                                                    ConstantsRow>>(
                                                              future: ConstantsTable()
                                                                  .querySingleRow(
                                                                queryFn: (q) =>
                                                                    q,
                                                              ),
                                                              builder: (context,
                                                                  snapshot) {
                                                                // Customize what your widget looks like when it's loading.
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
                                                                          Color(
                                                                              0x00F9CAC6),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  );
                                                                }
                                                                List<ConstantsRow>
                                                                    containerConstantsRowList =
                                                                    snapshot
                                                                        .data!;

                                                                final containerConstantsRow =
                                                                    containerConstantsRowList
                                                                            .isNotEmpty
                                                                        ? containerConstantsRowList
                                                                            .first
                                                                        : null;

                                                                return InkWell(
                                                                  splashColor:
                                                                      Colors
                                                                          .transparent,
                                                                  focusColor: Colors
                                                                      .transparent,
                                                                  hoverColor: Colors
                                                                      .transparent,
                                                                  highlightColor:
                                                                      Colors
                                                                          .transparent,
                                                                  onTap:
                                                                      () async {
                                                                    if (!_model
                                                                        .buttonPressed) {
                                                                      if (loggedIn) {
                                                                        _model.cartCheckResult =
                                                                            await CheckCartItemsTimewebCall.call(
                                                                          userId:
                                                                              currentUserUid,
                                                                        );

                                                                        _model.sumCart =
                                                                            cartSummaryCartSummaryRow.totalSumByn;
                                                                        _model.isCartOk =
                                                                            CheckCartItemsTimewebCall.success(
                                                                          (_model.cartCheckResult?.jsonBody ??
                                                                              ''),
                                                                        )!;
                                                                        _model.buttonPressed =
                                                                            true;
                                                                        safeSetState(
                                                                            () {});
                                                                        if (_model.isCartOk ==
                                                                            true) {
                                                                          if (cartSummaryCartSummaryRow.totalSumByn! >=
                                                                              containerConstantsRow!.limitSumOrder.toDouble()) {
                                                                            if (valueOrDefault(currentUserDocument?.countryIso, '') ==
                                                                                'RU') {
                                                                              if (FFAppState().useBonuses == true) {
                                                                                FFAppState().sumDelivery = 0.0;
                                                                                FFAppState().sumCart = functions.totalAfterPromocode(cartSummaryCartSummaryRow, FFAppState().useBonuses, FFAppState().selectedPromocode, valueOrDefault(currentUserDocument?.countryIso, ''));
                                                                                FFAppState().sumDiscountPromocode = functions.getPromocodeDiscountAmount(cartSummaryCartSummaryRow, FFAppState().useBonuses, FFAppState().selectedPromocode, valueOrDefault(currentUserDocument?.countryIso, ''));
                                                                                safeSetState(() {});
                                                                              } else {
                                                                                if (valueOrDefault<bool>(currentUserDocument?.pro, false)) {
                                                                                  FFAppState().sumDelivery = 0.0;
                                                                                  FFAppState().sumCart = cartSummaryCartSummaryRow.totalProRub!;
                                                                                  safeSetState(() {});
                                                                                } else {
                                                                                  FFAppState().sumDelivery = 0.0;
                                                                                  FFAppState().sumCart = functions.totalAfterPromocode(cartSummaryCartSummaryRow, FFAppState().useBonuses, FFAppState().selectedPromocode, valueOrDefault(currentUserDocument?.countryIso, ''));
                                                                                  FFAppState().sumDiscountPromocode = functions.getPromocodeDiscountAmount(cartSummaryCartSummaryRow, FFAppState().useBonuses, FFAppState().selectedPromocode, valueOrDefault(currentUserDocument?.countryIso, ''));
                                                                                  safeSetState(() {});
                                                                                }
                                                                              }
                                                                            } else {
                                                                              if (FFAppState().useBonuses == true) {
                                                                                FFAppState().sumDelivery = 0.0;
                                                                                FFAppState().sumCart = functions.totalAfterPromocode(cartSummaryCartSummaryRow, FFAppState().useBonuses, FFAppState().selectedPromocode, valueOrDefault(currentUserDocument?.countryIso, ''));
                                                                                FFAppState().sumDiscountPromocode = functions.getPromocodeDiscountAmount(cartSummaryCartSummaryRow, FFAppState().useBonuses, FFAppState().selectedPromocode, valueOrDefault(currentUserDocument?.countryIso, ''));
                                                                                safeSetState(() {});
                                                                              } else {
                                                                                FFAppState().sumDelivery = 0.0;
                                                                                FFAppState().sumCart = cartSummaryCartSummaryRow.totalSumByn!;
                                                                                safeSetState(() {});
                                                                                if (valueOrDefault<bool>(currentUserDocument?.pro, false)) {
                                                                                  FFAppState().sumDelivery = 0.0;
                                                                                  FFAppState().sumCart = cartSummaryCartSummaryRow.totalProByn!;
                                                                                  safeSetState(() {});
                                                                                } else {
                                                                                  FFAppState().sumDelivery = 0.0;
                                                                                  FFAppState().sumCart = functions.totalAfterPromocode(cartSummaryCartSummaryRow, FFAppState().useBonuses, FFAppState().selectedPromocode, valueOrDefault(currentUserDocument?.countryIso, ''));
                                                                                  FFAppState().sumDiscountPromocode = functions.getPromocodeDiscountAmount(cartSummaryCartSummaryRow, FFAppState().useBonuses, FFAppState().selectedPromocode, valueOrDefault(currentUserDocument?.countryIso, ''));
                                                                                  safeSetState(() {});
                                                                                }
                                                                              }
                                                                            }

                                                                            context.pushNamed(MakingOrderWidget.routeName);
                                                                          } else {
                                                                            _model.buttonPressed =
                                                                                false;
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
                                                                                        text: 'Минимальная сумма заказа составляет ${containerConstantsRow.limitSumOrder.toString()} BYN',
                                                                                      ),
                                                                                    ),
                                                                                  ),
                                                                                );
                                                                              },
                                                                            ).then((value) =>
                                                                                safeSetState(() {}));
                                                                          }
                                                                        } else {
                                                                          _model.buttonPressed =
                                                                              false;
                                                                          safeSetState(
                                                                              () {});
                                                                          safeSetState(() =>
                                                                              _model.requestCompleter1 = null);
                                                                          await _model
                                                                              .waitForRequestCompleted1();
                                                                          safeSetState(() =>
                                                                              _model.requestCompleter2 = null);
                                                                          await _model
                                                                              .waitForRequestCompleted2();
                                                                          await showModalBottomSheet(
                                                                            isScrollControlled:
                                                                                true,
                                                                            backgroundColor:
                                                                                Colors.transparent,
                                                                            enableDrag:
                                                                                false,
                                                                            context:
                                                                                context,
                                                                            builder:
                                                                                (context) {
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
                                                                          ).then((value) =>
                                                                              safeSetState(() {}));
                                                                        }
                                                                      } else {
                                                                        await showModalBottomSheet(
                                                                          isScrollControlled:
                                                                              true,
                                                                          backgroundColor:
                                                                              Colors.transparent,
                                                                          enableDrag:
                                                                              false,
                                                                          context:
                                                                              context,
                                                                          builder:
                                                                              (context) {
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
                                                                        ).then((value) =>
                                                                            safeSetState(() {}));
                                                                      }
                                                                    }

                                                                    safeSetState(
                                                                        () {});
                                                                  },
                                                                  child:
                                                                      Container(
                                                                    width: MediaQuery.sizeOf(context)
                                                                            .width *
                                                                        1.0,
                                                                    height:
                                                                        48.0,
                                                                    decoration:
                                                                        BoxDecoration(
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .secondary,
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                              1.0),
                                                                    ),
                                                                    child:
                                                                        Align(
                                                                      alignment:
                                                                          AlignmentDirectional(
                                                                              0.0,
                                                                              0.0),
                                                                      child:
                                                                          Padding(
                                                                        padding: EdgeInsetsDirectional.fromSTEB(
                                                                            12.0,
                                                                            0.0,
                                                                            12.0,
                                                                            0.0),
                                                                        child:
                                                                            Row(
                                                                          mainAxisSize:
                                                                              MainAxisSize.max,
                                                                          mainAxisAlignment:
                                                                              MainAxisAlignment.spaceBetween,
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
                                                                                            valueOrDefault(currentUserDocument?.countryIso, '') == 'RU' ? '${functions.getRoublePrice(cartSummaryCartSummaryRow.totalProRub!, 1.0).toString()} ₽' : '${cartSummaryCartSummaryRow.totalProByn?.toString()} BYN',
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
                                                                                            valueOrDefault(currentUserDocument?.countryIso, '') == 'RU' ? '${functions.getRoublePrice(functions.totalAfterPromocode(cartSummaryCartSummaryRow, FFAppState().useBonuses, FFAppState().selectedPromocode, valueOrDefault(currentUserDocument?.countryIso, '')), 1.0).toString()} ₽' : '${functions.totalAfterPromocode(cartSummaryCartSummaryRow, FFAppState().useBonuses, FFAppState().selectedPromocode, valueOrDefault(currentUserDocument?.countryIso, '')).toString()} BYN',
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
                                                                                    FFAppState().selectedCountry.isoCode == 'RU' ? '${functions.priceToInt(functions.totalAfterPromocode(cartSummaryCartSummaryRow, FFAppState().useBonuses, FFAppState().selectedPromocode, FFAppState().selectedCountry.isoCode)).toString()} ₽' : '${functions.totalAfterPromocode(cartSummaryCartSummaryRow, FFAppState().useBonuses, FFAppState().selectedPromocode, FFAppState().selectedCountry.isoCode).toString()} BYN',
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
                                                              if (!snapshot
                                                                  .hasData) {
                                                                return Center(
                                                                  child:
                                                                      SizedBox(
                                                                    width: 10.0,
                                                                    height:
                                                                        10.0,
                                                                    child:
                                                                        CircularProgressIndicator(
                                                                      valueColor:
                                                                          AlwaysStoppedAnimation<
                                                                              Color>(
                                                                        Color(
                                                                            0x00F9CAC6),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                );
                                                              }
                                                              List<UsersWithOrdersRow>
                                                                  containerUsersWithOrdersRowList =
                                                                  snapshot
                                                                      .data!;

                                                              final containerUsersWithOrdersRow =
                                                                  containerUsersWithOrdersRowList
                                                                          .isNotEmpty
                                                                      ? containerUsersWithOrdersRowList
                                                                          .first
                                                                      : null;

                                                              return Container(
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
                                                                  builder: (context,
                                                                      snapshot) {
                                                                    // Customize what your widget looks like when it's loading.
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
                                                                              Color(0x00F9CAC6),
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
                                                                      width: MediaQuery.sizeOf(context)
                                                                              .width *
                                                                          1.0,
                                                                      height:
                                                                          280.0,
                                                                      decoration:
                                                                          BoxDecoration(
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .primaryBackground,
                                                                      ),
                                                                      child: FutureBuilder<
                                                                          List<
                                                                              ProductsWithDetailsRow>>(
                                                                        future:
                                                                            ProductsWithDetailsTable().queryRows(
                                                                          queryFn: (q) => q
                                                                              .eqOrNull(
                                                                                'status',
                                                                                ProductStatus.active.name,
                                                                              )
                                                                              .order('created_at'),
                                                                        ),
                                                                        builder:
                                                                            (context,
                                                                                snapshot) {
                                                                          // Customize what your widget looks like when it's loading.
                                                                          if (!snapshot
                                                                              .hasData) {
                                                                            return Center(
                                                                              child: SizedBox(
                                                                                width: 10.0,
                                                                                height: 10.0,
                                                                                child: CircularProgressIndicator(
                                                                                  valueColor: AlwaysStoppedAnimation<Color>(
                                                                                    Color(0x00F9CAC6),
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                            );
                                                                          }
                                                                          List<ProductsWithDetailsRow>
                                                                              listViewProductsWithDetailsRowList =
                                                                              snapshot.data!;

                                                                          return ListView
                                                                              .separated(
                                                                            padding:
                                                                                EdgeInsets.zero,
                                                                            scrollDirection:
                                                                                Axis.horizontal,
                                                                            itemCount:
                                                                                listViewProductsWithDetailsRowList.length,
                                                                            separatorBuilder: (_, __) =>
                                                                                SizedBox(width: 10.0),
                                                                            itemBuilder:
                                                                                (context, listViewIndex) {
                                                                              final listViewProductsWithDetailsRow = listViewProductsWithDetailsRowList[listViewIndex];
                                                                              return ProductComponentWidget(
                                                                                key: Key('Keymv9_${listViewIndex}_of_${listViewProductsWithDetailsRowList.length}'),
                                                                                currencyRate: currencyRateCurrencyRatesRow!.rate,
                                                                                productRow: listViewProductsWithDetailsRow,
                                                                                cartItemsRows: cartItemsCartItemsDetailsRowList,
                                                                                addToCart: () async {
                                                                                  if (loggedIn) {
                                                                                    if (listViewProductsWithDetailsRow.countInStock! > 0) {
                                                                                      _model.newItem = await CartItemsTable().insert({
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
                                                                                            _model.newItem?.id,
                                                                                          ),
                                                                                        );
                                                                                      }
                                                                                      safeSetState(() => _model.requestCompleter1 = null);
                                                                                      await _model.waitForRequestCompleted1();
                                                                                      safeSetState(() => _model.requestCompleter2 = null);
                                                                                      await _model.waitForRequestCompleted2();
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
                                                                                      FFAppState().addToCartItems(listViewProductsWithDetailsRow.id!);
                                                                                      FFAppState().cartItemsCount = containerUsersWithOrdersRow!.cartItems!;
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
                                                                                    } else {
                                                                                      if (FFAppState().waitlist.contains(listViewProductsWithDetailsRow.id)) {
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
                                                                                                      _model.waitItem = await WaitlistTable().queryRows(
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
                                                                                                          _model.waitItem?.firstOrNull?.id,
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
                                                                                                                  text: 'Вы больше не отслеживаетет товар.',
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
                                                                                                    text: 'Товар не в наличии. Следить за поступлением',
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
                                                                                      }
                                                                                    }
                                                                                  } else {
                                                                                    _model.newItemGuest = await CartItemsTable().insert({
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
                                                                                          _model.newItemGuest?.id,
                                                                                        ),
                                                                                      );
                                                                                    }
                                                                                    safeSetState(() => _model.requestCompleter1 = null);
                                                                                    await _model.waitForRequestCompleted1();
                                                                                    safeSetState(() => _model.requestCompleter2 = null);
                                                                                    await _model.waitForRequestCompleted2();
                                                                                    await Future.delayed(
                                                                                      Duration(
                                                                                        milliseconds: 200,
                                                                                      ),
                                                                                    );
                                                                                    FFAppState().addToCartItems(listViewProductsWithDetailsRow.id!);
                                                                                    FFAppState().cartItemsCount = containerUsersWithOrdersRow!.cartItems!;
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
                                                                                  safeSetState(() => _model.requestCompleter1 = null);
                                                                                  await _model.waitForRequestCompleted1();
                                                                                  safeSetState(() => _model.requestCompleter2 = null);
                                                                                  await _model.waitForRequestCompleted2();
                                                                                  await CartItemsTable().delete(
                                                                                    matchingRows: (rows) => rows.eqOrNull(
                                                                                      'id',
                                                                                      cartItemsCartItemsDetailsRowList.where((e) => e.productId == listViewProductsWithDetailsRow.id).toList().firstOrNull?.id,
                                                                                    ),
                                                                                  );
                                                                                  safeSetState(() => _model.requestCompleter1 = null);
                                                                                  await _model.waitForRequestCompleted1();
                                                                                  safeSetState(() => _model.requestCompleter1 = null);
                                                                                  await _model.waitForRequestCompleted1();
                                                                                  await Future.delayed(
                                                                                    Duration(
                                                                                      milliseconds: 200,
                                                                                    ),
                                                                                  );
                                                                                  _model.cartItemsCount = await UsersWithOrdersTable().queryRows(
                                                                                    queryFn: (q) => q.eqOrNull(
                                                                                      'firebase_uid',
                                                                                      currentUserUid,
                                                                                    ),
                                                                                  );
                                                                                  FFAppState().removeFromCartItems(listViewProductsWithDetailsRow.id!);
                                                                                  FFAppState().cartItemsCount = _model.cartItemsCount!.firstOrNull!.cartItems!;
                                                                                  safeSetState(() {});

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
                                                                                removeWaitlist: () async {},
                                                                                addWaitlist: () async {},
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
                                                    );
                                                  } else {
                                                    return wrapWithModel(
                                                      model: _model
                                                          .emptyStateSimpleModel,
                                                      updateCallback: () =>
                                                          safeSetState(() {}),
                                                      child:
                                                          EmptyStateSimpleWidget(
                                                        icon: Icon(
                                                          Icons.list_alt,
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .secondaryText,
                                                          size: 90.0,
                                                        ),
                                                        title:
                                                            'В корзине пока ничего нет',
                                                        body:
                                                            'Перейдите в каталог или используте поиск для выбора продукции',
                                                      ),
                                                    );
                                                  }
                                                },
                                              ),
                                            );
                                          },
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
                if ((isWeb
                        ? MediaQuery.viewInsetsOf(context).bottom > 0
                        : _isKeyboardVisible) ==
                    false)
                  Column(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Container(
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
              ],
            ),
          ),
        ),
      ),
    );
  }
}
