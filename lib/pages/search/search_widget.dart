import '/auth/firebase_auth/auth_util.dart';
import '/backend/schema/enums/enums.dart';
import '/backend/supabase/supabase.dart';
import '/components/empty_state_bern/empty_state_bern_widget.dart';
import '/components/nav_bar/nav_bar_widget.dart';
import '/components/product_component/product_component_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/success/suc_element/suc_element_widget.dart';
import '/success/suc_product_in_cart/suc_product_in_cart_widget.dart';
import '/warning/warn_element_button/warn_element_button_widget.dart';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'dart:async';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'search_model.dart';
import '/shared/index.dart';
export 'search_model.dart';

class SearchWidget extends StatefulWidget {
  const SearchWidget({super.key});

  static String routeName = 'Search';
  static String routePath = '/search';

  @override
  State<SearchWidget> createState() => _SearchWidgetState();
}

class _SearchWidgetState extends State<SearchWidget> {
  late SearchModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SearchModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      Function() _navigate = () {};
      safeSetState(() => _model.requestCompleter = null);
      await _model.waitForRequestCompleted();

      safeSetState(() {});
      await actions.lockOrientation();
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

    _model.searchFieldTextController ??= TextEditingController();
    _model.searchFieldFocusNode ??= FocusNode();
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
          title: Text(
            'ПОИСК',
            style: FlutterFlowTheme.of(context).labelSmall.override(
                  font: GoogleFonts.tenorSans(
                    fontWeight: FontWeight.normal,
                    fontStyle:
                        FlutterFlowTheme.of(context).labelSmall.fontStyle,
                  ),
                  color: FlutterFlowTheme.of(context).primaryText,
                  fontSize: 14.0,
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.normal,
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
                height: MediaQuery.sizeOf(context).height * 0.79,
                decoration: BoxDecoration(),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(20.0, 0.0, 20.0, 0.0),
                      child: Container(
                        width: MediaQuery.sizeOf(context).width * 1.0,
                        decoration: BoxDecoration(),
                        child: Stack(
                          children: [
                            TextFormField(
                              controller: _model.searchFieldTextController,
                              focusNode: _model.searchFieldFocusNode,
                              onChanged: (_) => EasyDebounce.debounce(
                                '_model.searchFieldTextController',
                                Duration(milliseconds: 2000),
                                () async {
                                  _model.isSearch = true;
                                  safeSetState(() {});
                                },
                              ),
                              autofocus: false,
                              obscureText: false,
                              decoration: InputDecoration(
                                isDense: true,
                                labelStyle: FlutterFlowTheme.of(context)
                                    .labelMedium
                                    .override(
                                      fontFamily: FlutterFlowTheme.of(context)
                                          .labelMediumFamily,
                                      letterSpacing: 0.0,
                                      useGoogleFonts:
                                          !FlutterFlowTheme.of(context)
                                              .labelMediumIsCustom,
                                    ),
                                hintText: 'Введите название',
                                hintStyle: FlutterFlowTheme.of(context)
                                    .labelMedium
                                    .override(
                                      fontFamily: FlutterFlowTheme.of(context)
                                          .labelMediumFamily,
                                      letterSpacing: 0.0,
                                      useGoogleFonts:
                                          !FlutterFlowTheme.of(context)
                                              .labelMediumIsCustom,
                                    ),
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Color(0x00000000),
                                    width: 1.0,
                                  ),
                                  borderRadius: BorderRadius.circular(8.0),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Color(0x00000000),
                                    width: 1.0,
                                  ),
                                  borderRadius: BorderRadius.circular(8.0),
                                ),
                                errorBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: FlutterFlowTheme.of(context).error,
                                    width: 1.0,
                                  ),
                                  borderRadius: BorderRadius.circular(8.0),
                                ),
                                focusedErrorBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: FlutterFlowTheme.of(context).error,
                                    width: 1.0,
                                  ),
                                  borderRadius: BorderRadius.circular(8.0),
                                ),
                                filled: true,
                                fillColor: FlutterFlowTheme.of(context)
                                    .primaryBackground,
                              ),
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    fontFamily: FlutterFlowTheme.of(context)
                                        .bodyMediumFamily,
                                    letterSpacing: 0.0,
                                    useGoogleFonts:
                                        !FlutterFlowTheme.of(context)
                                            .bodyMediumIsCustom,
                                  ),
                              maxLength: 100,
                              maxLengthEnforcement:
                                  MaxLengthEnforcement.enforced,
                              buildCounter: (context,
                                      {required currentLength,
                                      required isFocused,
                                      maxLength}) =>
                                  null,
                              cursorColor:
                                  FlutterFlowTheme.of(context).primaryText,
                              enableInteractiveSelection: true,
                              validator: _model
                                  .searchFieldTextControllerValidator
                                  .asValidator(context),
                            ),
                            Align(
                              alignment: AlignmentDirectional(1.0, 0.0),
                              child: FlutterFlowIconButton(
                                borderRadius: 8.0,
                                buttonSize: 40.0,
                                icon: Icon(
                                  Icons.close,
                                  color: FlutterFlowTheme.of(context)
                                      .secondaryText,
                                  size: 24.0,
                                ),
                                onPressed: () async {
                                  safeSetState(() {
                                    _model.searchFieldTextController?.clear();
                                  });
                                  _model.isSearch = false;
                                  safeSetState(() {});
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 20.0, 0.0, 0.0),
                      child: FutureBuilder<List<CartItemsDetailsRow>>(
                        future: (_model.requestCompleter ??=
                                Completer<List<CartItemsDetailsRow>>()
                                  ..complete(CartItemsDetailsTable().queryRows(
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
                          List<CartItemsDetailsRow>
                              cartItemsCartItemsDetailsRowList = snapshot.data!;

                          return Container(
                            width: MediaQuery.sizeOf(context).width * 1.0,
                            height: MediaQuery.sizeOf(context).height * 0.71,
                            decoration: BoxDecoration(
                              color: FlutterFlowTheme.of(context)
                                  .secondaryBackground,
                            ),
                            child: FutureBuilder<List<CurrencyRatesRow>>(
                              future: AppQueryCache.instance.getOrFetch('currency_rates_single', () => CurrencyRatesTable().querySingleRow(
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
                                List<CurrencyRatesRow>
                                    constantsCurrencyRatesRowList =
                                    snapshot.data!;

                                final constantsCurrencyRatesRow =
                                    constantsCurrencyRatesRowList.isNotEmpty
                                        ? constantsCurrencyRatesRowList.first
                                        : null;

                                return Container(
                                  decoration: BoxDecoration(),
                                  child: FutureBuilder<
                                      List<ProductsWithDetailsRow>>(
                                    future: AppQueryCache.instance.getOrFetch(
                                      'products_active_sort_order',
                                      () => ProductsWithDetailsTable().queryRows(
                                        queryFn: (q) => q
                                            .eqOrNull(
                                              'status',
                                              ProductStatus.active.name,
                                            )
                                            .order('sort_order', ascending: true),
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
                                              valueColor:
                                                  AlwaysStoppedAnimation<Color>(
                                                Color(0xFFCD8882),
                                              ),
                                            ),
                                          ),
                                        );
                                      }
                                      List<ProductsWithDetailsRow>
                                          productsProductsWithDetailsRowList =
                                          snapshot.data!;

                                      return Container(
                                        decoration: BoxDecoration(
                                          color: FlutterFlowTheme.of(context)
                                              .primaryBackground,
                                        ),
                                        child: Builder(
                                          builder: (context) {
                                            if (_model.isSearch) {
                                              return Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        20.0, 0.0, 20.0, 0.0),
                                                child: Builder(
                                                  builder: (context) {
                                                    final searchList = functions
                                                            .searchProductView(
                                                                _model
                                                                    .searchFieldTextController
                                                                    .text,
                                                                productsProductsWithDetailsRowList
                                                                    .toList())
                                                            ?.toList() ??
                                                        [];
                                                    if (searchList.isEmpty) {
                                                      return EmptyStateBernWidget(
                                                        title:
                                                            'Ничего не найдено…пока',
                                                        body:
                                                            'Попробуйте изменить запрос или посмотреть другие категории. Возможно, самое интересное еще впереди',
                                                      );
                                                    }

                                                    return GridView.builder(
                                                      padding:
                                                          EdgeInsets.fromLTRB(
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
                                                        childAspectRatio: 0.56,
                                                      ),
                                                      scrollDirection:
                                                          Axis.vertical,
                                                      itemCount:
                                                          searchList.length,
                                                      itemBuilder: (context,
                                                          searchListIndex) {
                                                        final searchListItem =
                                                            searchList[
                                                                searchListIndex];
                                                        return ProductComponentWidget(
                                                          key: Key(
                                                              'Keyff2_${searchListIndex}_of_${searchList.length}'),
                                                          productRow:
                                                              searchListItem,
                                                          cartItemsRows:
                                                              cartItemsCartItemsDetailsRowList,
                                                          currencyRate:
                                                              constantsCurrencyRatesRow!
                                                                  .rate,
                                                          addToCart: () async {
                                                            if (loggedIn) {
                                                              if (searchListItem
                                                                      .countInStock! >
                                                                  0) {
                                                                _model.newItemSearch =
                                                                    await CartItemsTable()
                                                                        .insert({
                                                                  'name':
                                                                      searchListItem
                                                                          .name,
                                                                  'count': 1,
                                                                  'user_id':
                                                                      currentUserUid,
                                                                  'weight':
                                                                      searchListItem
                                                                          .weight,
                                                                  'product_id':
                                                                      searchListItem
                                                                          .id,
                                                                  'color':
                                                                      searchListItem
                                                                          .color,
                                                                  'cover':
                                                                      searchListItem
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
                                                                              searchListItem.discountPrice!,
                                                                              constantsCurrencyRatesRow.rate)
                                                                          .toDouble(),
                                                                      'sum_position_cur': functions
                                                                          .getRoublePrice(
                                                                              searchListItem.discountPrice!,
                                                                              constantsCurrencyRatesRow.rate)
                                                                          .toDouble(),
                                                                      'currency_code':
                                                                          'RUB',
                                                                      'price_full_cur': functions
                                                                          .getRoublePrice(
                                                                              searchListItem.priceBel!,
                                                                              constantsCurrencyRatesRow.rate)
                                                                          .toDouble(),
                                                                      'sum_pos_full_cur': functions
                                                                          .getRoublePrice(
                                                                              searchListItem.priceBel!,
                                                                              constantsCurrencyRatesRow.rate)
                                                                          .toDouble(),
                                                                    },
                                                                    matchingRows:
                                                                        (rows) =>
                                                                            rows.eqOrNull(
                                                                      'id',
                                                                      _model
                                                                          .newItemSearch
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
                                                                _model.cartItemsCount7 =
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
                                                                        searchListItem
                                                                            .id!);
                                                                FFAppState().cartItemsCount = _model
                                                                    .cartItemsCount7!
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
                                                                          0x00FCFBFB),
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
                                                                                _model.newItemSearch!,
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
                                                                        searchListItem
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
                                                                                FFAppState().removeFromWaitlist(searchListItem.id!);
                                                                                _model.waitItem = await WaitlistTable().queryRows(
                                                                                  queryFn: (q) => q
                                                                                      .eqOrNull(
                                                                                        'user_id',
                                                                                        currentUserUid,
                                                                                      )
                                                                                      .eqOrNull(
                                                                                        'product_id',
                                                                                        searchListItem.id,
                                                                                      ),
                                                                                );
                                                                                await WaitlistTable().delete(
                                                                                  matchingRows: (rows) => rows.eqOrNull(
                                                                                    'id',
                                                                                    _model.waitItem1?.firstOrNull?.id,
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
                                                                                FFAppState().addToWaitlist(searchListItem.id!);
                                                                                safeSetState(() {});
                                                                                await WaitlistTable().insert({
                                                                                  'product_id': searchListItem.id,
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
                                                              if (searchListItem
                                                                      .countInStock! >
                                                                  0) {
                                                                _model.newItemSearchGuest =
                                                                    await CartItemsTable()
                                                                        .insert({
                                                                  'name':
                                                                      searchListItem
                                                                          .name,
                                                                  'count': 1,
                                                                  'price':
                                                                      searchListItem
                                                                          .discountPrice,
                                                                  'sum_position': 1 *
                                                                      (searchListItem
                                                                          .discountPrice!),
                                                                  'user_id':
                                                                      FFAppState()
                                                                          .guestUid,
                                                                  'weight':
                                                                      searchListItem
                                                                          .weight,
                                                                  'product_id':
                                                                      searchListItem
                                                                          .id,
                                                                  'color':
                                                                      searchListItem
                                                                          .color,
                                                                  'cover':
                                                                      searchListItem
                                                                          .photo,
                                                                  'price_full':
                                                                      searchListItem
                                                                          .priceBel,
                                                                  'sum_position_full':
                                                                      searchListItem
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
                                                                              searchListItem.discountPrice!,
                                                                              constantsCurrencyRatesRow.rate)
                                                                          .toDouble(),
                                                                      'sum_position_cur': functions
                                                                          .getRoublePrice(
                                                                              searchListItem.discountPrice!,
                                                                              constantsCurrencyRatesRow.rate)
                                                                          .toDouble(),
                                                                      'currency_code':
                                                                          'RUB',
                                                                      'price_full_cur': functions
                                                                          .getRoublePrice(
                                                                              searchListItem.priceBel!,
                                                                              constantsCurrencyRatesRow.rate)
                                                                          .toDouble(),
                                                                      'sum_pos_full_cur': functions
                                                                          .getRoublePrice(
                                                                              searchListItem.priceBel!,
                                                                              constantsCurrencyRatesRow.rate)
                                                                          .toDouble(),
                                                                    },
                                                                    matchingRows:
                                                                        (rows) =>
                                                                            rows.eqOrNull(
                                                                      'id',
                                                                      _model
                                                                          .newItemSearchGuest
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
                                                                _model.cartItemsCountGuestSearch =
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
                                                                        searchListItem
                                                                            .id!);
                                                                FFAppState().cartItemsCount = _model
                                                                    .cartItemsCountGuestSearch!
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
                                                                          0x00FCFBFB),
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
                                                                                _model.newItemSearchGuest!,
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
                                                                                'Товар не в наличии. Войдите, чтобы отслеживать товар',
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
                                                                        searchListItem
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
                                                            _model.cartItemsCount8 =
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
                                                                    searchListItem
                                                                        .id!);
                                                            FFAppState()
                                                                    .cartItemsCount =
                                                                _model
                                                                    .cartItemsCount8!
                                                                    .firstOrNull!
                                                                    .cartItems!;
                                                            safeSetState(() {});

                                                            safeSetState(() {});
                                                          },
                                                          favorite: () async {
                                                            FFAppState()
                                                                .removeFromFavorites(
                                                                    searchListItem
                                                                        .id!);
                                                            safeSetState(() {});
                                                          },
                                                          unfavorite: () async {
                                                            FFAppState()
                                                                .removeFromFavorites(
                                                                    searchListItem
                                                                        .id!);
                                                            safeSetState(() {});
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
                                                                            FFAppState().removeFromWaitlist(searchListItem.id!);
                                                                            _model.waitItemSearch =
                                                                                await WaitlistTable().queryRows(
                                                                              queryFn: (q) => q
                                                                                  .eqOrNull(
                                                                                    'user_id',
                                                                                    currentUserUid,
                                                                                  )
                                                                                  .eqOrNull(
                                                                                    'product_id',
                                                                                    searchListItem.id,
                                                                                  ),
                                                                            );
                                                                            await WaitlistTable().delete(
                                                                              matchingRows: (rows) => rows.eqOrNull(
                                                                                'id',
                                                                                _model.waitItemSearch?.firstOrNull?.id,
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
                                                                            FFAppState().addToWaitlist(searchListItem.id!);
                                                                            safeSetState(() {});
                                                                            await WaitlistTable().insert({
                                                                              'product_id': searchListItem.id,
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
                                            } else {
                                              return Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        20.0, 0.0, 20.0, 0.0),
                                                child: Builder(
                                                  builder: (context) {
                                                    final fullList =
                                                        productsProductsWithDetailsRowList
                                                            .toList();

                                                    return GridView.builder(
                                                      padding:
                                                          EdgeInsets.fromLTRB(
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
                                                        childAspectRatio: 0.56,
                                                      ),
                                                      scrollDirection:
                                                          Axis.vertical,
                                                      itemCount:
                                                          fullList.length,
                                                      itemBuilder: (context,
                                                          fullListIndex) {
                                                        final fullListItem =
                                                            fullList[
                                                                fullListIndex];
                                                        return ProductComponentWidget(
                                                          key: Key(
                                                              'Keypox_${fullListIndex}_of_${fullList.length}'),
                                                          productRow:
                                                              fullListItem,
                                                          cartItemsRows:
                                                              cartItemsCartItemsDetailsRowList,
                                                          currencyRate:
                                                              constantsCurrencyRatesRow!
                                                                  .rate,
                                                          addToCart: () async {
                                                            if (loggedIn) {
                                                              if (fullListItem
                                                                      .countInStock! >
                                                                  0) {
                                                                _model.newItem =
                                                                    await CartItemsTable()
                                                                        .insert({
                                                                  'name':
                                                                      fullListItem
                                                                          .name,
                                                                  'count': 1,
                                                                  'user_id':
                                                                      currentUserUid,
                                                                  'weight':
                                                                      fullListItem
                                                                          .weight,
                                                                  'product_id':
                                                                      fullListItem
                                                                          .id,
                                                                  'color':
                                                                      fullListItem
                                                                          .color,
                                                                  'cover':
                                                                      fullListItem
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
                                                                              fullListItem.discountPrice!,
                                                                              constantsCurrencyRatesRow.rate)
                                                                          .toDouble(),
                                                                      'sum_position_cur': functions
                                                                          .getRoublePrice(
                                                                              fullListItem.discountPrice!,
                                                                              constantsCurrencyRatesRow.rate)
                                                                          .toDouble(),
                                                                      'currency_code':
                                                                          'RUB',
                                                                      'price_full_cur': functions
                                                                          .getRoublePrice(
                                                                              fullListItem.priceBel!,
                                                                              constantsCurrencyRatesRow.rate)
                                                                          .toDouble(),
                                                                      'sum_pos_full_cur': functions
                                                                          .getRoublePrice(
                                                                              fullListItem.priceBel!,
                                                                              constantsCurrencyRatesRow.rate)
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
                                                                _model.cartItemsCount3 =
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
                                                                        fullListItem
                                                                            .id!);
                                                                FFAppState().cartItemsCount = _model
                                                                    .cartItemsCount3!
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
                                                                          0x7FFCFBFB),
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
                                                                        fullListItem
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
                                                                                FFAppState().removeFromWaitlist(fullListItem.id!);
                                                                                _model.waitItem1 = await WaitlistTable().queryRows(
                                                                                  queryFn: (q) => q
                                                                                      .eqOrNull(
                                                                                        'user_id',
                                                                                        currentUserUid,
                                                                                      )
                                                                                      .eqOrNull(
                                                                                        'product_id',
                                                                                        fullListItem.id,
                                                                                      ),
                                                                                );
                                                                                await WaitlistTable().delete(
                                                                                  matchingRows: (rows) => rows.eqOrNull(
                                                                                    'id',
                                                                                    _model.waitItem1?.firstOrNull?.id,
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
                                                                                FFAppState().addToWaitlist(fullListItem.id!);
                                                                                safeSetState(() {});
                                                                                await WaitlistTable().insert({
                                                                                  'product_id': fullListItem.id,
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
                                                              if (fullListItem
                                                                      .countInStock! >
                                                                  0) {
                                                                _model.newItemGuestFullList =
                                                                    await CartItemsTable()
                                                                        .insert({
                                                                  'name':
                                                                      fullListItem
                                                                          .name,
                                                                  'count': 1,
                                                                  'price':
                                                                      fullListItem
                                                                          .discountPrice,
                                                                  'sum_position': 1 *
                                                                      (fullListItem
                                                                          .discountPrice!),
                                                                  'user_id':
                                                                      FFAppState()
                                                                          .guestUid,
                                                                  'weight':
                                                                      fullListItem
                                                                          .weight,
                                                                  'product_id':
                                                                      fullListItem
                                                                          .id,
                                                                  'color':
                                                                      fullListItem
                                                                          .color,
                                                                  'cover':
                                                                      fullListItem
                                                                          .photo,
                                                                  'price_full':
                                                                      fullListItem
                                                                          .priceBel,
                                                                  'sum_position_full':
                                                                      fullListItem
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
                                                                              fullListItem.discountPrice!,
                                                                              constantsCurrencyRatesRow.rate)
                                                                          .toDouble(),
                                                                      'sum_position_cur': functions
                                                                          .getRoublePrice(
                                                                              fullListItem.discountPrice!,
                                                                              constantsCurrencyRatesRow.rate)
                                                                          .toDouble(),
                                                                      'currency_code':
                                                                          'RUB',
                                                                      'price_full_cur': functions
                                                                          .getRoublePrice(
                                                                              fullListItem.priceBel!,
                                                                              constantsCurrencyRatesRow.rate)
                                                                          .toDouble(),
                                                                      'sum_pos_full_cur': functions
                                                                          .getRoublePrice(
                                                                              fullListItem.priceBel!,
                                                                              constantsCurrencyRatesRow.rate)
                                                                          .toDouble(),
                                                                    },
                                                                    matchingRows:
                                                                        (rows) =>
                                                                            rows.eqOrNull(
                                                                      'id',
                                                                      _model
                                                                          .newItemGuestFullList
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
                                                                _model.cartItemsCountGuestFullList =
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
                                                                        fullListItem
                                                                            .id!);
                                                                FFAppState().cartItemsCount = _model
                                                                    .cartItemsCountGuestFullList!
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
                                                                          0x7FFCFBFB),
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
                                                                                _model.newItemGuestFullList!,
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
                                                                                'Товар не в наличии. Войдите, чтобы отслеживать товар',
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
                                                                        fullListItem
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
                                                            _model.cartItemsCount6 =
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
                                                                    fullListItem
                                                                        .id!);
                                                            FFAppState()
                                                                    .cartItemsCount =
                                                                _model
                                                                    .cartItemsCount6!
                                                                    .firstOrNull!
                                                                    .cartItems!;
                                                            safeSetState(() {});

                                                            safeSetState(() {});
                                                          },
                                                          favorite: () async {
                                                            FFAppState()
                                                                .removeFromFavorites(
                                                                    fullListItem
                                                                        .id!);
                                                            safeSetState(() {});
                                                          },
                                                          unfavorite: () async {
                                                            FFAppState()
                                                                .addToFavorites(
                                                                    fullListItem
                                                                        .id!);
                                                            safeSetState(() {});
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
                                                                            FFAppState().removeFromWaitlist(fullListItem.id!);
                                                                            _model.waitItemFullList =
                                                                                await WaitlistTable().queryRows(
                                                                              queryFn: (q) => q
                                                                                  .eqOrNull(
                                                                                    'user_id',
                                                                                    currentUserUid,
                                                                                  )
                                                                                  .eqOrNull(
                                                                                    'product_id',
                                                                                    fullListItem.id,
                                                                                  ),
                                                                            );
                                                                            await WaitlistTable().delete(
                                                                              matchingRows: (rows) => rows.eqOrNull(
                                                                                'id',
                                                                                _model.waitItemFullList?.firstOrNull?.id,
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
                                                                            FFAppState().addToWaitlist(fullListItem.id!);
                                                                            safeSetState(() {});
                                                                            await WaitlistTable().insert({
                                                                              'product_id': fullListItem.id,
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
                                            }
                                          },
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
                    ),
                  ],
                ),
              ),
              Container(
                height: MediaQuery.sizeOf(context).height * 0.075,
                decoration: BoxDecoration(
                  color: FlutterFlowTheme.of(context).primaryText,
                ),
                child: wrapWithModel(
                  model: _model.navBarModel,
                  updateCallback: () => safeSetState(() {}),
                  child: NavBarWidget(
                    index: 2,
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
