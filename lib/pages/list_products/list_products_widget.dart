import '/auth/firebase_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/components/empty_state_bern/empty_state_bern_widget.dart';
import '/components/nav_bar/nav_bar_widget.dart';
import '/components/product_component/product_component_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/success/suc_element/suc_element_widget.dart';
import '/success/suc_product_in_cart/suc_product_in_cart_widget.dart';
import '/success/suc_product_in_favorite/suc_product_in_favorite_widget.dart';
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
import 'list_products_model.dart';
import '/shared/index.dart';
export 'list_products_model.dart';

class ListProductsWidget extends StatefulWidget {
  const ListProductsWidget({
    super.key,
    required this.subcategoryID,
    required this.subName,
    required this.categoryName,
  });

  final int? subcategoryID;
  final String? subName;
  final String? categoryName;

  static String routeName = 'List_products';
  static String routePath = '/listProducts';

  @override
  State<ListProductsWidget> createState() => _ListProductsWidgetState();
}

class _ListProductsWidgetState extends State<ListProductsWidget> {
  late ListProductsModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ListProductsModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await actions.lockOrientation();
    });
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
                  fontStyle: FlutterFlowTheme.of(context).labelSmall.fontStyle,
                ),
          ),
          actions: [],
          centerTitle: true,
          elevation: 0.0,
        ),
        body: Container(
          height: MediaQuery.sizeOf(context).height * 0.9,
          decoration: BoxDecoration(),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                height: MediaQuery.sizeOf(context).height * 0.78,
                decoration: BoxDecoration(),
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 12.0, 0.0, 0.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      InkWell(
                        splashColor: Colors.transparent,
                        focusColor: Colors.transparent,
                        hoverColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        onTap: () async {},
                        child: Container(
                          width: MediaQuery.sizeOf(context).width * 1.0,
                          height: 28.0,
                          decoration: BoxDecoration(
                            color:
                                FlutterFlowTheme.of(context).primaryBackground,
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
                      ),
                      Column(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          FutureBuilder<List<WaitlistDetailsRow>>(
                            future: WaitlistDetailsTable().queryRows(
                              queryFn: (q) => q.eqOrNull(
                                'user_id',
                                currentUserUid,
                              ),
                            ),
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
                                decoration: BoxDecoration(),
                                child: Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 16.0, 0.0, 0.0),
                                  child:
                                      FutureBuilder<List<CartItemsDetailsRow>>(
                                    future:
                                        (_model.requestCompleter ??= Completer<
                                                List<CartItemsDetailsRow>>()
                                              ..complete(CartItemsDetailsTable()
                                                  .queryRows(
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
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                1.0,
                                        height:
                                            MediaQuery.sizeOf(context).height *
                                                0.755,
                                        decoration: BoxDecoration(),
                                        child: Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  20.0, 0.0, 20.0, 0.0),
                                          child:
                                              FutureBuilder<List<ConstantsRow>>(
                                            future:
                                                AppQueryCache.instance.getOrFetch('constants_single', () => ConstantsTable().querySingleRow(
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
                                              List<ConstantsRow>
                                                  constantsConstantsRowList =
                                                  snapshot.data!;

                                              final constantsConstantsRow =
                                                  constantsConstantsRowList
                                                          .isNotEmpty
                                                      ? constantsConstantsRowList
                                                          .first
                                                      : null;

                                              return Container(
                                                decoration: BoxDecoration(),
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
                                                        gridViewProductsWithDetailsRowList =
                                                        snapshot.data!;

                                                    if (gridViewProductsWithDetailsRowList
                                                        .isEmpty) {
                                                      return EmptyStateBernWidget(
                                                        title:
                                                            'Здесь пока пусто',
                                                        body:
                                                            'В этой категории ещё нет товаров. Загляните позже, красота любит эффектные появления',
                                                      );
                                                    }

                                                    return GridView.builder(
                                                      padding:
                                                          EdgeInsets.fromLTRB(
                                                        0,
                                                        0,
                                                        0,
                                                        100.0,
                                                      ),
                                                      gridDelegate:
                                                          SliverGridDelegateWithFixedCrossAxisCount(
                                                        crossAxisCount: 2,
                                                        crossAxisSpacing: 10.0,
                                                        mainAxisSpacing: 30.0,
                                                        childAspectRatio: 0.56,
                                                      ),
                                                      scrollDirection:
                                                          Axis.vertical,
                                                      itemCount:
                                                          gridViewProductsWithDetailsRowList
                                                              .length,
                                                      itemBuilder: (context,
                                                          gridViewIndex) {
                                                        final gridViewProductsWithDetailsRow =
                                                            gridViewProductsWithDetailsRowList[
                                                                gridViewIndex];
                                                        return ProductComponentWidget(
                                                          key: Key(
                                                              'Key3ym_${gridViewIndex}_of_${gridViewProductsWithDetailsRowList.length}'),
                                                          productRow:
                                                              gridViewProductsWithDetailsRow,
                                                          cartItemsRows:
                                                              cartItemsCartItemsDetailsRowList,
                                                          currencyRate:
                                                              constantsConstantsRow!
                                                                  .bynRubRate,
                                                          addToCart: () async {
                                                            if (loggedIn) {
                                                              if (gridViewProductsWithDetailsRow
                                                                      .countInStock! >
                                                                  0) {
                                                                _model.newItem =
                                                                    await CartItemsTable()
                                                                        .insert({
                                                                  'name':
                                                                      gridViewProductsWithDetailsRow
                                                                          .name,
                                                                  'count': 1,
                                                                  'user_id':
                                                                      currentUserUid,
                                                                  'weight':
                                                                      gridViewProductsWithDetailsRow
                                                                          .weight,
                                                                  'product_id':
                                                                      gridViewProductsWithDetailsRow
                                                                          .id,
                                                                  'color':
                                                                      '${gridViewProductsWithDetailsRow.subcategoryName} ${gridViewProductsWithDetailsRow.color}',
                                                                  'cover':
                                                                      gridViewProductsWithDetailsRow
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
                                                                              gridViewProductsWithDetailsRow.discountPrice!,
                                                                              constantsConstantsRow.bynRubRate)
                                                                          .toDouble(),
                                                                      'sum_position_cur': functions
                                                                          .getRoublePrice(
                                                                              gridViewProductsWithDetailsRow.discountPrice!,
                                                                              constantsConstantsRow.bynRubRate)
                                                                          .toDouble(),
                                                                      'currency_code':
                                                                          'RUB',
                                                                      'price_full_cur': functions
                                                                          .getRoublePrice(
                                                                              gridViewProductsWithDetailsRow.priceBel!,
                                                                              constantsConstantsRow.bynRubRate)
                                                                          .toDouble(),
                                                                      'sum_pos_full_cur': functions
                                                                          .getRoublePrice(
                                                                              gridViewProductsWithDetailsRow.priceBel!,
                                                                              constantsConstantsRow.bynRubRate)
                                                                          .toDouble(),
                                                                    },
                                                                    matchingRows:
                                                                        (rows) =>
                                                                            rows.eqOrNull(
                                                                      'id',
                                                                      _model
                                                                          .newItem
                                                                          ?.id,
                                                                    ),
                                                                  );
                                                                }
                                                                safeSetState(() =>
                                                                    _model.requestCompleter =
                                                                        null);
                                                                await _model
                                                                    .waitForRequestCompleted();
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
                                                                        gridViewProductsWithDetailsRow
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
                                                                        gridViewProductsWithDetailsRow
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
                                                                                FFAppState().removeFromWaitlist(gridViewProductsWithDetailsRow.id!);
                                                                                _model.waitItem = await WaitlistTable().queryRows(
                                                                                  queryFn: (q) => q
                                                                                      .eqOrNull(
                                                                                        'user_id',
                                                                                        currentUserUid,
                                                                                      )
                                                                                      .eqOrNull(
                                                                                        'product_id',
                                                                                        gridViewProductsWithDetailsRow.id,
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
                                                                                FFAppState().addToWaitlist(gridViewProductsWithDetailsRow.id!);
                                                                                safeSetState(() {});
                                                                                await WaitlistTable().insert({
                                                                                  'product_id': gridViewProductsWithDetailsRow.id,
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
                                                              if (gridViewProductsWithDetailsRow
                                                                      .countInStock! >
                                                                  0) {
                                                                _model.newItemGuest =
                                                                    await CartItemsTable()
                                                                        .insert({
                                                                  'name':
                                                                      gridViewProductsWithDetailsRow
                                                                          .name,
                                                                  'count': 1,
                                                                  'price':
                                                                      gridViewProductsWithDetailsRow
                                                                          .discountPrice,
                                                                  'sum_position': 1 *
                                                                      (gridViewProductsWithDetailsRow
                                                                          .discountPrice!),
                                                                  'user_id':
                                                                      FFAppState()
                                                                          .guestUid,
                                                                  'weight':
                                                                      gridViewProductsWithDetailsRow
                                                                          .weight,
                                                                  'product_id':
                                                                      gridViewProductsWithDetailsRow
                                                                          .id,
                                                                  'color':
                                                                      gridViewProductsWithDetailsRow
                                                                          .color,
                                                                  'cover':
                                                                      gridViewProductsWithDetailsRow
                                                                          .photo,
                                                                  'price_full':
                                                                      gridViewProductsWithDetailsRow
                                                                          .priceBel,
                                                                  'sum_position_full':
                                                                      gridViewProductsWithDetailsRow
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
                                                                              gridViewProductsWithDetailsRow.discountPrice!,
                                                                              constantsConstantsRow.bynRubRate)
                                                                          .toDouble(),
                                                                      'sum_position_cur': functions
                                                                          .getRoublePrice(
                                                                              gridViewProductsWithDetailsRow.discountPrice!,
                                                                              constantsConstantsRow.bynRubRate)
                                                                          .toDouble(),
                                                                      'currency_code':
                                                                          'RUB',
                                                                      'price_full_cur': functions
                                                                          .getRoublePrice(
                                                                              gridViewProductsWithDetailsRow.priceBel!,
                                                                              constantsConstantsRow.bynRubRate)
                                                                          .toDouble(),
                                                                      'sum_pos_full_cur': functions
                                                                          .getRoublePrice(
                                                                              gridViewProductsWithDetailsRow.priceBel!,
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
                                                                    _model.requestCompleter =
                                                                        null);
                                                                await _model
                                                                    .waitForRequestCompleted();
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
                                                                        gridViewProductsWithDetailsRow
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
                                                          removeCart: () async {
                                                            safeSetState(() =>
                                                                _model.requestCompleter =
                                                                    null);
                                                            await _model
                                                                .waitForRequestCompleted();
                                                            await CartItemsTable()
                                                                .delete(
                                                              matchingRows:
                                                                  (rows) => rows
                                                                      .eqOrNull(
                                                                'id',
                                                                cartItemsCartItemsDetailsRowList
                                                                    .where((e) =>
                                                                        e.productId ==
                                                                        gridViewProductsWithDetailsRow
                                                                            .id)
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.id,
                                                              ),
                                                            );
                                                            safeSetState(() =>
                                                                _model.requestCompleter =
                                                                    null);
                                                            await _model
                                                                .waitForRequestCompleted();
                                                            await Future
                                                                .delayed(
                                                              Duration(
                                                                milliseconds:
                                                                    200,
                                                              ),
                                                            );
                                                            _model.cartItemsCount =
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
                                                                    gridViewProductsWithDetailsRow
                                                                        .id!);
                                                            FFAppState()
                                                                    .cartItemsCount =
                                                                _model
                                                                    .cartItemsCount!
                                                                    .firstOrNull!
                                                                    .cartItems!;
                                                            safeSetState(() {});

                                                            safeSetState(() {});
                                                          },
                                                          favorite: () async {
                                                            FFAppState()
                                                                .removeFromFavorites(
                                                                    gridViewProductsWithDetailsRow
                                                                        .id!);
                                                            safeSetState(() {});
                                                          },
                                                          unfavorite: () async {
                                                            FFAppState()
                                                                .addToFavorites(
                                                                    gridViewProductsWithDetailsRow
                                                                        .id!);
                                                            safeSetState(() {});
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
                                                                          SucProductInFavoriteWidget(
                                                                        productID:
                                                                            gridViewProductsWithDetailsRow.id!,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                );
                                                              },
                                                            ).then((value) =>
                                                                safeSetState(
                                                                    () {}));
                                                          },
                                                          removeWaitlist:
                                                              () async {
                                                            if (loggedIn) {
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
                                                                              'Вы отслеживаете данный товар',
                                                                          buttonTxt:
                                                                              'Не отслеживать',
                                                                          action:
                                                                              () async {
                                                                            FFAppState().removeFromWaitlist(gridViewProductsWithDetailsRow.id!);
                                                                            _model.waitItemProductList =
                                                                                await WaitlistTable().queryRows(
                                                                              queryFn: (q) => q
                                                                                  .eqOrNull(
                                                                                    'user_id',
                                                                                    currentUserUid,
                                                                                  )
                                                                                  .eqOrNull(
                                                                                    'product_id',
                                                                                    gridViewProductsWithDetailsRow.id,
                                                                                  ),
                                                                            );
                                                                            await WaitlistTable().delete(
                                                                              matchingRows: (rows) => rows.eqOrNull(
                                                                                'id',
                                                                                _model.waitItemProductList?.firstOrNull?.id,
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
                                                                            ).then((value) =>
                                                                                safeSetState(() {}));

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
                                                                              'Войдите, чтобы отслеживать товар.',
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

                                                            safeSetState(() {});
                                                          },
                                                          addWaitlist:
                                                              () async {
                                                            if (loggedIn) {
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
                                                                              'Товар не в наличии. Следить за поступлением?',
                                                                          buttonTxt:
                                                                              'Следить',
                                                                          action:
                                                                              () async {
                                                                            FFAppState().addToWaitlist(gridViewProductsWithDetailsRow.id!);
                                                                            safeSetState(() {});
                                                                            await WaitlistTable().insert({
                                                                              'product_id': gridViewProductsWithDetailsRow.id,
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
                                                                              'Войдите, чтобы отслеживать товар.',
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
                                      );
                                    },
                                  ),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ].divide(SizedBox(height: 14.0)),
                  ),
                ),
              ),
              Container(
                height: MediaQuery.sizeOf(context).height * 0.075,
                decoration: BoxDecoration(),
                child: wrapWithModel(
                  model: _model.navBarModel,
                  updateCallback: () => safeSetState(() {}),
                  child: NavBarWidget(
                    index: 0,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
