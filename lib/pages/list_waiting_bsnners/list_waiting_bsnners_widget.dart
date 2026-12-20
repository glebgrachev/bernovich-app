import '/auth/firebase_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/components/empty_state_bern/empty_state_bern_widget.dart';
import '/components/nav_bar/nav_bar_widget.dart';
import '/components/product_component_waitlist/product_component_waitlist_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/success/suc_element/suc_element_widget.dart';
import '/success/suc_product_in_cart/suc_product_in_cart_widget.dart';
import '/success/suc_product_in_favorite/suc_product_in_favorite_widget.dart';
import '/warning/warn_element_button/warn_element_button_widget.dart';
import 'dart:async';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'list_waiting_bsnners_model.dart';
import '/shared/index.dart';
export 'list_waiting_bsnners_model.dart';

class ListWaitingBsnnersWidget extends StatefulWidget {
  const ListWaitingBsnnersWidget({
    super.key,
    required this.subcategoryID,
    required this.subName,
    required this.categoryName,
  });

  final int? subcategoryID;
  final String? subName;
  final String? categoryName;

  static String routeName = 'List_Waiting_bsnners';
  static String routePath = '/listWaitingBsnners';

  @override
  State<ListWaitingBsnnersWidget> createState() =>
      _ListWaitingBsnnersWidgetState();
}

