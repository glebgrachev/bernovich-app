import '/auth/firebase_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/components/nav_bar/nav_bar_widget.dart';
import '/components/product_component_adding/product_component_adding_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/success/suc_element/suc_element_widget.dart';
import '/success/suc_product_in_cart/suc_product_in_cart_widget.dart';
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
import 'list_products_increasing_model.dart';
import '/shared/index.dart';
export 'list_products_increasing_model.dart';

class ListProductsIncreasingWidget extends StatefulWidget {
  const ListProductsIncreasingWidget({
    super.key,
    required this.subcategoryID,
    required this.subName,
    required this.categoryName,
  });

  final int? subcategoryID;
  final String? subName;
  final String? categoryName;

  static String routeName = 'List_products_increasing';
  static String routePath = '/listProductsIncreasing';

  @override
  State<ListProductsIncreasingWidget> createState() =>
      _ListProductsIncreasingWidgetState();
}

class _ListProductsIncreasingWidgetState
    extends State<ListProductsIncreasingWidget> {
  late ListProductsIncreasingModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();
  late StreamSubscription<bool> _keyboardVisibilitySubscription;
  bool _isKeyboardVisible = false;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ListProductsIncreasingModel());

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
      child: PopScope(
        canPop: false,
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
              '${widget.categoryName} | ${widget.subName}',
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
                    fontStyle:
                        FlutterFlowTheme.of(context).labelSmall.fontStyle,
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
                Container(
                  height: MediaQuery.sizeOf(context).height * 0.9,
                  decoration: BoxDecoration(),
                  child: Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 12.0, 0.0, 0.0),
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Container(
                            width: MediaQuery.sizeOf(context).width * 1.0,
                            height: 28.0,
                            decoration: BoxDecoration(
                              color: FlutterFlowTheme.of(context)
                                  .primaryBackground,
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
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 16.0, 0.0, 0.0),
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
                                  decoration: BoxDecoration(),
                                  child: Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        20.0, 0.0, 20.0, 0.0),
                                    child: FutureBuilder<List<ConstantsRow>>(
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
                                                valueColor:
                                                    AlwaysStoppedAnimation<
                                                        Color>(
                                                  Color(0xFFCD8882),
                                                ),
                                              ),
                                            ),
                                          );
                                        }
                                        List<ConstantsRow>
                                            constantsConstantsRowList =
                                            snapshot.data!;

                                        final constantsConstantsRow =
                                            constantsConstantsRowList.isNotEmpty
                                                ? constantsConstantsRowList
                                                    .first
                                                : null;

                                        return Container(
                                          decoration: BoxDecoration(),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Flexible(
                                                child: FutureBuilder<
                                                    List<
                                                        ProductsWithDetailsRow>>(
                                                  future:
                                                      ProductsWithDetailsTable()
                                                          .queryRows(
                                                    queryFn: (q) => q
                                                        .eqOrNull(
                                                          'subcategory',
                                                          widget.subcategoryID,
                                                        )
                                                        .eqOrNull(
                                                          'status',
                                                          'active',
                                                        )
                                                        .order('sort_order',
                                                            ascending: true),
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
                                                    List<ProductsWithDetailsRow>
                                                        wrapProductsWithDetailsRowList =
                                                        snapshot.data!;

                                                    return Wrap(
                                                      spacing: 2.0,
                                                      runSpacing: 10.0,
                                                      alignment:
                                                          WrapAlignment.start,
                                                      crossAxisAlignment:
                                                          WrapCrossAlignment
                                                              .start,
                                                      direction:
                                                          Axis.horizontal,
                                                      runAlignment:
                                                          WrapAlignment.start,
                                                      verticalDirection:
                                                          VerticalDirection
                                                              .down,
                                                      clipBehavior: Clip.none,
                                                      children: List.generate(
                                                          wrapProductsWithDetailsRowList
                                                              .length,
                                                          (wrapIndex) {
                                                        final wrapProductsWithDetailsRow =
                                                            wrapProductsWithDetailsRowList[
                                                                wrapIndex];
                                                        return ProductComponentAddingWidget(
                                                          key: Key(
                                                              'Key3tw_${wrapIndex}_of_${wrapProductsWithDetailsRowList.length}'),
                                                          currencyRate:
                                                              constantsConstantsRow!
                                                                  .bynRubRate,
                                                          productRow:
                                                              wrapProductsWithDetailsRow,
                                                          cartItemsRows:
                                                              cartItemsCartItemsDetailsRowList,
                                                          addToCart: () async {
                                                            if (loggedIn) {
                                                              if (wrapProductsWithDetailsRow
                                                                      .countInStock! >
                                                                  0) {
                                                                _model.newItem =
                                                                    await CartItemsTable()
                                                                        .insert({
                                                                  'name':
                                                                      wrapProductsWithDetailsRow
                                                                          .name,
                                                                  'count': 1,
                                                                  'user_id':
                                                                      currentUserUid,
                                                                  'weight':
                                                                      wrapProductsWithDetailsRow
                                                                          .weight,
                                                                  'product_id':
                                                                      wrapProductsWithDetailsRow
                                                                          .id,
                                                                  'color':
                                                                      '${wrapProductsWithDetailsRow.subcategoryName} ${wrapProductsWithDetailsRow.color}',
                                                                  'cover':
                                                                      wrapProductsWithDetailsRow
                                                                          .photo,
                                                                  'price_full':
                                                                      1.0,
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
                                                                              wrapProductsWithDetailsRow.discountPrice!,
                                                                              constantsConstantsRow.bynRubRate)
                                                                          .toDouble(),
                                                                      'sum_position_cur': functions
                                                                          .getRoublePrice(
                                                                              wrapProductsWithDetailsRow.discountPrice!,
                                                                              constantsConstantsRow.bynRubRate)
                                                                          .toDouble(),
                                                                      'currency_code':
                                                                          'RUB',
                                                                      'price_full_cur': functions
                                                                          .getRoublePrice(
                                                                              wrapProductsWithDetailsRow.priceBel!,
                                                                              constantsConstantsRow.bynRubRate)
                                                                          .toDouble(),
                                                                      'sum_pos_full_cur': functions
                                                                          .getRoublePrice(
                                                                              wrapProductsWithDetailsRow.priceBel!,
                                                                              constantsConstantsRow.bynRubRate)
                                                                          .toDouble(),
                                                                    },
                                                                    matchingRows:
                                                                        (rows) =>
                                                                            rows.eqOrNull(
                                                                      'id',
                                                                      wrapProductsWithDetailsRow
                                                                          .id,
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
                                                                _model.cartItemsCount2 =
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
                                                                        wrapProductsWithDetailsRow
                                                                            .id!);
                                                                FFAppState().cartItemsCount = _model
                                                                    .cartItemsCount2!
                                                                    .firstOrNull!
                                                                    .cartItems!;
                                                                safeSetState(
                                                                    () {});
                                                                await showModalBottomSheet(
                                                                  isScrollControlled:
                                                                      true,
                                                                  backgroundColor:
                                                                      Colors
                                                                          .transparent,
                                                                  barrierColor:
                                                                      Color(
                                                                          0x80FCFBFB),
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
                                                                          FocusScope.of(context)
                                                                              .unfocus();
                                                                          FocusManager
                                                                              .instance
                                                                              .primaryFocus
                                                                              ?.unfocus();
                                                                        },
                                                                        child:
                                                                            Padding(
                                                                          padding:
                                                                              MediaQuery.viewInsetsOf(context),
                                                                          child:
                                                                              SucProductInCartWidget(
                                                                            cartItem:
                                                                                _model.newItem!,
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    );
                                                                  },
                                                                ).then((value) =>
                                                                    safeSetState(
                                                                        () {}));
                                                              } else {
                                                                if (FFAppState()
                                                                    .waitlist
                                                                    .contains(
                                                                        wrapProductsWithDetailsRow
                                                                            .id)) {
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
                                                                                WarnElementButtonWidget(
                                                                              text: 'Вы отслеживаете данный товар',
                                                                              buttonTxt: 'Не отслеживать',
                                                                              action: () async {
                                                                                FFAppState().removeFromWaitlist(wrapProductsWithDetailsRow.id!);
                                                                                _model.waitItem = await WaitlistTable().queryRows(
                                                                                  queryFn: (q) => q
                                                                                      .eqOrNull(
                                                                                        'user_id',
                                                                                        currentUserUid,
                                                                                      )
                                                                                      .eqOrNull(
                                                                                        'product_id',
                                                                                        wrapProductsWithDetailsRow.id,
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
                                                                                WarnElementButtonWidget(
                                                                              text: 'Товар не в наличии. Следить за поступлением',
                                                                              buttonTxt: 'Следить',
                                                                              action: () async {
                                                                                FFAppState().addToWaitlist(wrapProductsWithDetailsRow.id!);
                                                                                safeSetState(() {});
                                                                                await WaitlistTable().insert({
                                                                                  'product_id': wrapProductsWithDetailsRow.id,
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
                                                                  ).then((value) =>
                                                                      safeSetState(
                                                                          () {}));
                                                                }
                                                              }
                                                            } else {
                                                              if (wrapProductsWithDetailsRow
                                                                      .countInStock! >
                                                                  0) {
                                                                _model.newItemGuest =
                                                                    await CartItemsTable()
                                                                        .insert({
                                                                  'name':
                                                                      wrapProductsWithDetailsRow
                                                                          .name,
                                                                  'count': 1,
                                                                  'price':
                                                                      wrapProductsWithDetailsRow
                                                                          .discountPrice,
                                                                  'sum_position': 1 *
                                                                      (wrapProductsWithDetailsRow
                                                                          .discountPrice!),
                                                                  'user_id':
                                                                      FFAppState()
                                                                          .guestUid,
                                                                  'weight':
                                                                      wrapProductsWithDetailsRow
                                                                          .weight,
                                                                  'product_id':
                                                                      wrapProductsWithDetailsRow
                                                                          .id,
                                                                  'color':
                                                                      wrapProductsWithDetailsRow
                                                                          .color,
                                                                  'cover':
                                                                      wrapProductsWithDetailsRow
                                                                          .photo,
                                                                  'price_full':
                                                                      wrapProductsWithDetailsRow
                                                                          .priceBel,
                                                                  'sum_position_full':
                                                                      wrapProductsWithDetailsRow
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
                                                                              wrapProductsWithDetailsRow.discountPrice!,
                                                                              constantsConstantsRow.bynRubRate)
                                                                          .toDouble(),
                                                                      'sum_position_cur': functions
                                                                          .getRoublePrice(
                                                                              wrapProductsWithDetailsRow.discountPrice!,
                                                                              constantsConstantsRow.bynRubRate)
                                                                          .toDouble(),
                                                                      'currency_code':
                                                                          'RUB',
                                                                      'price_full_cur': functions
                                                                          .getRoublePrice(
                                                                              wrapProductsWithDetailsRow.priceBel!,
                                                                              constantsConstantsRow.bynRubRate)
                                                                          .toDouble(),
                                                                      'sum_pos_full_cur': functions
                                                                          .getRoublePrice(
                                                                              wrapProductsWithDetailsRow.priceBel!,
                                                                              constantsConstantsRow.bynRubRate)
                                                                          .toDouble(),
                                                                    },
                                                                    matchingRows:
                                                                        (rows) =>
                                                                            rows.eqOrNull(
                                                                      'id',
                                                                      _model
                                                                          .newItemGuest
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
                                                                _model.cartItemsCountGuest =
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
                                                                        wrapProductsWithDetailsRow
                                                                            .id!);
                                                                FFAppState().cartItemsCount = _model
                                                                    .cartItemsCountGuest!
                                                                    .firstOrNull!
                                                                    .totalItems!;
                                                                safeSetState(
                                                                    () {});
                                                                await showModalBottomSheet(
                                                                  isScrollControlled:
                                                                      true,
                                                                  backgroundColor:
                                                                      Colors
                                                                          .transparent,
                                                                  barrierColor:
                                                                      Color(
                                                                          0x80FCFBFB),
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
                                                                          FocusScope.of(context)
                                                                              .unfocus();
                                                                          FocusManager
                                                                              .instance
                                                                              .primaryFocus
                                                                              ?.unfocus();
                                                                        },
                                                                        child:
                                                                            Padding(
                                                                          padding:
                                                                              MediaQuery.viewInsetsOf(context),
                                                                          child:
                                                                              SucProductInCartWidget(
                                                                            cartItem:
                                                                                _model.newItemGuest!,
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
                                                                          FocusScope.of(context)
                                                                              .unfocus();
                                                                          FocusManager
                                                                              .instance
                                                                              .primaryFocus
                                                                              ?.unfocus();
                                                                        },
                                                                        child:
                                                                            Padding(
                                                                          padding:
                                                                              MediaQuery.viewInsetsOf(context),
                                                                          child:
                                                                              WarnElementButtonWidget(
                                                                            text:
                                                                                'Товар не в наличии Войдите, чтобы отслеживать товар',
                                                                            buttonTxt:
                                                                                'Войти',
                                                                            action:
                                                                                () async {
                                                                              context.pushNamed(LoginWidget.routeName);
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
                                                          increaseCount:
                                                              () async {
                                                            if ((cartItemsCartItemsDetailsRowList
                                                                    .where((e) =>
                                                                        e.productId ==
                                                                        wrapProductsWithDetailsRow
                                                                            .id)
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.count ?? 0) <
                                                                (wrapProductsWithDetailsRow
                                                                    .countInStock ?? 0)) {
                                                              await CartItemsTable()
                                                                  .update(
                                                                data: {
                                                                  'count': (cartItemsCartItemsDetailsRowList
                                                                          .where((e) =>
                                                                              e.productId ==
                                                                              wrapProductsWithDetailsRow.id)
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.count ?? 0) +
                                                                      1,
                                                                },
                                                                matchingRows:
                                                                    (rows) => rows
                                                                        .eqOrNull(
                                                                  'id',
                                                                  cartItemsCartItemsDetailsRowList
                                                                      .where((e) =>
                                                                          e.productId ==
                                                                          wrapProductsWithDetailsRow
                                                                              .id)
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.id,
                                                                ),
                                                              );
                                                              await Future
                                                                  .delayed(
                                                                Duration(
                                                                  milliseconds:
                                                                      200,
                                                                ),
                                                              );
                                                              safeSetState(() =>
                                                                  _model.requestCompleter1 =
                                                                      null);
                                                              await _model
                                                                  .waitForRequestCompleted1();
                                                              if (loggedIn) {
                                                                _model.cartItemsCount15 =
                                                                    await UsersWithOrdersTable()
                                                                        .queryRows(
                                                                  queryFn: (q) =>
                                                                      q.eqOrNull(
                                                                    'firebase_uid',
                                                                    currentUserUid,
                                                                  ),
                                                                );
                                                                FFAppState().cartItemsCount = _model
                                                                    .cartItemsCount15!
                                                                    .firstOrNull!
                                                                    .cartItems!;
                                                                safeSetState(
                                                                    () {});
                                                              } else {
                                                                _model.cartItemsCountGuestAdd =
                                                                    await GuestsWithDataTable()
                                                                        .queryRows(
                                                                  queryFn: (q) =>
                                                                      q.eqOrNull(
                                                                    'guest_uid',
                                                                    FFAppState()
                                                                        .guestUid,
                                                                  ),
                                                                );
                                                                FFAppState().cartItemsCount = _model
                                                                    .cartItemsCountGuestAdd!
                                                                    .firstOrNull!
                                                                    .totalItems!;
                                                                safeSetState(
                                                                    () {});
                                                              }
                                                            } else {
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
                                                                        FocusScope.of(context)
                                                                            .unfocus();
                                                                        FocusManager
                                                                            .instance
                                                                            .primaryFocus
                                                                            ?.unfocus();
                                                                      },
                                                                      child:
                                                                          Padding(
                                                                        padding:
                                                                            MediaQuery.viewInsetsOf(context),
                                                                        child:
                                                                            SucElementWidget(
                                                                          text:
                                                                              'Количество товара ограничено. Оформите заказ, пока товар не купил кто-то другой!',
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  );
                                                                },
                                                              ).then((value) =>
                                                                  safeSetState(
                                                                      () {}));
                                                            }

                                                            safeSetState(() {});
                                                          },
                                                          favorite: () async {},
                                                          unfavorite:
                                                              () async {},
                                                          removeWaitlist:
                                                              () async {},
                                                          addWaitlist:
                                                              () async {},
                                                        );
                                                      }),
                                                    );
                                                  },
                                                ),
                                              ),
                                            ],
                                          ),
                                        );
                                      },
                                    ),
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

                                return Row(
                                  mainAxisSize: MainAxisSize.max,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: List.generate(
                                      rowBannersRowList.length, (rowIndex) {
                                    final rowBannersRow =
                                        rowBannersRowList[rowIndex];
                                    return ClipRRect(
                                      borderRadius: BorderRadius.circular(1.0),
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
                                );
                              },
                            ),
                          ),
                        ].divide(SizedBox(height: 14.0)),
                      ),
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
      ),
    );
  }
}
