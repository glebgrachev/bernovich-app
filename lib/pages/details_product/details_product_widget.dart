import '/auth/firebase_auth/auth_util.dart';
import '/backend/schema/enums/enums.dart';
import '/backend/supabase/supabase.dart';
import '/components/nav_bar/nav_bar_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/shared/index.dart';
import '/success/suc_element/suc_element_widget.dart';
import '/success/suc_product_in_cart/suc_product_in_cart_widget.dart';
import '/warning/warn_element_button/warn_element_button_widget.dart';
import 'dart:async';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart'
    as smooth_page_indicator;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'details_product_model.dart';
export 'details_product_model.dart';

class DetailsProductWidget extends StatefulWidget {
  const DetailsProductWidget({
    super.key,
    required this.productID,
  });

  final int? productID;

  static String routeName = 'DetailsProduct';
  static String routePath = '/detailsProduct';

  @override
  State<DetailsProductWidget> createState() => _DetailsProductWidgetState();
}

class _DetailsProductWidgetState extends State<DetailsProductWidget> {
  late DetailsProductModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();
  late StreamSubscription<bool> _keyboardVisibilitySubscription;
  bool _isKeyboardVisible = false;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => DetailsProductModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      if (FFAppState().cartItems.contains(widget.productID) == true) {
        _model.cartItems = await CartItemsDetailsTable().queryRows(
          queryFn: (q) => q
              .eqOrNull(
                'user_id',
                loggedIn ? currentUserUid : FFAppState().guestUid,
              )
              .eqOrNull(
                'product_id',
                widget.productID,
              ),
        );
        final firstCartItem = _model.cartItems?.firstOrNull;
        _model.cartItem = firstCartItem;
        if (firstCartItem != null) {
          _model.count = firstCartItem.count ?? 1;
          _model.sumPosition = firstCartItem.sumPosition ?? 0.0;
          _model.sumPositionFullprice = double.parse(
              (_model.count * (firstCartItem.priceFull ?? 0.0))
                  .toStringAsFixed(2));
          _model.sumPositionRub = firstCartItem.sumPositionCur;
          _model.sumPosFullRub = firstCartItem.sumPosFullCur;
        }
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
              context.safePop();
            },
          ),
          actions: [],
          centerTitle: false,
          elevation: 0.0,
        ),
        body: Container(
          width: MediaQuery.sizeOf(context).width * 1.0,
          height: MediaQuery.sizeOf(context).height * 0.9,
          decoration: BoxDecoration(),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              FutureBuilder<List<ProductsWithDetailsRow>>(
                future: (_model.requestCompleter ??=
                        Completer<List<ProductsWithDetailsRow>>()
                          ..complete(ProductsWithDetailsTable().querySingleRow(
                            queryFn: (q) => q.eqOrNull(
                              'id',
                              widget.productID,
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
                  List<ProductsWithDetailsRow>
                      productProductsWithDetailsRowList = snapshot.data!;

                  final productProductsWithDetailsRow =
                      productProductsWithDetailsRowList.isNotEmpty
                          ? productProductsWithDetailsRowList.first
                          : null;

                  return Container(
                    height: MediaQuery.sizeOf(context).height * 0.79,
                    decoration: BoxDecoration(),
                    child: Stack(
                      children: [
                        SingleChildScrollView(
                          controller: _model.mainScrollController,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (valueOrDefault<bool>(
                                      currentUserDocument?.pro, false) ==
                                  false)
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 20.0),
                                  child: AuthUserStreamWidget(
                                    builder: (context) =>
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
                                            proPriceConstantsRowList =
                                            snapshot.data!;

                                        final proPriceConstantsRow =
                                            proPriceConstantsRowList.isNotEmpty
                                                ? proPriceConstantsRowList.first
                                                : null;

                                        return Container(
                                          width:
                                              MediaQuery.sizeOf(context).width *
                                                  1.0,
                                          height: 26.0,
                                          decoration: BoxDecoration(
                                            color: Color(0xFFF9CAC6),
                                            image: DecorationImage(
                                              fit: BoxFit.cover,
                                              image: Image.asset(
                                                'assets/images/ma84k_.png',
                                              ).image,
                                            ),
                                          ),
                                          child: Align(
                                            alignment:
                                                AlignmentDirectional(0.0, 0.0),
                                            child: Builder(
                                              builder: (context) {
                                                if ((valueOrDefault(
                                                            currentUserDocument
                                                                ?.countryIso,
                                                            '') ==
                                                        'RU') ||
                                                    (FFAppState()
                                                            .selectedCountry
                                                            .isoCode ==
                                                        'RU')) {
                                                  return Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(16.0, 0.0,
                                                                16.0, 0.0),
                                                    child: Text(
                                                      'ПО ПОДПИСКЕ PRO СКИДКА ${valueOrDefault<String>(
                                                        formatNumber(
                                                          proPriceConstantsRow
                                                              ?.proDiscount,
                                                          formatType:
                                                              FormatType.custom,
                                                          format: '0',
                                                          locale: '',
                                                        ),
                                                        '40',
                                                      )}% ${valueOrDefault<String>(
                                                        productProductsWithDetailsRow
                                                            ?.shortName,
                                                        'Короткое название',
                                                      )}  - ${functions.getRoublePrice((productProductsWithDetailsRow!.priceBel!) * 0.6, proPriceConstantsRow?.bynRubRate).toString()} RUB',
                                                      textAlign:
                                                          TextAlign.center,
                                                      style:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .override(
                                                                font: GoogleFonts
                                                                    .tenorSans(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                                fontSize: 10.0,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                              ),
                                                    ),
                                                  );
                                                } else {
                                                  return Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(16.0, 0.0,
                                                                16.0, 0.0),
                                                    child: Text(
                                                      'ПО ПОДПИСКЕ PRO СКИДКА ${valueOrDefault<String>(
                                                        formatNumber(
                                                          proPriceConstantsRow
                                                              ?.proDiscount,
                                                          formatType:
                                                              FormatType.custom,
                                                          format: '0',
                                                          locale: '',
                                                        ),
                                                        '40',
                                                      )}% ${valueOrDefault<String>(
                                                        productProductsWithDetailsRow
                                                            ?.shortName,
                                                        'Короткое название',
                                                      )} - ${formatNumber(
                                                        (productProductsWithDetailsRow!
                                                                .priceBel!) *
                                                            0.6,
                                                        formatType:
                                                            FormatType.custom,
                                                        format: '0.00',
                                                        locale: '',
                                                      )} BYN',
                                                      textAlign:
                                                          TextAlign.center,
                                                      style:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .override(
                                                                font: GoogleFonts
                                                                    .tenorSans(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                                fontSize: 10.0,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                              ),
                                                    ),
                                                  );
                                                }
                                              },
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                ),
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    20.0, 0.0, 20.0, 0.0),
                                child: Container(
                                  width: MediaQuery.sizeOf(context).width * 1.0,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(1.0),
                                  ),
                                  child: Builder(
                                    builder: (context) {
                                      final image =
                                          productProductsWithDetailsRow
                                                  ?.imagesList
                                                  .toList() ??
                                              [];

                                      return Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                1.0,
                                        height: 413.0,
                                        child: Stack(
                                          children: [
                                            Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      0.0, 0.0, 0.0, 10.0),
                                              child: PageView.builder(
                                                controller: _model
                                                        .pageViewController ??=
                                                    PageController(
                                                        initialPage: max(
                                                            0,
                                                            min(
                                                                0,
                                                                image.length -
                                                                    1))),
                                                scrollDirection:
                                                    Axis.horizontal,
                                                itemCount: image.length,
                                                itemBuilder:
                                                    (context, imageIndex) {
                                                  final imageItem =
                                                      image[imageIndex];
                                                  return Column(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    children: [
                                                      Stack(
                                                        children: [
                                                          Align(
                                                            alignment:
                                                                AlignmentDirectional(
                                                                    0.0, 0.0),
                                                            child:
                                                                AppNetworkImage(
                                                              imageUrl:
                                                                  imageItem,
                                                              width: MediaQuery.sizeOf(
                                                                          context)
                                                                      .width *
                                                                  1.0,
                                                              height: 374.0,
                                                              fit: BoxFit.cover,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          1.0),
                                                            ),
                                                          ),
                                                          Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            children: [
                                                              if ((productProductsWithDetailsRow!
                                                                          .discount! >
                                                                      0) &&
                                                                  (valueOrDefault<
                                                                              bool>(
                                                                          currentUserDocument
                                                                              ?.pro,
                                                                          false) ==
                                                                      false))
                                                                Align(
                                                                  alignment:
                                                                      AlignmentDirectional(
                                                                          -1.0,
                                                                          -1.0),
                                                                  child:
                                                                      AuthUserStreamWidget(
                                                                    builder:
                                                                        (context) =>
                                                                            Container(
                                                                      width:
                                                                          36.0,
                                                                      height:
                                                                          18.0,
                                                                      decoration:
                                                                          BoxDecoration(
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .secondaryBackground,
                                                                        image:
                                                                            DecorationImage(
                                                                          fit: BoxFit
                                                                              .cover,
                                                                          image:
                                                                              Image.asset(
                                                                            'assets/images/image_3_(41).png',
                                                                          ).image,
                                                                        ),
                                                                      ),
                                                                      child:
                                                                          Align(
                                                                        alignment: AlignmentDirectional(
                                                                            0.0,
                                                                            0.0),
                                                                        child:
                                                                            Text(
                                                                          valueOrDefault<
                                                                              String>(
                                                                            '-${productProductsWithDetailsRow.discount?.toString()}%',
                                                                            '-5%',
                                                                          ),
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .override(
                                                                                fontFamily: FlutterFlowTheme.of(context).bodyMediumFamily,
                                                                                fontSize: 10.0,
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FontWeight.w600,
                                                                                useGoogleFonts: !FlutterFlowTheme.of(context).bodyMediumIsCustom,
                                                                              ),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                              if (productProductsWithDetailsRow
                                                                      .isNew ??
                                                                  true)
                                                                Container(
                                                                  width: 50.0,
                                                                  height: 18.0,
                                                                  decoration:
                                                                      BoxDecoration(
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .secondaryBackground,
                                                                    image:
                                                                        DecorationImage(
                                                                      fit: BoxFit
                                                                          .cover,
                                                                      image: Image
                                                                          .asset(
                                                                        'assets/images/new.png',
                                                                      ).image,
                                                                    ),
                                                                  ),
                                                                ),
                                                              if (productProductsWithDetailsRow
                                                                      .hit ??
                                                                  true)
                                                                Container(
                                                                  width: 50.0,
                                                                  height: 18.0,
                                                                  decoration:
                                                                      BoxDecoration(
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .secondaryBackground,
                                                                    image:
                                                                        DecorationImage(
                                                                      fit: BoxFit
                                                                          .cover,
                                                                      image: Image
                                                                          .asset(
                                                                        'assets/images/hit.png',
                                                                      ).image,
                                                                    ),
                                                                  ),
                                                                ),
                                                              if ((productProductsWithDetailsRow
                                                                          .isPromotional ==
                                                                      true) &&
                                                                  (valueOrDefault<
                                                                              bool>(
                                                                          currentUserDocument
                                                                              ?.pro,
                                                                          false) ==
                                                                      false))
                                                                Expanded(
                                                                  child: Align(
                                                                    alignment:
                                                                        AlignmentDirectional(
                                                                            -1.0,
                                                                            -1.0),
                                                                    child:
                                                                        AuthUserStreamWidget(
                                                                      builder:
                                                                          (context) =>
                                                                              Container(
                                                                        width:
                                                                            60.0,
                                                                        height:
                                                                            18.0,
                                                                        decoration:
                                                                            BoxDecoration(
                                                                          color:
                                                                              FlutterFlowTheme.of(context).secondaryBackground,
                                                                          image:
                                                                              DecorationImage(
                                                                            fit:
                                                                                BoxFit.cover,
                                                                            image:
                                                                                Image.asset(
                                                                              'assets/images/image_3_(41).png',
                                                                            ).image,
                                                                          ),
                                                                        ),
                                                                        child:
                                                                            Align(
                                                                          alignment: AlignmentDirectional(
                                                                              0.0,
                                                                              0.0),
                                                                          child:
                                                                              Text(
                                                                            'Акционный',
                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                  fontFamily: FlutterFlowTheme.of(context).bodyMediumFamily,
                                                                                  fontSize: 10.0,
                                                                                  letterSpacing: 0.0,
                                                                                  fontWeight: FontWeight.w600,
                                                                                  useGoogleFonts: !FlutterFlowTheme.of(context).bodyMediumIsCustom,
                                                                                ),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                            ],
                                                          ),
                                                        ],
                                                      ),
                                                    ],
                                                  );
                                                },
                                              ),
                                            ),
                                            Align(
                                              alignment: AlignmentDirectional(
                                                  0.0, 1.0),
                                              child: Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        0.0, 0.0, 0.0, 10.0),
                                                child: smooth_page_indicator
                                                    .SmoothPageIndicator(
                                                  controller: _model
                                                          .pageViewController ??=
                                                      PageController(
                                                          initialPage: max(
                                                              0,
                                                              min(
                                                                  0,
                                                                  image.length -
                                                                      1))),
                                                  count: image.length,
                                                  axisDirection:
                                                      Axis.horizontal,
                                                  onDotClicked: (i) async {
                                                    await _model
                                                        .pageViewController!
                                                        .animateToPage(
                                                      i,
                                                      duration: Duration(
                                                          milliseconds: 500),
                                                      curve: Curves.ease,
                                                    );
                                                    safeSetState(() {});
                                                  },
                                                  effect: smooth_page_indicator
                                                      .SlideEffect(
                                                    spacing: 8.0,
                                                    radius: 8.0,
                                                    dotWidth: 12.0,
                                                    dotHeight: 2.0,
                                                    dotColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .secondaryText,
                                                    activeDotColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .primaryText,
                                                    paintStyle:
                                                        PaintingStyle.fill,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ),
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 12.0, 0.0, 20.0),
                                child: Container(
                                  width: MediaQuery.sizeOf(context).width * 1.0,
                                  height: 60.0,
                                  decoration: BoxDecoration(),
                                  child: InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      await _model.mainScrollController
                                          ?.animateTo(
                                        0,
                                        duration: Duration(milliseconds: 100),
                                        curve: Curves.ease,
                                      );
                                    },
                                    child: SingleChildScrollView(
                                      scrollDirection: Axis.horizontal,
                                      controller: _model.rowController,
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          FutureBuilder<
                                              List<ProductsWithDetailsRow>>(
                                            future: ProductsWithDetailsTable()
                                                .querySingleRow(
                                              queryFn: (q) => q
                                                  .eqOrNull(
                                                    'subcategory',
                                                    productProductsWithDetailsRow
                                                        ?.subcategory,
                                                  )
                                                  .eqOrNull(
                                                    'status',
                                                    ProductStatus.active.name,
                                                  )
                                                  .eqOrNull(
                                                    'id',
                                                    widget.productID,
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
                                              return InkWell(
                                                splashColor: Colors.transparent,
                                                focusColor: Colors.transparent,
                                                hoverColor: Colors.transparent,
                                                highlightColor:
                                                    Colors.transparent,
                                                onTap: () async {},
                                                child: Container(
                                                  width: 38.0,
                                                  height: 59.0,
                                                  decoration: BoxDecoration(
                                                    color: productProductsWithDetailsRow
                                                                ?.id ==
                                                            widget.productID
                                                        ? FlutterFlowTheme.of(
                                                                context)
                                                            .secondary
                                                        : FlutterFlowTheme.of(
                                                                context)
                                                            .primaryBackground,
                                                    border: Border.all(
                                                      color: productProductsWithDetailsRow
                                                                  ?.id ==
                                                              widget.productID
                                                          ? FlutterFlowTheme.of(
                                                                  context)
                                                              .secondary
                                                          : FlutterFlowTheme.of(
                                                                  context)
                                                              .secondaryText,
                                                    ),
                                                  ),
                                                  child: Padding(
                                                    padding:
                                                        EdgeInsets.all(2.0),
                                                    child: Column(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      children: [
                                                        AppNetworkImage(
                                                          imageUrl:
                                                              productProductsWithDetailsRow
                                                                  ?.photo,
                                                          width: 34.0,
                                                          height: 34.0,
                                                          fit: BoxFit.cover,
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      1.0),
                                                        ),
                                                        Container(
                                                          decoration:
                                                              BoxDecoration(),
                                                          child: Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            children: [
                                                              Expanded(
                                                                child: Padding(
                                                                  padding: EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          0.0,
                                                                          6.0,
                                                                          0.0,
                                                                          0.0),
                                                                  child: Text(
                                                                    productProductsWithDetailsRow
                                                                        ?.color ?? '',
                                                                    maxLines: 1,
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodySmall
                                                                        .override(
                                                                          fontFamily:
                                                                              FlutterFlowTheme.of(context).bodySmallFamily,
                                                                          color: productProductsWithDetailsRow?.id == widget.productID
                                                                              ? FlutterFlowTheme.of(context).secondaryBackground
                                                                              : FlutterFlowTheme.of(context).primaryText,
                                                                          fontSize:
                                                                              10.0,
                                                                          letterSpacing:
                                                                              0.0,
                                                                          useGoogleFonts:
                                                                              !FlutterFlowTheme.of(context).bodySmallIsCustom,
                                                                        ),
                                                                    overflow:
                                                                        TextOverflow
                                                                            .clip,
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              );
                                            },
                                          ),
                                          FutureBuilder<
                                              List<ProductsWithDetailsRow>>(
                                            future: ProductsWithDetailsTable()
                                                .queryRows(
                                              queryFn: (q) => q
                                                  .eqOrNull(
                                                    'subcategory',
                                                    productProductsWithDetailsRow
                                                        ?.subcategory,
                                                  )
                                                  .eqOrNull(
                                                    'status',
                                                    ProductStatus.active.name,
                                                  )
                                                  .neqOrNull(
                                                    'id',
                                                    widget.productID,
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
                                                  rowProductsWithDetailsRowList =
                                                  snapshot.data!;

                                              return InkWell(
                                                splashColor: Colors.transparent,
                                                focusColor: Colors.transparent,
                                                hoverColor: Colors.transparent,
                                                highlightColor:
                                                    Colors.transparent,
                                                onTap: () async {
                                                  await _model
                                                      .mainScrollController
                                                      ?.animateTo(
                                                    0,
                                                    duration: Duration(
                                                        milliseconds: 100),
                                                    curve: Curves.ease,
                                                  );
                                                },
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  children: List.generate(
                                                          rowProductsWithDetailsRowList
                                                              .length, (rowIndex) {
                                                    final rowProductsWithDetailsRow =
                                                        rowProductsWithDetailsRowList[
                                                            rowIndex];
                                                    return InkWell(
                                                      splashColor:
                                                          Colors.transparent,
                                                      focusColor:
                                                          Colors.transparent,
                                                      hoverColor:
                                                          Colors.transparent,
                                                      highlightColor:
                                                          Colors.transparent,
                                                      onTap: () async {
                                                        context.pushNamed(
                                                          DetailsProductWidget
                                                              .routeName,
                                                          queryParameters: {
                                                            'productID':
                                                                serializeParam(
                                                              rowProductsWithDetailsRow
                                                                  .id,
                                                              ParamType.int,
                                                            ),
                                                          }.withoutNulls,
                                                        );
                                                      },
                                                      child: Container(
                                                        width: 38.0,
                                                        height: 59.0,
                                                        decoration:
                                                            BoxDecoration(
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .primaryBackground,
                                                          border: Border.all(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .secondaryText,
                                                          ),
                                                        ),
                                                        child: Padding(
                                                          padding:
                                                              EdgeInsets.all(
                                                                  2.0),
                                                          child: Column(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            children: [
                                                              ClipRRect(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            1.0),
                                                                child: Image
                                                                    .network(
                                                                  rowProductsWithDetailsRow
                                                                      .photo!,
                                                                  width: 34.0,
                                                                  height: 34.0,
                                                                  fit: BoxFit
                                                                      .cover,
                                                                ),
                                                              ),
                                                              Container(
                                                                decoration:
                                                                    BoxDecoration(),
                                                                child: Row(
                                                                  mainAxisSize:
                                                                      MainAxisSize
                                                                          .max,
                                                                  children: [
                                                                    Expanded(
                                                                      child:
                                                                          Padding(
                                                                        padding: EdgeInsetsDirectional.fromSTEB(
                                                                            0.0,
                                                                            6.0,
                                                                            0.0,
                                                                            0.0),
                                                                        child:
                                                                            Text(
                                                                          rowProductsWithDetailsRow
                                                                              .color!,
                                                                          maxLines:
                                                                              1,
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .bodySmall
                                                                              .override(
                                                                                fontFamily: FlutterFlowTheme.of(context).bodySmallFamily,
                                                                                color: rowProductsWithDetailsRow.id == widget.productID ? FlutterFlowTheme.of(context).secondaryBackground : FlutterFlowTheme.of(context).primaryText,
                                                                                fontSize: 10.0,
                                                                                letterSpacing: 0.0,
                                                                                useGoogleFonts: !FlutterFlowTheme.of(context).bodySmallIsCustom,
                                                                              ),
                                                                          overflow:
                                                                              TextOverflow.clip,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                    );
                                                  })
                                                      .divide(
                                                          SizedBox(width: 4.0))
                                                      .addToStart(
                                                          SizedBox(width: 4.0))
                                                      .addToEnd(SizedBox(
                                                          width: 16.0)),
                                                ),
                                              );
                                            },
                                          ),
                                        ].addToStart(SizedBox(width: 16.0)),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    20.0, 0.0, 8.0, 8.0),
                                child: Row(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 10.0, 0.0, 0.0),
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                0.79,
                                        decoration: BoxDecoration(),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            Expanded(
                                              child: InkWell(
                                                splashColor: Colors.transparent,
                                                focusColor: Colors.transparent,
                                                hoverColor: Colors.transparent,
                                                highlightColor:
                                                    Colors.transparent,
                                                onTap: () async {},
                                                child: Text(
                                                  '${productProductsWithDetailsRow?.shortName}'
                                                      .toUpperCase(),
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts
                                                            .tenorSans(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        fontSize: 20.0,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    Container(
                                      width: 40.0,
                                      height: 40.0,
                                      decoration: BoxDecoration(),
                                      child: Builder(
                                        builder: (context) {
                                          if (FFAppState().favorites.contains(
                                                  widget.productID) ==
                                              false) {
                                            return FlutterFlowIconButton(
                                              borderRadius: 8.0,
                                              buttonSize: 40.0,
                                              icon: Icon(
                                                Icons.favorite_border,
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryText,
                                                size: 20.0,
                                              ),
                                              onPressed: () async {
                                                FFAppState().addToFavorites(
                                                    widget.productID!);
                                                FFAppState().update(() {});
                                              },
                                            );
                                          } else {
                                            return FlutterFlowIconButton(
                                              borderRadius: 8.0,
                                              buttonSize: 40.0,
                                              icon: Icon(
                                                Icons.favorite_rounded,
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryText,
                                                size: 20.0,
                                              ),
                                              onPressed: () async {
                                                FFAppState()
                                                    .removeFromFavorites(
                                                        widget.productID!);
                                                FFAppState().update(() {});
                                              },
                                            );
                                          }
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Align(
                                alignment: AlignmentDirectional(0.0, 0.0),
                                child: Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      20.0, 0.0, 20.0, 16.0),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 0.0, 11.0, 0.0),
                                        child: Text(
                                          (productProductsWithDetailsRow!.name!)
                                              .toUpperCase(),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.manrope(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                                color: Color(0xFF999999),
                                                fontSize: 10.0,
                                                letterSpacing: 0.0,
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                        ),
                                      ),
                                      Container(
                                        width: 1.0,
                                        height: 10.0,
                                        decoration: BoxDecoration(
                                          color: FlutterFlowTheme.of(context)
                                              .secondaryBackground,
                                          border: Border.all(
                                            color: Color(0xFF999999),
                                          ),
                                        ),
                                      ),
                                      if (productProductsWithDetailsRow
                                                  .appId !=
                                              null &&
                                          productProductsWithDetailsRow
                                                  .appId !=
                                              '')
                                        Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  11.0, 0.0, 11.0, 0.0),
                                          child: Text(
                                            'ID ${productProductsWithDetailsRow.appId}',
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  font: GoogleFonts.manrope(
                                                    fontWeight:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodyMedium
                                                            .fontWeight,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                  ),
                                                  color: Color(0xFF999999),
                                                  fontSize: 10.0,
                                                  letterSpacing: 0.0,
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                              ),
                              if (valueOrDefault<String>(
                                        productProductsWithDetailsRow
                                            .description,
                                        'Сочный прозрачно-красный оттенок. Лёгкая текстура без липкости, увлажнение и защита губ с натуральными маслами.',
                                      ) !=
                                      '')
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      20.0, 0.0, 20.0, 30.0),
                                  child: Text(
                                    valueOrDefault<String>(
                                      productProductsWithDetailsRow
                                          .description,
                                      'Сочный прозрачно-красный оттенок. Лёгкая текстура без липкости, увлажнение и защита губ с натуральными маслами.',
                                    ),
                                    textAlign: TextAlign.justify,
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          font: GoogleFonts.manrope(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          fontSize: 12.0,
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                  ),
                                ),
                              Builder(
                                builder: (context) {
                                  if (_model.aboutExpanded) {
                                    return Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 0.0, 0.0, 14.0),
                                      child: InkWell(
                                        splashColor: Colors.transparent,
                                        focusColor: Colors.transparent,
                                        hoverColor: Colors.transparent,
                                        highlightColor: Colors.transparent,
                                        onTap: () async {
                                          _model.aboutExpanded = false;
                                          safeSetState(() {});
                                        },
                                        child: Container(
                                          decoration: BoxDecoration(),
                                          child: Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    2.0, 0.0, 0.0, 0.0),
                                            child: Column(
                                              mainAxisSize: MainAxisSize.max,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          20.0, 0.0, 20.0, 0.0),
                                                  child: Row(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      Row(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        children: [
                                                          Text(
                                                            'О товаре',
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .bodySmall
                                                                .override(
                                                                  fontFamily: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodySmallFamily,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w500,
                                                                  useGoogleFonts:
                                                                      !FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodySmallIsCustom,
                                                                ),
                                                          ),
                                                        ].divide(SizedBox(
                                                            width: 10.0)),
                                                      ),
                                                      FaIcon(
                                                        FaIconData(const IconData(
                                                            /* chevronUp */ 0xf077,
                                                            fontFamily:
                                                                'FontAwesomeSolid',
                                                            fontPackage:
                                                                'font_awesome_flutter')),
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .primaryText,
                                                        size: 14.0,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                if (valueOrDefault<String>(
                                                          productProductsWithDetailsRow
                                                              .about,
                                                          'О товаре',
                                                        ) !=
                                                        '')
                                                  Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(
                                                                20.0,
                                                                10.0,
                                                                20.0,
                                                                0.0),
                                                    child: Text(
                                                      valueOrDefault<String>(
                                                        productProductsWithDetailsRow
                                                            .about,
                                                        'О товаре',
                                                      ),
                                                      textAlign:
                                                          TextAlign.justify,
                                                      style: FlutterFlowTheme
                                                              .of(context)
                                                          .bodyMedium
                                                          .override(
                                                            fontFamily:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMediumFamily,
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .secondaryText,
                                                            fontSize: 12.0,
                                                            letterSpacing: 0.0,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                            useGoogleFonts:
                                                                !FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMediumIsCustom,
                                                          ),
                                                    ),
                                                  ),
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(20.0, 15.0,
                                                          20.0, 0.0),
                                                  child: Container(
                                                    width: MediaQuery.sizeOf(
                                                                context)
                                                            .width *
                                                        1.0,
                                                    height: 1.0,
                                                    decoration: BoxDecoration(
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .secondaryText,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    );
                                  } else {
                                    return Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 0.0, 0.0, 14.0),
                                      child: InkWell(
                                        splashColor: Colors.transparent,
                                        focusColor: Colors.transparent,
                                        hoverColor: Colors.transparent,
                                        highlightColor: Colors.transparent,
                                        onTap: () async {
                                          _model.aboutExpanded = true;
                                          safeSetState(() {});
                                        },
                                        child: Container(
                                          decoration: BoxDecoration(),
                                          child: Column(
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        20.0, 0.0, 20.0, 0.0),
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Row(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      children: [
                                                        Text(
                                                          'О товаре',
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .bodyMedium
                                                              .override(
                                                                fontFamily: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMediumFamily,
                                                                fontSize: 12.0,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500,
                                                                useGoogleFonts:
                                                                    !FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMediumIsCustom,
                                                              ),
                                                        ),
                                                      ].divide(SizedBox(
                                                          width: 10.0)),
                                                    ),
                                                    Icon(
                                                      Icons
                                                          .chevron_right_rounded,
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .primaryText,
                                                      size: 24.0,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        20.0, 15.0, 20.0, 0.0),
                                                child: Container(
                                                  width:
                                                      MediaQuery.sizeOf(context)
                                                              .width *
                                                          1.0,
                                                  height: 1.0,
                                                  decoration: BoxDecoration(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .secondaryText,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    );
                                  }
                                },
                              ),
                              Builder(
                                builder: (context) {
                                  if (_model.infoExpanded) {
                                    return Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 0.0, 0.0, 14.0),
                                      child: InkWell(
                                        splashColor: Colors.transparent,
                                        focusColor: Colors.transparent,
                                        hoverColor: Colors.transparent,
                                        highlightColor: Colors.transparent,
                                        onTap: () async {
                                          _model.infoExpanded = false;
                                          safeSetState(() {});
                                        },
                                        child: Container(
                                          decoration: BoxDecoration(),
                                          child: Column(
                                            mainAxisSize: MainAxisSize.max,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        20.0, 0.0, 20.0, 0.0),
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Row(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      children: [
                                                        Text(
                                                          'Информация',
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .bodySmall
                                                              .override(
                                                                fontFamily: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodySmallFamily,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500,
                                                                useGoogleFonts:
                                                                    !FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodySmallIsCustom,
                                                              ),
                                                        ),
                                                      ].divide(SizedBox(
                                                          width: 10.0)),
                                                    ),
                                                    FaIcon(
                                                      FaIconData(const IconData(
                                                          /* chevronUp */ 0xf077,
                                                          fontFamily:
                                                              'FontAwesomeSolid',
                                                          fontPackage:
                                                              'font_awesome_flutter')),
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .primaryText,
                                                      size: 14.0,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              Row(
                                                mainAxisSize: MainAxisSize.max,
                                                children: [
                                                  if (productProductsWithDetailsRow
                                                          .ean !=
                                                      null)
                                                    Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  20.0,
                                                                  10.0,
                                                                  0.0,
                                                                  0.0),
                                                      child: Text(
                                                        'EAN ${valueOrDefault<String>(
                                                          productProductsWithDetailsRow
                                                              .ean
                                                              ?.toString(),
                                                          'ЕАН',
                                                        )}, ',
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .override(
                                                                  fontFamily: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMediumFamily,
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .secondaryText,
                                                                  fontSize:
                                                                      12.0,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w500,
                                                                  useGoogleFonts:
                                                                      !FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMediumIsCustom,
                                                                ),
                                                      ),
                                                    ),
                                                  if (productProductsWithDetailsRow
                                                          .weight !=
                                                      null)
                                                    Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  0.0,
                                                                  10.0,
                                                                  0.0,
                                                                  0.0),
                                                      child: Text(
                                                        'вес ${productProductsWithDetailsRow.weight?.toString()} г/мл, ',
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .override(
                                                                  fontFamily: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMediumFamily,
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .secondaryText,
                                                                  fontSize:
                                                                      12.0,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w500,
                                                                  useGoogleFonts:
                                                                      !FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMediumIsCustom,
                                                                ),
                                                      ),
                                                    ),
                                                  if (productProductsWithDetailsRow
                                                          .volume! >
                                                      0)
                                                    Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  0.0,
                                                                  10.0,
                                                                  0.0,
                                                                  0.0),
                                                      child: Text(
                                                        'объем ${productProductsWithDetailsRow.volume?.toString()} мл, ',
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .override(
                                                                  fontFamily: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMediumFamily,
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .secondaryText,
                                                                  fontSize:
                                                                      12.0,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w500,
                                                                  useGoogleFonts:
                                                                      !FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMediumIsCustom,
                                                                ),
                                                      ),
                                                    ),
                                                ],
                                              ),
                                              if (productProductsWithDetailsRow
                                                      .diameter !=
                                                  null)
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          20.0, 4.0, 20.0, 0.0),
                                                  child: Text(
                                                    'диаметр: ${productProductsWithDetailsRow.diameter?.toString()}',
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMediumFamily,
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .secondaryText,
                                                          fontSize: 12.0,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          useGoogleFonts:
                                                              !FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodyMediumIsCustom,
                                                        ),
                                                  ),
                                                ),
                                              if (productProductsWithDetailsRow
                                                          .country !=
                                                      null &&
                                                  productProductsWithDetailsRow
                                                          .country !=
                                                      '')
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          20.0, 4.0, 20.0, 0.0),
                                                  child: Text(
                                                    'страна происхождения: ${productProductsWithDetailsRow.country}',
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMediumFamily,
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .secondaryText,
                                                          fontSize: 12.0,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          useGoogleFonts:
                                                              !FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodyMediumIsCustom,
                                                        ),
                                                  ),
                                                ),
                                              if (productProductsWithDetailsRow
                                                      .vegan ??
                                                  true)
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          20.0, 4.0, 20.0, 0.0),
                                                  child: Text(
                                                    'Vegan',
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMediumFamily,
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .secondaryText,
                                                          fontSize: 12.0,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          useGoogleFonts:
                                                              !FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodyMediumIsCustom,
                                                        ),
                                                  ),
                                                ),
                                              Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        20.0, 15.0, 20.0, 0.0),
                                                child: Container(
                                                  width:
                                                      MediaQuery.sizeOf(context)
                                                              .width *
                                                          1.0,
                                                  height: 1.0,
                                                  decoration: BoxDecoration(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .secondaryText,
                                                    border: Border.all(
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .secondaryText,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    );
                                  } else {
                                    return Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 0.0, 0.0, 14.0),
                                      child: InkWell(
                                        splashColor: Colors.transparent,
                                        focusColor: Colors.transparent,
                                        hoverColor: Colors.transparent,
                                        highlightColor: Colors.transparent,
                                        onTap: () async {
                                          _model.infoExpanded = true;
                                          safeSetState(() {});
                                        },
                                        child: Container(
                                          decoration: BoxDecoration(),
                                          child: Column(
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        20.0, 0.0, 20.0, 0.0),
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Row(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      children: [
                                                        Text(
                                                          'Информация',
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .bodyMedium
                                                              .override(
                                                                fontFamily: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMediumFamily,
                                                                fontSize: 12.0,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500,
                                                                useGoogleFonts:
                                                                    !FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMediumIsCustom,
                                                              ),
                                                        ),
                                                      ].divide(SizedBox(
                                                          width: 10.0)),
                                                    ),
                                                    Icon(
                                                      Icons
                                                          .chevron_right_rounded,
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .primaryText,
                                                      size: 24.0,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        20.0, 15.0, 20.0, 0.0),
                                                child: Container(
                                                  width:
                                                      MediaQuery.sizeOf(context)
                                                              .width *
                                                          1.0,
                                                  height: 1.0,
                                                  decoration: BoxDecoration(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .secondaryText,
                                                    border: Border.all(
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .secondaryText,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    );
                                  }
                                },
                              ),
                              Builder(
                                builder: (context) {
                                  if (_model.ingredientsExpanded) {
                                    return Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 0.0, 0.0, 14.0),
                                      child: InkWell(
                                        splashColor: Colors.transparent,
                                        focusColor: Colors.transparent,
                                        hoverColor: Colors.transparent,
                                        highlightColor: Colors.transparent,
                                        onTap: () async {
                                          _model.ingredientsExpanded = false;
                                          safeSetState(() {});
                                        },
                                        child: Container(
                                          decoration: BoxDecoration(),
                                          child: Column(
                                            mainAxisSize: MainAxisSize.max,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        20.0, 0.0, 20.0, 0.0),
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Row(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      children: [
                                                        Text(
                                                          'Состав',
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .bodyMedium
                                                              .override(
                                                                fontFamily: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMediumFamily,
                                                                fontSize: 12.0,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500,
                                                                useGoogleFonts:
                                                                    !FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMediumIsCustom,
                                                              ),
                                                        ),
                                                      ].divide(SizedBox(
                                                          width: 10.0)),
                                                    ),
                                                    FaIcon(
                                                      FaIconData(const IconData(
                                                          /* chevronUp */ 0xf077,
                                                          fontFamily:
                                                              'FontAwesomeSolid',
                                                          fontPackage:
                                                              'font_awesome_flutter')),
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .primaryText,
                                                      size: 14.0,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              if (valueOrDefault<String>(
                                                        productProductsWithDetailsRow
                                                            .ingredients,
                                                        'Состав',
                                                      ) !=
                                                      '')
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(20.0, 10.0,
                                                          20.0, 0.0),
                                                  child: Text(
                                                    valueOrDefault<String>(
                                                      productProductsWithDetailsRow
                                                          .ingredients,
                                                      'Состав',
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMediumFamily,
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .secondaryText,
                                                          fontSize: 12.0,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          useGoogleFonts:
                                                              !FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodyMediumIsCustom,
                                                        ),
                                                  ),
                                                ),
                                              Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        20.0, 15.0, 20.0, 0.0),
                                                child: Container(
                                                  width:
                                                      MediaQuery.sizeOf(context)
                                                              .width *
                                                          1.0,
                                                  height: 1.0,
                                                  decoration: BoxDecoration(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .secondaryText,
                                                    border: Border.all(
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .secondaryText,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    );
                                  } else {
                                    return Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 0.0, 0.0, 14.0),
                                      child: InkWell(
                                        splashColor: Colors.transparent,
                                        focusColor: Colors.transparent,
                                        hoverColor: Colors.transparent,
                                        highlightColor: Colors.transparent,
                                        onTap: () async {
                                          _model.ingredientsExpanded = true;
                                          safeSetState(() {});
                                        },
                                        child: Container(
                                          decoration: BoxDecoration(),
                                          child: Column(
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        20.0, 0.0, 20.0, 0.0),
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Row(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      children: [
                                                        Text(
                                                          'Состав',
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .bodySmall
                                                              .override(
                                                                fontFamily: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodySmallFamily,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500,
                                                                useGoogleFonts:
                                                                    !FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodySmallIsCustom,
                                                              ),
                                                        ),
                                                      ].divide(SizedBox(
                                                          width: 10.0)),
                                                    ),
                                                    Icon(
                                                      Icons
                                                          .chevron_right_rounded,
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .primaryText,
                                                      size: 24.0,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        20.0, 15.0, 20.0, 0.0),
                                                child: Container(
                                                  width:
                                                      MediaQuery.sizeOf(context)
                                                              .width *
                                                          1.0,
                                                  height: 1.0,
                                                  decoration: BoxDecoration(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .secondaryText,
                                                    border: Border.all(
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .secondaryText,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    );
                                  }
                                },
                              ),
                            ].addToEnd(SizedBox(height: 180.0)),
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
                              FutureBuilder<List<CartItemsDetailsRow>>(
                                future: CartItemsDetailsTable().queryRows(
                                  queryFn: (q) => q.eqOrNull(
                                    'user_id',
                                    loggedIn
                                        ? currentUserUid
                                        : FFAppState().guestUid,
                                  ),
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
                                  List<CartItemsDetailsRow>
                                      cartItemsCartItemsDetailsRowList =
                                      snapshot.data!;

                                  return Container(
                                    decoration: BoxDecoration(
                                      color: FlutterFlowTheme.of(context)
                                          .primaryBackground,
                                    ),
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
                                          decoration: BoxDecoration(
                                            color: FlutterFlowTheme.of(context)
                                                .primaryBackground,
                                          ),
                                          child: Builder(
                                            builder: (context) {
                                              if (productProductsWithDetailsRow
                                                      .countInStock! >
                                                  0) {
                                                return Builder(
                                                  builder: (context) {
                                                    if (functions.itemInCart(
                                                            productProductsWithDetailsRow,
                                                            cartItemsCartItemsDetailsRowList
                                                                .toList()) ==
                                                        true) {
                                                      return Container(
                                                        decoration:
                                                            BoxDecoration(
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .primaryBackground,
                                                        ),
                                                        child: Column(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          children: [
                                                            Container(
                                                              width: MediaQuery
                                                                          .sizeOf(
                                                                              context)
                                                                      .width *
                                                                  1.0,
                                                              height: 80.0,
                                                              decoration:
                                                                  BoxDecoration(
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .primaryBackground,
                                                              ),
                                                              child: Padding(
                                                                padding:
                                                                    EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            0.0,
                                                                            0.0,
                                                                            20.0,
                                                                            0.0),
                                                                child: Row(
                                                                  mainAxisSize:
                                                                      MainAxisSize
                                                                          .max,
                                                                  mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .spaceBetween,
                                                                  children: [
                                                                    Container(
                                                                      width: MediaQuery.sizeOf(context)
                                                                              .width *
                                                                          0.3,
                                                                      decoration:
                                                                          BoxDecoration(),
                                                                      child:
                                                                          Builder(
                                                                        builder:
                                                                            (context) {
                                                                          if (productProductsWithDetailsRow.discount! >
                                                                              0) {
                                                                            return Builder(
                                                                              builder: (context) {
                                                                                if (valueOrDefault<bool>(currentUserDocument?.pro, false) == true) {
                                                                                  return Padding(
                                                                                    padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 0.0, 0.0),
                                                                                    child: Text(
                                                                                      valueOrDefault(currentUserDocument?.countryIso, '') == 'RU' ? '${functions.priceToInt(cartItemsCartItemsDetailsRowList.where((e) => e.productId == widget.productID).toList().firstOrNull?.proSumCur ?? 0.0).toString()} ₽' : '${functions.formatDelivery(cartItemsCartItemsDetailsRowList.where((e) => e.productId == widget.productID).toList().firstOrNull?.proSum)} BYN',
                                                                                      maxLines: 1,
                                                                                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                            fontFamily: FlutterFlowTheme.of(context).bodyMediumFamily,
                                                                                            letterSpacing: 0.0,
                                                                                            fontWeight: FontWeight.w500,
                                                                                            useGoogleFonts: !FlutterFlowTheme.of(context).bodyMediumIsCustom,
                                                                                          ),
                                                                                    ),
                                                                                  );
                                                                                } else {
                                                                                  return Padding(
                                                                                    padding: EdgeInsetsDirectional.fromSTEB(14.0, 2.0, 0.0, 2.0),
                                                                                    child: Column(
                                                                                      mainAxisSize: MainAxisSize.max,
                                                                                      mainAxisAlignment: MainAxisAlignment.center,
                                                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                                                      children: [
                                                                                        AuthUserStreamWidget(
                                                                                          builder: (context) => Text(
                                                                                            (valueOrDefault(currentUserDocument?.countryIso, '') == 'RU') || (FFAppState().selectedCountry.isoCode == 'RU') ? '${functions.getRoublePrice(cartItemsCartItemsDetailsRowList.where((e) => e.productId == widget.productID).toList().firstOrNull?.sumPosFullCur ?? 0.0, 1.0).toString()} ₽' : '${functions.formatDelivery(cartItemsCartItemsDetailsRowList.where((e) => e.productId == widget.productID).toList().firstOrNull?.sumPositionFull)} BYN',
                                                                                            maxLines: 1,
                                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                  fontFamily: FlutterFlowTheme.of(context).bodyMediumFamily,
                                                                                                  color: FlutterFlowTheme.of(context).secondaryText,
                                                                                                  fontSize: 11.0,
                                                                                                  letterSpacing: 0.0,
                                                                                                  decoration: TextDecoration.lineThrough,
                                                                                                  useGoogleFonts: !FlutterFlowTheme.of(context).bodyMediumIsCustom,
                                                                                                ),
                                                                                          ),
                                                                                        ),
                                                                                        AuthUserStreamWidget(
                                                                                          builder: (context) => Text(
                                                                                            (valueOrDefault(currentUserDocument?.countryIso, '') == 'RU') || (FFAppState().selectedCountry.isoCode == 'RU') ? '${functions.getRoublePrice(cartItemsCartItemsDetailsRowList.where((e) => e.productId == widget.productID).toList().firstOrNull?.sumPositionCur ?? 0.0, 1.0).toString()} ₽' : '${functions.formatDelivery(cartItemsCartItemsDetailsRowList.where((e) => e.productId == widget.productID).toList().firstOrNull?.sumPosition)} BYN',
                                                                                            maxLines: 1,
                                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                  fontFamily: FlutterFlowTheme.of(context).bodyMediumFamily,
                                                                                                  letterSpacing: 0.0,
                                                                                                  fontWeight: FontWeight.w500,
                                                                                                  useGoogleFonts: !FlutterFlowTheme.of(context).bodyMediumIsCustom,
                                                                                                ),
                                                                                          ),
                                                                                        ),
                                                                                      ].divide(SizedBox(height: 6.0)),
                                                                                    ),
                                                                                  );
                                                                                }
                                                                              },
                                                                            );
                                                                          } else {
                                                                            return Padding(
                                                                              padding: EdgeInsetsDirectional.fromSTEB(14.0, 2.0, 0.0, 2.0),
                                                                              child: Column(
                                                                                mainAxisSize: MainAxisSize.max,
                                                                                mainAxisAlignment: MainAxisAlignment.center,
                                                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                                                children: [
                                                                                  Builder(
                                                                                    builder: (context) {
                                                                                      if (valueOrDefault<bool>(currentUserDocument?.pro, false) == true) {
                                                                                        return Text(
                                                                                          valueOrDefault(currentUserDocument?.countryIso, '') == 'RU' ? '${functions.priceToInt(cartItemsCartItemsDetailsRowList.where((e) => e.productId == widget.productID).toList().firstOrNull?.proSumCur ?? 0.0).toString()} ₽' : '${functions.formatDelivery(cartItemsCartItemsDetailsRowList.where((e) => e.productId == widget.productID).toList().firstOrNull?.proSum)} BYN',
                                                                                          maxLines: 1,
                                                                                          style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                font: GoogleFonts.manrope(
                                                                                                  fontWeight: FontWeight.w500,
                                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                ),
                                                                                                letterSpacing: 0.0,
                                                                                                fontWeight: FontWeight.w500,
                                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                              ),
                                                                                        );
                                                                                      } else {
                                                                                        return AuthUserStreamWidget(
                                                                                          builder: (context) => Text(
                                                                                            (valueOrDefault(currentUserDocument?.countryIso, '') == 'RU') || (FFAppState().selectedCountry.isoCode == 'RU') ? '${functions.getRoublePrice(cartItemsCartItemsDetailsRowList.where((e) => e.productId == widget.productID).toList().firstOrNull?.sumPositionCur ?? 0.0, 1.0).toString()} ₽' : '${functions.formatDelivery(cartItemsCartItemsDetailsRowList.where((e) => e.productId == widget.productID).toList().firstOrNull?.sumPosition)} BYN',
                                                                                            maxLines: 1,
                                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                  font: GoogleFonts.manrope(
                                                                                                    fontWeight: FontWeight.w500,
                                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                  ),
                                                                                                  letterSpacing: 0.0,
                                                                                                  fontWeight: FontWeight.w500,
                                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                ),
                                                                                          ),
                                                                                        );
                                                                                      }
                                                                                    },
                                                                                  ),
                                                                                ],
                                                                              ),
                                                                            );
                                                                          }
                                                                        },
                                                                      ),
                                                                    ),
                                                                    Container(
                                                                      width:
                                                                          190.0,
                                                                      height:
                                                                          48.0,
                                                                      decoration:
                                                                          BoxDecoration(
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .secondary,
                                                                        borderRadius:
                                                                            BorderRadius.circular(1.0),
                                                                      ),
                                                                      child:
                                                                          Row(
                                                                        mainAxisSize:
                                                                            MainAxisSize.max,
                                                                        mainAxisAlignment:
                                                                            MainAxisAlignment.spaceBetween,
                                                                        children: [
                                                                          FlutterFlowIconButton(
                                                                            borderRadius:
                                                                                8.0,
                                                                            buttonSize:
                                                                                40.0,
                                                                            icon:
                                                                                Icon(
                                                                              Icons.remove_sharp,
                                                                              color: FlutterFlowTheme.of(context).primary,
                                                                              size: 24.0,
                                                                            ),
                                                                            onPressed:
                                                                                () async {
                                                                              if (_model.count > 1) {
                                                                                _model.count = _model.count + -1;
                                                                                _model.sumPosition = (productProductsWithDetailsRow.discountPrice!) * _model.count;
                                                                                _model.sumPositionFullprice = (productProductsWithDetailsRow.priceBel!) * _model.count;
                                                                                _model.sumPositionRub = (cartItemsCartItemsDetailsRowList.where((e) => e.productId == widget.productID).toList().firstOrNull?.priceCur ?? 0.0) * _model.count;
                                                                                _model.sumPosFullRub = (cartItemsCartItemsDetailsRowList.where((e) => e.productId == widget.productID).toList().firstOrNull?.priceFullCur ?? 0.0) * _model.count;
                                                                                await CartItemsTable().update(
                                                                                  data: {
                                                                                    'count': _model.count,
                                                                                  },
                                                                                  matchingRows: (rows) => rows.eqOrNull(
                                                                                    'id',
                                                                                    _model.cartItem?.id,
                                                                                  ),
                                                                                );
                                                                                await Future.delayed(
                                                                                  Duration(
                                                                                    milliseconds: 200,
                                                                                  ),
                                                                                );
                                                                                if (loggedIn) {
                                                                                  _model.cartItemsCount16 = await UsersWithOrdersTable().queryRows(
                                                                                    queryFn: (q) => q.eqOrNull(
                                                                                      'firebase_uid',
                                                                                      currentUserUid,
                                                                                    ),
                                                                                  );
                                                                                  FFAppState().cartItemsCount = (_model.cartItemsCount16?.firstOrNull?.cartItems ?? 0);
                                                                                  safeSetState(() {});
                                                                                } else {
                                                                                  _model.cartItemsCountGuestMinus = await GuestsWithDataTable().queryRows(
                                                                                    queryFn: (q) => q.eqOrNull(
                                                                                      'guest_uid',
                                                                                      FFAppState().guestUid,
                                                                                    ),
                                                                                  );
                                                                                  FFAppState().cartItemsCount = (_model.cartItemsCountGuestMinus?.firstOrNull?.totalItems ?? 0);
                                                                                  safeSetState(() {});
                                                                                }
                                                                              } else {
                                                                                await CartItemsTable().delete(
                                                                                  matchingRows: (rows) => rows.eqOrNull(
                                                                                    'id',
                                                                                    _model.cartItem?.id,
                                                                                  ),
                                                                                );
                                                                                _model.count = 0;
                                                                                _model.sumPosition = 0.0;
                                                                                _model.sumPositionFullprice = 0.0;
                                                                                _model.cartItem = null;
                                                                                _model.sumPositionRub = 0.0;
                                                                                _model.sumPosFullRub = 0.0;
                                                                                await Future.delayed(
                                                                                  Duration(
                                                                                    milliseconds: 200,
                                                                                  ),
                                                                                );
                                                                                FFAppState().removeFromCartItems(widget.productID!);
                                                                                safeSetState(() {});
                                                                                if (loggedIn) {
                                                                                  _model.cartItemsCount17 = await UsersWithOrdersTable().queryRows(
                                                                                    queryFn: (q) => q.eqOrNull(
                                                                                      'firebase_uid',
                                                                                      currentUserUid,
                                                                                    ),
                                                                                  );
                                                                                  FFAppState().cartItemsCount = (_model.cartItemsCount17?.firstOrNull?.cartItems ?? 0);
                                                                                  safeSetState(() {});
                                                                                } else {
                                                                                  _model.cartItemsCountGuestRemove = await GuestsWithDataTable().queryRows(
                                                                                    queryFn: (q) => q.eqOrNull(
                                                                                      'guest_uid',
                                                                                      FFAppState().guestUid,
                                                                                    ),
                                                                                  );
                                                                                  FFAppState().cartItemsCount = (_model.cartItemsCountGuestRemove?.firstOrNull?.totalItems ?? 0);
                                                                                  safeSetState(() {});
                                                                                }
                                                                              }

                                                                              safeSetState(() {});
                                                                            },
                                                                          ),
                                                                          Text(
                                                                            '${_model.count.toString()} ШТ.',
                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                  font: GoogleFonts.tenorSans(
                                                                                    fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                                  color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                  letterSpacing: 0.0,
                                                                                  fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                          ),
                                                                          FlutterFlowIconButton(
                                                                            borderRadius:
                                                                                8.0,
                                                                            buttonSize:
                                                                                40.0,
                                                                            icon:
                                                                                Icon(
                                                                              Icons.add,
                                                                              color: FlutterFlowTheme.of(context).primary,
                                                                              size: 24.0,
                                                                            ),
                                                                            onPressed:
                                                                                () async {
                                                                              if (_model.count < productProductsWithDetailsRow.countInStock!) {
                                                                                _model.count = _model.count + 1;
                                                                                _model.sumPosition = double.parse((_model.count * (productProductsWithDetailsRow.discountPrice!)).toStringAsFixed(2));
                                                                                _model.sumPositionFullprice = double.parse((_model.count * (productProductsWithDetailsRow.priceBel!)).toStringAsFixed(2));
                                                                                _model.sumPositionRub = (cartItemsCartItemsDetailsRowList.where((e) => e.productId == widget.productID).toList().firstOrNull?.priceCur ?? 0.0) * _model.count;
                                                                                _model.sumPosFullRub = (cartItemsCartItemsDetailsRowList.where((e) => e.productId == widget.productID).toList().firstOrNull?.priceFullCur ?? 0.0) * _model.count;
                                                                                await CartItemsTable().update(
                                                                                  data: {
                                                                                    'count': _model.count,
                                                                                  },
                                                                                  matchingRows: (rows) => rows.eqOrNull(
                                                                                    'id',
                                                                                    _model.cartItem?.id,
                                                                                  ),
                                                                                );
                                                                                await Future.delayed(
                                                                                  Duration(
                                                                                    milliseconds: 200,
                                                                                  ),
                                                                                );
                                                                                if (loggedIn) {
                                                                                  _model.cartItemsCount15 = await UsersWithOrdersTable().queryRows(
                                                                                    queryFn: (q) => q.eqOrNull(
                                                                                      'firebase_uid',
                                                                                      currentUserUid,
                                                                                    ),
                                                                                  );
                                                                                  FFAppState().cartItemsCount = (_model.cartItemsCount15?.firstOrNull?.cartItems ?? 0);
                                                                                  safeSetState(() {});
                                                                                } else {
                                                                                  _model.cartItemsCountGuestAdd = await GuestsWithDataTable().queryRows(
                                                                                    queryFn: (q) => q.eqOrNull(
                                                                                      'guest_uid',
                                                                                      FFAppState().guestUid,
                                                                                    ),
                                                                                  );
                                                                                  FFAppState().cartItemsCount = (_model.cartItemsCountGuestAdd?.firstOrNull?.totalItems ?? 0);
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

                                                                              safeSetState(() {});
                                                                            },
                                                                          ),
                                                                        ],
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                            ),
                                                            Container(
                                                              decoration:
                                                                  BoxDecoration(),
                                                              child: Column(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                children: [
                                                                  Padding(
                                                                    padding: EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            20.0,
                                                                            0.0,
                                                                            20.0,
                                                                            0.0),
                                                                    child:
                                                                        Container(
                                                                      width: MediaQuery.sizeOf(context)
                                                                              .width *
                                                                          1.0,
                                                                      height:
                                                                          1.0,
                                                                      decoration:
                                                                          BoxDecoration(
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .secondaryText,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  Container(
                                                                    width: MediaQuery.sizeOf(context)
                                                                            .width *
                                                                        1.0,
                                                                    height:
                                                                        30.0,
                                                                    decoration:
                                                                        BoxDecoration(
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .primaryBackground,
                                                                    ),
                                                                    child:
                                                                        Visibility(
                                                                      visible: productProductsWithDetailsRow
                                                                              .pricePairBel !=
                                                                          productProductsWithDetailsRow
                                                                              .priceBel,
                                                                      child:
                                                                          Padding(
                                                                        padding: EdgeInsetsDirectional.fromSTEB(
                                                                            20.0,
                                                                            0.0,
                                                                            20.0,
                                                                            0.0),
                                                                        child:
                                                                            Row(
                                                                          mainAxisSize:
                                                                              MainAxisSize.max,
                                                                          children: [
                                                                            AuthUserStreamWidget(
                                                                              builder: (context) => Text(
                                                                                'Цена при покупке пары ${(valueOrDefault(currentUserDocument?.countryIso, '') == 'RU') || (FFAppState().selectedCountry.isoCode == 'RU') ? '${functions.getRoublePrice(productProductsWithDetailsRow.pricePairBel!, constantsConstantsRow?.bynRubRate).toString()} ₽' : '${functions.formatDelivery(productProductsWithDetailsRow.pricePairBel)} BYN'} за шт.',
                                                                                style: FlutterFlowTheme.of(context).bodySmall.override(
                                                                                      font: GoogleFonts.tenorSans(
                                                                                        fontWeight: FlutterFlowTheme.of(context).bodySmall.fontWeight,
                                                                                        fontStyle: FlutterFlowTheme.of(context).bodySmall.fontStyle,
                                                                                      ),
                                                                                      color: FlutterFlowTheme.of(context).accent1,
                                                                                      letterSpacing: 0.0,
                                                                                      fontWeight: FlutterFlowTheme.of(context).bodySmall.fontWeight,
                                                                                      fontStyle: FlutterFlowTheme.of(context).bodySmall.fontStyle,
                                                                                    ),
                                                                              ),
                                                                            ),
                                                                          ],
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      );
                                                    } else {
                                                      return Container(
                                                        width:
                                                            MediaQuery.sizeOf(
                                                                        context)
                                                                    .width *
                                                                1.0,
                                                        height: 80.0,
                                                        decoration:
                                                            BoxDecoration(
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .secondaryBackground,
                                                        ),
                                                        child: Padding(
                                                          padding:
                                                              EdgeInsetsDirectional
                                                                  .fromSTEB(
                                                                      0.0,
                                                                      0.0,
                                                                      20.0,
                                                                      0.0),
                                                          child: Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .spaceBetween,
                                                            children: [
                                                              Container(
                                                                width: MediaQuery.sizeOf(
                                                                            context)
                                                                        .width *
                                                                    0.3,
                                                                decoration:
                                                                    BoxDecoration(),
                                                                child: Builder(
                                                                  builder:
                                                                      (context) {
                                                                    if (productProductsWithDetailsRow
                                                                            .discount! >
                                                                        0) {
                                                                      return Builder(
                                                                        builder:
                                                                            (context) {
                                                                          if (valueOrDefault<bool>(currentUserDocument?.pro, false) ==
                                                                              true) {
                                                                            return Padding(
                                                                              padding: EdgeInsetsDirectional.fromSTEB(14.0, 2.0, 0.0, 2.0),
                                                                              child: Column(
                                                                                mainAxisSize: MainAxisSize.max,
                                                                                mainAxisAlignment: MainAxisAlignment.center,
                                                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                                                children: [
                                                                                  Text(
                                                                                    valueOrDefault(currentUserDocument?.countryIso, '') == 'RU' ? '${functions.priceToInt(productProductsWithDetailsRow.proPriceRub!).toString()} ₽' : '${functions.formatDelivery(productProductsWithDetailsRow.pricePro)} BYN',
                                                                                    maxLines: 1,
                                                                                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                          fontFamily: FlutterFlowTheme.of(context).bodyMediumFamily,
                                                                                          letterSpacing: 0.0,
                                                                                          fontWeight: FontWeight.w500,
                                                                                          useGoogleFonts: !FlutterFlowTheme.of(context).bodyMediumIsCustom,
                                                                                        ),
                                                                                  ),
                                                                                ].divide(SizedBox(height: 6.0)),
                                                                              ),
                                                                            );
                                                                          } else {
                                                                            return Padding(
                                                                              padding: EdgeInsetsDirectional.fromSTEB(14.0, 2.0, 0.0, 2.0),
                                                                              child: Column(
                                                                                mainAxisSize: MainAxisSize.max,
                                                                                mainAxisAlignment: MainAxisAlignment.center,
                                                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                                                children: [
                                                                                  AuthUserStreamWidget(
                                                                                    builder: (context) => Text(
                                                                                      (valueOrDefault(currentUserDocument?.countryIso, '') == 'RU') || (FFAppState().selectedCountry.isoCode == 'RU') ? '${functions.getRoublePrice(productProductsWithDetailsRow.priceBel!, constantsConstantsRow?.bynRubRate).toString()} ₽' : '${functions.formatDelivery(productProductsWithDetailsRow.priceBel)} BYN',
                                                                                      maxLines: 1,
                                                                                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                            fontFamily: FlutterFlowTheme.of(context).bodyMediumFamily,
                                                                                            color: FlutterFlowTheme.of(context).secondaryText,
                                                                                            fontSize: 11.0,
                                                                                            letterSpacing: 0.0,
                                                                                            decoration: TextDecoration.lineThrough,
                                                                                            useGoogleFonts: !FlutterFlowTheme.of(context).bodyMediumIsCustom,
                                                                                          ),
                                                                                    ),
                                                                                  ),
                                                                                  AuthUserStreamWidget(
                                                                                    builder: (context) => Text(
                                                                                      (valueOrDefault(currentUserDocument?.countryIso, '') == 'RU') || (FFAppState().selectedCountry.isoCode == 'RU') ? '${functions.getRoublePrice(productProductsWithDetailsRow.discountPrice!, constantsConstantsRow?.bynRubRate).toString()} ₽' : '${functions.formatDelivery(productProductsWithDetailsRow.discountPrice)} BYN',
                                                                                      maxLines: 1,
                                                                                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                            fontFamily: FlutterFlowTheme.of(context).bodyMediumFamily,
                                                                                            letterSpacing: 0.0,
                                                                                            fontWeight: FontWeight.w500,
                                                                                            useGoogleFonts: !FlutterFlowTheme.of(context).bodyMediumIsCustom,
                                                                                          ),
                                                                                    ),
                                                                                  ),
                                                                                ].divide(SizedBox(height: 6.0)),
                                                                              ),
                                                                            );
                                                                          }
                                                                        },
                                                                      );
                                                                    } else {
                                                                      return Builder(
                                                                        builder:
                                                                            (context) {
                                                                          if (valueOrDefault<bool>(currentUserDocument?.pro, false) ==
                                                                              true) {
                                                                            return Padding(
                                                                              padding: EdgeInsetsDirectional.fromSTEB(14.0, 2.0, 0.0, 2.0),
                                                                              child: Column(
                                                                                mainAxisSize: MainAxisSize.max,
                                                                                mainAxisAlignment: MainAxisAlignment.center,
                                                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                                                children: [
                                                                                  Text(
                                                                                    valueOrDefault(currentUserDocument?.countryIso, '') == 'RU' ? '${functions.priceToInt(productProductsWithDetailsRow.proPriceRub!).toString()} ₽' : '${functions.formatDelivery(productProductsWithDetailsRow.pricePro)} BYN',
                                                                                    maxLines: 1,
                                                                                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                          fontFamily: FlutterFlowTheme.of(context).bodyMediumFamily,
                                                                                          letterSpacing: 0.0,
                                                                                          fontWeight: FontWeight.w500,
                                                                                          useGoogleFonts: !FlutterFlowTheme.of(context).bodyMediumIsCustom,
                                                                                        ),
                                                                                  ),
                                                                                ],
                                                                              ),
                                                                            );
                                                                          } else {
                                                                            return Padding(
                                                                              padding: EdgeInsetsDirectional.fromSTEB(14.0, 2.0, 0.0, 2.0),
                                                                              child: Column(
                                                                                mainAxisSize: MainAxisSize.max,
                                                                                mainAxisAlignment: MainAxisAlignment.center,
                                                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                                                children: [
                                                                                  AuthUserStreamWidget(
                                                                                    builder: (context) => Text(
                                                                                      (valueOrDefault(currentUserDocument?.countryIso, '') == 'RU') || (FFAppState().selectedCountry.isoCode == 'RU') ? '${functions.priceToInt(productProductsWithDetailsRow.priceRub!).toString()} ₽' : '${functions.formatDelivery(productProductsWithDetailsRow.discountPrice)} BYN',
                                                                                      maxLines: 1,
                                                                                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                            fontFamily: FlutterFlowTheme.of(context).bodyMediumFamily,
                                                                                            letterSpacing: 0.0,
                                                                                            fontWeight: FontWeight.w500,
                                                                                            useGoogleFonts: !FlutterFlowTheme.of(context).bodyMediumIsCustom,
                                                                                          ),
                                                                                    ),
                                                                                  ),
                                                                                ],
                                                                              ),
                                                                            );
                                                                          }
                                                                        },
                                                                      );
                                                                    }
                                                                  },
                                                                ),
                                                              ),
                                                              FFButtonWidget(
                                                                onPressed:
                                                                    () async {
                                                                  if (loggedIn) {
                                                                    _model.newCartItem =
                                                                        await CartItemsTable()
                                                                            .insert({
                                                                      'name': productProductsWithDetailsRow
                                                                          .name,
                                                                      'count':
                                                                          1,
                                                                      'price':
                                                                          productProductsWithDetailsRow
                                                                              .discountPrice,
                                                                      'sum_position': 1 *
                                                                          (productProductsWithDetailsRow
                                                                              .discountPrice!),
                                                                      'user_id':
                                                                          currentUserUid,
                                                                      'weight':
                                                                          productProductsWithDetailsRow
                                                                              .weight,
                                                                      'product_id':
                                                                          productProductsWithDetailsRow
                                                                              .id,
                                                                      'color':
                                                                          productProductsWithDetailsRow
                                                                              .color,
                                                                      'cover':
                                                                          productProductsWithDetailsRow
                                                                              .photo,
                                                                      'price_full':
                                                                          productProductsWithDetailsRow
                                                                              .priceBel,
                                                                      'sum_position_full':
                                                                          productProductsWithDetailsRow
                                                                              .priceBel,
                                                                    });
                                                                    if (valueOrDefault(
                                                                            currentUserDocument?.countryIso,
                                                                            '') ==
                                                                        'RU') {
                                                                      await CartItemsTable()
                                                                          .update(
                                                                        data: {
                                                                          'price_cur': functions
                                                                              .getRoublePrice(productProductsWithDetailsRow.discountPrice!, constantsConstantsRow?.bynRubRate)
                                                                              .toDouble(),
                                                                          'sum_position_cur': functions
                                                                              .getRoublePrice(productProductsWithDetailsRow.discountPrice!, constantsConstantsRow?.bynRubRate)
                                                                              .toDouble(),
                                                                          'currency_code':
                                                                              'RUB',
                                                                          'price_full_cur': functions
                                                                              .getRoublePrice(productProductsWithDetailsRow.priceBel!, constantsConstantsRow?.bynRubRate)
                                                                              .toDouble(),
                                                                          'sum_pos_full_cur': functions
                                                                              .getRoublePrice(productProductsWithDetailsRow.priceBel!, constantsConstantsRow?.bynRubRate)
                                                                              .toDouble(),
                                                                        },
                                                                        matchingRows:
                                                                            (rows) =>
                                                                                rows.eqOrNull(
                                                                          'id',
                                                                          _model
                                                                              .newCartItem
                                                                              ?.id,
                                                                        ),
                                                                      );
                                                                    }
                                                                    safeSetState(() =>
                                                                        _model.requestCompleter =
                                                                            null);
                                                                    await _model
                                                                        .waitForRequestCompleted();
                                                                    _model.newCartItemDetailes =
                                                                        await CartItemsDetailsTable()
                                                                            .queryRows(
                                                                      queryFn:
                                                                          (q) =>
                                                                              q.eqOrNull(
                                                                        'id',
                                                                        _model
                                                                            .newCartItem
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
                                                                    _model.sumPosition =
                                                                        productProductsWithDetailsRow
                                                                            .discountPrice!;
                                                                    _model.sumPositionFullprice =
                                                                        productProductsWithDetailsRow
                                                                            .priceBel!;
                                                                    _model.count =
                                                                        1;
                                                                    _model.cartItem = _model
                                                                        .newCartItemDetailes
                                                                        ?.firstOrNull;
                                                                    _model.sumPositionRub = functions
                                                                        .getRoublePrice(
                                                                            productProductsWithDetailsRow.discountPrice!,
                                                                            constantsConstantsRow?.bynRubRate)
                                                                        .toDouble();
                                                                    _model.sumPosFullRub = functions
                                                                        .getRoublePrice(
                                                                            productProductsWithDetailsRow.priceBel!,
                                                                            constantsConstantsRow?.bynRubRate)
                                                                        .toDouble();
                                                                    _model.cartItemsCount =
                                                                        await UsersWithOrdersTable()
                                                                            .queryRows(
                                                                      queryFn:
                                                                          (q) =>
                                                                              q.eqOrNull(
                                                                        'firebase_uid',
                                                                        currentUserUid,
                                                                      ),
                                                                    );
                                                                    FFAppState()
                                                                        .addToCartItems(
                                                                            productProductsWithDetailsRow.id!);
                                                                    FFAppState().cartItemsCount = _model
                                                                        .cartItemsCount!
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
                                                                              0x83FCFBFB),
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
                                                                              padding: MediaQuery.viewInsetsOf(context),
                                                                              child: SucProductInCartWidget(
                                                                                cartItem: _model.newCartItem!,
                                                                              ),
                                                                            ),
                                                                          ),
                                                                        );
                                                                      },
                                                                    ).then((value) =>
                                                                        safeSetState(
                                                                            () {}));
                                                                  } else {
                                                                    _model.newCartItemGuestProduct =
                                                                        await CartItemsTable()
                                                                            .insert({
                                                                      'name': productProductsWithDetailsRow
                                                                          .name,
                                                                      'count':
                                                                          1,
                                                                      'price':
                                                                          productProductsWithDetailsRow
                                                                              .discountPrice,
                                                                      'sum_position': 1 *
                                                                          (productProductsWithDetailsRow
                                                                              .discountPrice!),
                                                                      'user_id':
                                                                          FFAppState()
                                                                              .guestUid,
                                                                      'weight':
                                                                          productProductsWithDetailsRow
                                                                              .weight,
                                                                      'product_id':
                                                                          productProductsWithDetailsRow
                                                                              .id,
                                                                      'color':
                                                                          productProductsWithDetailsRow
                                                                              .color,
                                                                      'cover':
                                                                          productProductsWithDetailsRow
                                                                              .photo,
                                                                      'price_full':
                                                                          productProductsWithDetailsRow
                                                                              .priceBel,
                                                                      'sum_position_full':
                                                                          productProductsWithDetailsRow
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
                                                                              .getRoublePrice(productProductsWithDetailsRow.discountPrice!, constantsConstantsRow?.bynRubRate)
                                                                              .toDouble(),
                                                                          'sum_position_cur': functions
                                                                              .getRoublePrice(productProductsWithDetailsRow.discountPrice!, constantsConstantsRow?.bynRubRate)
                                                                              .toDouble(),
                                                                          'currency_code':
                                                                              'RUB',
                                                                          'price_full_cur': functions
                                                                              .getRoublePrice(productProductsWithDetailsRow.priceBel!, constantsConstantsRow?.bynRubRate)
                                                                              .toDouble(),
                                                                          'sum_pos_full_cur': functions
                                                                              .getRoublePrice(productProductsWithDetailsRow.priceBel!, constantsConstantsRow?.bynRubRate)
                                                                              .toDouble(),
                                                                        },
                                                                        matchingRows:
                                                                            (rows) =>
                                                                                rows.eqOrNull(
                                                                          'id',
                                                                          _model
                                                                              .newCartItemGuestProduct
                                                                              ?.id,
                                                                        ),
                                                                      );
                                                                    }
                                                                    safeSetState(() =>
                                                                        _model.requestCompleter =
                                                                            null);
                                                                    await _model
                                                                        .waitForRequestCompleted();
                                                                    _model.newCartItemDetailesGuest =
                                                                        await CartItemsDetailsTable()
                                                                            .queryRows(
                                                                      queryFn:
                                                                          (q) =>
                                                                              q.eqOrNull(
                                                                        'id',
                                                                        _model
                                                                            .newCartItemGuestProduct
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
                                                                    _model.sumPosition =
                                                                        productProductsWithDetailsRow
                                                                            .discountPrice!;
                                                                    _model.sumPositionFullprice =
                                                                        productProductsWithDetailsRow
                                                                            .priceBel!;
                                                                    _model.count =
                                                                        1;
                                                                    _model.cartItem = _model
                                                                        .newCartItemDetailesGuest
                                                                        ?.firstOrNull;
                                                                    _model.cartItemsCountGuest =
                                                                        await GuestsWithDataTable()
                                                                            .queryRows(
                                                                      queryFn:
                                                                          (q) =>
                                                                              q.eqOrNull(
                                                                        'guest_uid',
                                                                        FFAppState()
                                                                            .guestUid,
                                                                      ),
                                                                    );
                                                                    FFAppState()
                                                                        .addToCartItems(
                                                                            productProductsWithDetailsRow.id!);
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
                                                                              0x83FCFBFB),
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
                                                                              padding: MediaQuery.viewInsetsOf(context),
                                                                              child: SucProductInCartWidget(
                                                                                cartItem: _model.newCartItemGuestProduct!,
                                                                              ),
                                                                            ),
                                                                          ),
                                                                        );
                                                                      },
                                                                    ).then((value) =>
                                                                        safeSetState(
                                                                            () {}));
                                                                  }

                                                                  safeSetState(
                                                                      () {});
                                                                },
                                                                text:
                                                                    'В КОРЗИНУ',
                                                                options:
                                                                    FFButtonOptions(
                                                                  width: 190.0,
                                                                  height: 48.0,
                                                                  padding: EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          16.0,
                                                                          0.0,
                                                                          16.0,
                                                                          0.0),
                                                                  iconPadding: EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          0.0,
                                                                          0.0,
                                                                          0.0,
                                                                          0.0),
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .secondary,
                                                                  textStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .tenorSans(
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .secondaryBackground,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontStyle,
                                                                      ),
                                                                  elevation:
                                                                      0.0,
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              1.0),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      );
                                                    }
                                                  },
                                                );
                                              } else {
                                                return Container(
                                                  width:
                                                      MediaQuery.sizeOf(context)
                                                              .width *
                                                          1.0,
                                                  height: 80.0,
                                                  decoration: BoxDecoration(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .primaryBackground,
                                                  ),
                                                  child: Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(20.0, 0.0,
                                                                20.0, 0.0),
                                                    child: Row(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      children: [
                                                        Expanded(
                                                          child: FutureBuilder<
                                                              List<
                                                                  WaitlistRow>>(
                                                            future:
                                                                WaitlistTable()
                                                                    .queryRows(
                                                              queryFn: (q) => q
                                                                  .eqOrNull(
                                                                    'user_id',
                                                                    currentUserUid,
                                                                  )
                                                                  .eqOrNull(
                                                                    'product_id',
                                                                    widget
                                                                        .productID,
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
                                                                    width: 10.0,
                                                                    height:
                                                                        10.0,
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
                                                              List<WaitlistRow>
                                                                  containerWaitlistRowList =
                                                                  snapshot
                                                                      .data!;

                                                              return Container(
                                                                decoration:
                                                                    BoxDecoration(),
                                                                child: Builder(
                                                                  builder:
                                                                      (context) {
                                                                    if (FFAppState()
                                                                            .waitlist
                                                                            .length >
                                                                        0) {
                                                                      return FFButtonWidget(
                                                                        onPressed:
                                                                            () async {
                                                                          if (loggedIn) {
                                                                            await WaitlistTable().delete(
                                                                              matchingRows: (rows) => rows.eqOrNull(
                                                                                'id',
                                                                                containerWaitlistRowList.firstOrNull?.id,
                                                                              ),
                                                                            );
                                                                            FFAppState().removeFromWaitlist(widget.productID!);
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
                                                                                        text: 'Вы больше не отслеживаете этот товар',
                                                                                      ),
                                                                                    ),
                                                                                  ),
                                                                                );
                                                                              },
                                                                            ).then((value) =>
                                                                                safeSetState(() {}));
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
                                                                            ).then((value) =>
                                                                                safeSetState(() {}));
                                                                          }
                                                                        },
                                                                        text:
                                                                            'НЕ ОТСЛЕЖИВАТЬ',
                                                                        icon:
                                                                            Icon(
                                                                          Icons
                                                                              .notifications_none,
                                                                          size:
                                                                              20.0,
                                                                        ),
                                                                        options:
                                                                            FFButtonOptions(
                                                                          width:
                                                                              MediaQuery.sizeOf(context).width * 1.0,
                                                                          height:
                                                                              48.0,
                                                                          padding: EdgeInsetsDirectional.fromSTEB(
                                                                              16.0,
                                                                              0.0,
                                                                              16.0,
                                                                              0.0),
                                                                          iconPadding: EdgeInsetsDirectional.fromSTEB(
                                                                              0.0,
                                                                              0.0,
                                                                              0.0,
                                                                              0.0),
                                                                          iconColor:
                                                                              FlutterFlowTheme.of(context).secondaryBackground,
                                                                          color:
                                                                              FlutterFlowTheme.of(context).secondary,
                                                                          textStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .override(
                                                                                font: GoogleFonts.tenorSans(
                                                                                  fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                                color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                          elevation:
                                                                              0.0,
                                                                          borderRadius:
                                                                              BorderRadius.circular(1.0),
                                                                        ),
                                                                      );
                                                                    } else {
                                                                      return FFButtonWidget(
                                                                        onPressed:
                                                                            () async {
                                                                          if (loggedIn) {
                                                                            _model.newWaitlistItem =
                                                                                await WaitlistTable().insert({
                                                                              'user_id': currentUserUid,
                                                                              'product_id': productProductsWithDetailsRow.id,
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
                                                                                        text: 'Войдите, чтоб покупать в нашем магазине.',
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

                                                                          safeSetState(
                                                                              () {});
                                                                        },
                                                                        text:
                                                                            'СЛЕДИТЬ ЗА НАЛИЧИЕМ',
                                                                        icon:
                                                                            Icon(
                                                                          Icons
                                                                              .notifications_none,
                                                                          size:
                                                                              20.0,
                                                                        ),
                                                                        options:
                                                                            FFButtonOptions(
                                                                          width:
                                                                              MediaQuery.sizeOf(context).width * 1.0,
                                                                          height:
                                                                              48.0,
                                                                          padding: EdgeInsetsDirectional.fromSTEB(
                                                                              16.0,
                                                                              0.0,
                                                                              16.0,
                                                                              0.0),
                                                                          iconPadding: EdgeInsetsDirectional.fromSTEB(
                                                                              0.0,
                                                                              0.0,
                                                                              0.0,
                                                                              0.0),
                                                                          iconColor:
                                                                              FlutterFlowTheme.of(context).secondaryBackground,
                                                                          color:
                                                                              FlutterFlowTheme.of(context).secondary,
                                                                          textStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .override(
                                                                                font: GoogleFonts.tenorSans(
                                                                                  fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                                color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                          elevation:
                                                                              0.0,
                                                                          borderRadius:
                                                                              BorderRadius.circular(1.0),
                                                                        ),
                                                                      );
                                                                    }
                                                                  },
                                                                ),
                                                              );
                                                            },
                                                          ),
                                                        ),
                                                      ],
                                                    ),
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
                            ],
                          ),
                      ],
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