class _ListWaitingBsnnersWidgetState extends State<ListWaitingBsnnersWidget> {
  late ListWaitingBsnnersModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();
  late StreamSubscription<bool> _keyboardVisibilitySubscription;
  bool _isKeyboardVisible = false;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ListWaitingBsnnersModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await actions.lockOrientation();
    });

    if (!isWeb) {
      _keyboardVisibilitySubscription =
          KeyboardVisibilityController().onChange.listen((bool visible) {
        safeSetState(() {
          _isKeyboardVisible = visible;
        });
      });
    }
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
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        appBar: AppBar(
          backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
          automaticallyImplyLeading: false,
          leading: FlutterFlowIconButton(
            borderColor: Colors.transparent,
            borderRadius: 30.0,
            borderWidth: 1.0,
            buttonSize: 54.0,
            icon: Icon(
              Icons.chevron_left,
              color: FlutterFlowTheme.of(context).primaryText,
              size: 24.0,
            ),
            onPressed: () async {
              context.pop();
            },
          ),
          title: Text(
            'ЛИСТ ОЖИДАНИЯ',
            style: FlutterFlowTheme.of(context).labelSmall.override(
                  font: GoogleFonts.tenorSans(
                    fontWeight:
                        FlutterFlowTheme.of(context).labelSmall.fontWeight,
                    fontStyle:
                        FlutterFlowTheme.of(context).labelSmall.fontStyle,
                  ),
                  color: FlutterFlowTheme.of(context).primaryText,
                  letterSpacing: 0.0,
                  fontWeight:
                      FlutterFlowTheme.of(context).labelSmall.fontWeight,
                  fontStyle: FlutterFlowTheme.of(context).labelSmall.fontStyle,
                ),
          ),
          actions: [],
          centerTitle: true,
          elevation: 0.0,
        ),
        body: SafeArea(
          top: true,
          child: Stack(
            children: [
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(0.0, 12.0, 0.0, 0.0),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Container(
                        width: MediaQuery.sizeOf(context).width * 1.0,
                        height: 28.0,
                        decoration: BoxDecoration(
                          color: FlutterFlowTheme.of(context).primaryBackground,
                        ),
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
                      Column(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                20.0, 16.0, 20.0, 0.0),
                            child: FutureBuilder<List<CartItemsDetailsRow>>(
                              future: (_model.requestCompleter1 ??=
                                      Completer<List<CartItemsDetailsRow>>()
                                        ..complete(
                                            CartItemsDetailsTable().queryRows(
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
                                  width: MediaQuery.sizeOf(context).width * 1.0,
                                  height:
                                      MediaQuery.sizeOf(context).height * 0.81,
                                  decoration: BoxDecoration(),
                                  child: FutureBuilder<List<CurrencyRatesRow>>(
                                    future: AppQueryCache.instance.getOrFetch('currency_rates_single', () => CurrencyRatesTable().querySingleRow(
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
                                              valueColor:
                                                  AlwaysStoppedAnimation<Color>(
                                                Color(0xFFCD8882),
                                              ),
                                            ),
                                          ),
                                        );
                                      }
                                      List<CurrencyRatesRow>
                                          containerCurrencyRatesRowList =
                                          snapshot.data!;

                                      final containerCurrencyRatesRow =
                                          containerCurrencyRatesRowList
                                                  .isNotEmpty
                                              ? containerCurrencyRatesRowList
                                                  .first
                                              : null;

                                      return Container(
                                        decoration: BoxDecoration(),
                                        child: FutureBuilder<
                                            List<WaitlistDetailsRow>>(
                                          future: (_model.requestCompleter2 ??=
                                                  Completer<
                                                      List<
                                                          WaitlistDetailsRow>>()
                                                    ..complete(
                                                        WaitlistDetailsTable()
                                                            .queryRows(
                                                      queryFn: (q) => q
                                                          .eqOrNull(
                                                            'user_id',
                                                            currentUserUid,
                                                          )
                                                          .order('waitlist_id'),
                                                    )))
                                              .future,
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
                                            List<WaitlistDetailsRow>
                                                gridViewWaitlistDetailsRowList =
                                                snapshot.data!;

                                            if (gridViewWaitlistDetailsRowList
                                                .isEmpty) {
                                              return EmptyStateBernWidget(
                                                title: 'Лист ожидания пуст',
                                                body:
                                                    'Добавляйте товары, чтобы следить за их появлением. Все желания либо рядом, либо ещё не загаданы',
                                              );
                                            }

                                            return GridView.builder(
                                              padding: EdgeInsets.fromLTRB(
                                                0,
                                                0,
                                                0,
                                                150.0,
                                              ),
                                              gridDelegate:
                                                  SliverGridDelegateWithFixedCrossAxisCount(
                                                crossAxisCount: 2,
                                                crossAxisSpacing: 10.0,
                                                mainAxisSpacing: 30.0,
                                                childAspectRatio: 0.6,
                                              ),
                                              scrollDirection: Axis.vertical,
                                              itemCount:
                                                  gridViewWaitlistDetailsRowList
                                                      .length,
                                              itemBuilder:
                                                  (context, gridViewIndex) {
                                                final gridViewWaitlistDetailsRow =
                                                    gridViewWaitlistDetailsRowList[
                                                        gridViewIndex];
                                                return ProductComponentWaitlistWidget(
                                                  key: Key(
                                                      'Keyfxx_${gridViewIndex}_of_${gridViewWaitlistDetailsRowList.length}'),
                                                  waitlistRow:
                                                      gridViewWaitlistDetailsRow,
                                                  cartItemsRows:
                                                      cartItemsCartItemsDetailsRowList,
                                                  currencyRate:
                                                      containerCurrencyRatesRow!
                                                          .rate,
                                                  addToCart: () async {
                                                    if (loggedIn) {
                                                      if (gridViewWaitlistDetailsRow
                                                              .countInStock! >
                                                          0) {
                                                        if (FFAppState()
                                                                .cartItems
                                                                .contains(
                                                                    gridViewWaitlistDetailsRow
                                                                        .productId) ==
                                                            false) {
                                                          _model.newItem =
                                                              await CartItemsTable()
                                                                  .insert({
                                                            'name':
                                                                gridViewWaitlistDetailsRow
                                                                    .name,
                                                            'count': 1,
                                                            'user_id':
                                                                currentUserUid,
                                                            'weight':
                                                                gridViewWaitlistDetailsRow
                                                                    .weight,
                                                            'product_id':
                                                                gridViewWaitlistDetailsRow
                                                                    .productId,
                                                            'color':
                                                                gridViewWaitlistDetailsRow
                                                                    .color,
                                                            'cover':
                                                                gridViewWaitlistDetailsRow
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
                                                                        gridViewWaitlistDetailsRow
                                                                            .discountPrice!,
                                                                        containerCurrencyRatesRow
                                                                            .rate)
                                                                    .toDouble(),
                                                                'sum_position_cur': functions
                                                                    .getRoublePrice(
                                                                        gridViewWaitlistDetailsRow
                                                                            .discountPrice!,
                                                                        containerCurrencyRatesRow
                                                                            .rate)
                                                                    .toDouble(),
                                                                'currency_code':
                                                                    'RUB',
                                                                'price_full_cur': functions
                                                                    .getRoublePrice(
                                                                        gridViewWaitlistDetailsRow
                                                                            .priceBel!,
                                                                        containerCurrencyRatesRow
                                                                            .rate)
                                                                    .toDouble(),
                                                                'sum_pos_full_cur': functions
                                                                    .getRoublePrice(
                                                                        gridViewWaitlistDetailsRow
                                                                            .priceBel!,
                                                                        containerCurrencyRatesRow
                                                                            .rate)
                                                                    .toDouble(),
                                                              },
                                                              matchingRows:
                                                                  (rows) => rows
                                                                      .eqOrNull(
                                                                'id',
                                                                _model.newItem
                                                                    ?.id,
                                                              ),
                                                            );
                                                          }
                                                          safeSetState(() =>
                                                              _model.requestCompleter1 =
                                                                  null);
                                                          await _model
                                                              .waitForRequestCompleted1();
                                                          await Future.delayed(
                                                            Duration(
                                                              milliseconds: 200,
                                                            ),
                                                          );
                                                          _model.cartItemsCount4 =
                                                              await UsersWithOrdersTable()
                                                                  .queryRows(
                                                            queryFn: (q) =>
                                                                q.eqOrNull(
                                                              'firebase_uid',
                                                              currentUserUid,
                                                            ),
                                                          );
                                                          FFAppState().addToCartItems(
                                                              gridViewWaitlistDetailsRow
                                                                  .productId!);
                                                          FFAppState()
                                                                  .cartItemsCount =
                                                              _model
                                                                  .cartItemsCount4!
                                                                  .firstOrNull!
                                                                  .cartItems!;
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
                                                            builder: (context) {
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
                                                                          _model
                                                                              .newItem!,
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
                                                            builder: (context) {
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
                                                                          'Товар в корзине. ',
                                                                      buttonTxt:
                                                                          'В корзину',
                                                                      action:
                                                                          () async {
                                                                        context.pushNamed(
                                                                            CartGiftWidget.routeName);

                                                                        Navigator.pop(
                                                                            context);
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
                                                    } else {
                                                      if (gridViewWaitlistDetailsRow
                                                              .countInStock! >
                                                          0) {
                                                        if (FFAppState()
                                                                .cartItems
                                                                .contains(
                                                                    gridViewWaitlistDetailsRow
                                                                        .productId) ==
                                                            false) {
                                                          _model.newItemGuestWaitlist =
                                                              await CartItemsTable()
                                                                  .insert({
                                                            'name':
                                                                gridViewWaitlistDetailsRow
                                                                    .name,
                                                            'count': 1,
                                                            'price':
                                                                gridViewWaitlistDetailsRow
                                                                    .discountPrice,
                                                            'sum_position': 1 *
                                                                (gridViewWaitlistDetailsRow
                                                                    .discountPrice!),
                                                            'user_id':
                                                                FFAppState()
                                                                    .guestUid,
                                                            'weight':
                                                                gridViewWaitlistDetailsRow
                                                                    .weight,
                                                            'product_id':
                                                                gridViewWaitlistDetailsRow
                                                                    .productId,
                                                            'color':
                                                                gridViewWaitlistDetailsRow
                                                                    .color,
                                                            'cover':
                                                                gridViewWaitlistDetailsRow
                                                                    .photo,
                                                            'price_full':
                                                                gridViewWaitlistDetailsRow
                                                                    .priceBel,
                                                            'sum_position_full':
                                                                gridViewWaitlistDetailsRow
                                                                    .priceBel,
                                                          });
                                                          if (FFAppState()
                                                                  .selectedCountry
                                                                  .isoCode ==
                                                              'RU') {
                                                            await CartItemsTable()
                                                                .update(
                                                              data: {
                                                                'price_cur': functions
                                                                    .getRoublePrice(
                                                                        gridViewWaitlistDetailsRow
                                                                            .discountPrice!,
                                                                        containerCurrencyRatesRow
                                                                            .rate)
                                                                    .toDouble(),
                                                                'sum_position_cur': functions
                                                                    .getRoublePrice(
                                                                        gridViewWaitlistDetailsRow
                                                                            .discountPrice!,
                                                                        containerCurrencyRatesRow
                                                                            .rate)
                                                                    .toDouble(),
                                                                'currency_code':
                                                                    'RUB',
                                                                'price_full_cur': functions
                                                                    .getRoublePrice(
                                                                        gridViewWaitlistDetailsRow
                                                                            .priceBel!,
                                                                        containerCurrencyRatesRow
                                                                            .rate)
                                                                    .toDouble(),
                                                                'sum_pos_full_cur': functions
                                                                    .getRoublePrice(
                                                                        gridViewWaitlistDetailsRow
                                                                            .priceBel!,
                                                                        containerCurrencyRatesRow
                                                                            .rate)
                                                                    .toDouble(),
                                                              },
                                                              matchingRows:
                                                                  (rows) => rows
                                                                      .eqOrNull(
                                                                'id',
                                                                _model
                                                                    .newItemGuestWaitlist
                                                                    ?.id,
                                                              ),
                                                            );
                                                          }
                                                          safeSetState(() =>
                                                              _model.requestCompleter1 =
                                                                  null);
                                                          await _model
                                                              .waitForRequestCompleted1();
                                                          await Future.delayed(
                                                            Duration(
                                                              milliseconds: 200,
                                                            ),
                                                          );
                                                          _model.cartItemsCountGuestWait =
                                                              await GuestsWithDataTable()
                                                                  .queryRows(
                                                            queryFn: (q) =>
                                                                q.eqOrNull(
                                                              'guest_uid',
                                                              FFAppState()
                                                                  .guestUid,
                                                            ),
                                                          );
                                                          FFAppState().addToCartItems(
                                                              gridViewWaitlistDetailsRow
                                                                  .productId!);
                                                          FFAppState()
                                                                  .cartItemsCount =
                                                              _model
                                                                  .cartItemsCountGuestWait!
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
                                                            builder: (context) {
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
                                                                          _model
                                                                              .newItemGuestWaitlist!,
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
                                                            builder: (context) {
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
                                                                          'Товар в корзине. ',
                                                                      buttonTxt:
                                                                          'В корзину',
                                                                      action:
                                                                          () async {
                                                                        context.pushNamed(
                                                                            CartGiftWidget.routeName);

                                                                        Navigator.pop(
                                                                            context);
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
                                                        await showModalBottomSheet(
                                                          isScrollControlled:
                                                              true,
                                                          backgroundColor:
                                                              Colors
                                                                  .transparent,
                                                          enableDrag: false,
                                                          context: context,
                                                          builder: (context) {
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
                                                                child: Padding(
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
                                                                      context.pushNamed(
                                                                          LoginWidget
                                                                              .routeName);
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
                                                  removeWishlist: () async {
                                                    await showModalBottomSheet(
                                                      isScrollControlled: true,
                                                      backgroundColor:
                                                          Colors.transparent,
                                                      enableDrag: false,
                                                      context: context,
                                                      builder: (context) {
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
                                                            child: Padding(
                                                              padding: MediaQuery
                                                                  .viewInsetsOf(
                                                                      context),
                                                              child:
                                                                  WarnElementButtonWidget(
                                                                text:
                                                                    'Перестать отслеживать товар?',
                                                                buttonTxt:
                                                                    'Перестать',
                                                                action:
                                                                    () async {
                                                                  await WaitlistTable()
                                                                      .delete(
                                                                    matchingRows:
                                                                        (rows) =>
                                                                            rows.eqOrNull(
                                                                      'id',
                                                                      gridViewWaitlistDetailsRow
                                                                          .waitlistId,
                                                                    ),
                                                                  );
                                                                  await showModalBottomSheet(
                                                                    isScrollControlled:
                                                                        true,
                                                                    backgroundColor:
                                                                        Colors
                                                                            .transparent,
                                                                    enableDrag:
                                                                        false,
                                                                    context:
                                                                        context,
                                                                    builder:
                                                                        (context) {
                                                                      return WebViewAware(
                                                                        child:
                                                                            GestureDetector(
                                                                          onTap:
                                                                              () {
                                                                            FocusScope.of(context).unfocus();
                                                                            FocusManager.instance.primaryFocus?.unfocus();
                                                                          },
                                                                          child:
                                                                              Padding(
                                                                            padding:
                                                                                MediaQuery.viewInsetsOf(context),
                                                                            child:
                                                                                SucElementWidget(
                                                                              text: 'Вы не отслеживаете товар.',
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      );
                                                                    },
                                                                  ).then((value) =>
                                                                      safeSetState(
                                                                          () {}));

                                                                  Navigator.pop(
                                                                      context);
                                                                },
                                                              ),
                                                            ),
                                                          ),
                                                        );
                                                      },
                                                    ).then((value) =>
                                                        safeSetState(() {}));

                                                    safeSetState(() => _model
                                                            .requestCompleter2 =
                                                        null);
                                                    await _model
                                                        .waitForRequestCompleted2();
                                                    FFAppState().removeFromWaitlist(
                                                        gridViewWaitlistDetailsRow
                                                            .productId!);
                                                    safeSetState(() {});
                                                  },
                                                  favorite: () async {
                                                    FFAppState()
                                                        .removeFromFavorites(
                                                            gridViewWaitlistDetailsRow
                                                                .productId!);
                                                    safeSetState(() {});
                                                  },
                                                  unfavorite: () async {
                                                    FFAppState().addToFavorites(
                                                        gridViewWaitlistDetailsRow
                                                            .productId!);
                                                    safeSetState(() {});
                                                    await showModalBottomSheet(
                                                      isScrollControlled: true,
                                                      backgroundColor:
                                                          Colors.transparent,
                                                      enableDrag: false,
                                                      context: context,
                                                      builder: (context) {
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
                                                            child: Padding(
                                                              padding: MediaQuery
                                                                  .viewInsetsOf(
                                                                      context),
                                                              child:
                                                                  SucProductInFavoriteWidget(
                                                                productID:
                                                                    gridViewWaitlistDetailsRow
                                                                        .productId!,
                                                              ),
                                                            ),
                                                          ),
                                                        );
                                                      },
                                                    ).then((value) =>
                                                        safeSetState(() {}));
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
                          ),
                          Container(
                            width: MediaQuery.sizeOf(context).width * 1.0,
                            height: 260.0,
                            decoration: BoxDecoration(
                              color: FlutterFlowTheme.of(context)
                                  .secondaryBackground,
                            ),
                            child: FutureBuilder<List<BannersRow>>(
                              future: AppQueryCache.instance.getOrFetch('banners_all', () => BannersTable().queryRows(
                                queryFn: (q) => q,
                              )),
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
                                List<BannersRow> rowBannersRowList =
                                    snapshot.data!;

                                return SingleChildScrollView(
                                  scrollDirection: Axis.horizontal,
                                  child: Row(
                                    mainAxisSize: MainAxisSize.max,
                                    children: List.generate(
                                        rowBannersRowList.length, (rowIndex) {
                                      final rowBannersRow =
                                          rowBannersRowList[rowIndex];
                                      return ClipRRect(
                                        borderRadius:
                                            BorderRadius.circular(1.0),
                                        child: CachedNetworkImage(
                                          fadeInDuration:
                                              Duration(milliseconds: 100),
                                          fadeOutDuration:
                                              Duration(milliseconds: 100),
                                          imageUrl: rowBannersRow.image!,
                                          width:
                                              MediaQuery.sizeOf(context).width *
                                                  1.0,
                                          height: 200.0,
                                          fit: BoxFit.cover,
                                        ),
                                      );
                                    }).divide(SizedBox(width: 10.0)),
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ].divide(SizedBox(height: 14.0)),
                  ),
                ),
              ),
              if ((isWeb
                      ? MediaQuery.viewInsetsOf(context).bottom > 0
                      : _isKeyboardVisible) ==
                  false)
                Column(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    wrapWithModel(
                      model: _model.navBarModel,
                      updateCallback: () => safeSetState(() {}),
                      child: NavBarWidget(
                        index: 0,
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}
