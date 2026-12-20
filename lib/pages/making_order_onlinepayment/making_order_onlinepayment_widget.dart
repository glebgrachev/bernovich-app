import '/auth/firebase_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/backend/schema/enums/enums.dart';
import '/backend/supabase/supabase.dart';
import '/components/chip_delivery_type/chip_delivery_type_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/shared/index.dart';
import '/success/suc_element/suc_element_widget.dart';
import '/success/suc_element_action/suc_element_action_widget.dart';
import '/warning/warn_element_button/warn_element_button_widget.dart';
import 'dart:async';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'making_order_onlinepayment_model.dart';
export 'making_order_onlinepayment_model.dart';

class MakingOrderOnlinepaymentWidget extends StatefulWidget {
  const MakingOrderOnlinepaymentWidget({super.key});

  static String routeName = 'MakingOrder_onlinepayment';
  static String routePath = '/makingOrderOnlinepayment';

  @override
  State<MakingOrderOnlinepaymentWidget> createState() =>
      _MakingOrderOnlinepaymentWidgetState();
}

class _MakingOrderOnlinepaymentWidgetState
    extends State<MakingOrderOnlinepaymentWidget> {
  late MakingOrderOnlinepaymentModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();
  late StreamSubscription<bool> _keyboardVisibilitySubscription;
  bool _isKeyboardVisible = false;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => MakingOrderOnlinepaymentModel());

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

    _model.commentTextController ??= TextEditingController();
    _model.commentFocusNode ??= FocusNode();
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
                FFAppState().deliveryType = 'notSet';
                FFAppState().selectedEuropostPoint = EuropostPointsStruct();
                FFAppState().selectedSdekPoint = SdekPointStruct();
                safeSetState(() {});

                context.pushNamed(CartGiftWidget.routeName);
              },
            ),
            actions: [],
            centerTitle: false,
            elevation: 0.0,
          ),
          body: SafeArea(
            top: true,
            child: Stack(
              children: [
                FutureBuilder<List<ConstantsRow>>(
                  future: AppQueryCache.instance.getOrFetch('constants_single', () => ConstantsTable().querySingleRow(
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
                            valueColor: AlwaysStoppedAnimation<Color>(
                              Color(0xFFCD8882),
                            ),
                          ),
                        ),
                      );
                    }
                    List<ConstantsRow> mainConstantsRowList = snapshot.data!;

                    final mainConstantsRow = mainConstantsRowList.isNotEmpty
                        ? mainConstantsRowList.first
                        : null;

                    return Column(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              20.0, 0.0, 20.0, 28.0),
                          child: Container(
                            width: MediaQuery.sizeOf(context).width * 1.0,
                            height: 100.0,
                            decoration: BoxDecoration(
                              color: FlutterFlowTheme.of(context).accent2,
                              borderRadius: BorderRadius.circular(1.0),
                            ),
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  12.0, 10.0, 10.0, 10.0),
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                    width:
                                        MediaQuery.sizeOf(context).width * 0.71,
                                    decoration: BoxDecoration(),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Row(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            Expanded(
                                              child: Text(
                                                'Оформление заказа'
                                                    .toUpperCase(),
                                                maxLines: 2,
                                                style: FlutterFlowTheme.of(
                                                        context)
                                                    .headlineSmall
                                                    .override(
                                                      font:
                                                          GoogleFonts.tenorSans(
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .headlineSmall
                                                                .fontStyle,
                                                      ),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .headlineSmall
                                                              .fontStyle,
                                                    ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        Row(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            if (valueOrDefault<bool>(
                                                    currentUserDocument?.pro,
                                                    false) ==
                                                false)
                                              AuthUserStreamWidget(
                                                builder: (context) => Text(
                                                  'За этот заказ вы получите   —  ${functions.calculateBonus(FFAppState().sumCart, mainConstantsRow!.iskraRate, valueOrDefault(currentUserDocument?.countryIso, ''), mainConstantsRow.bynRubRate).toString()} ISKRA ',
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodySmall
                                                      .override(
                                                        fontFamily:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodySmallFamily,
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .customColor2,
                                                        fontSize: 10.0,
                                                        letterSpacing: 0.0,
                                                        useGoogleFonts:
                                                            !FlutterFlowTheme
                                                                    .of(context)
                                                                .bodySmallIsCustom,
                                                      ),
                                                ),
                                              ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        InkWell(
                          splashColor: Colors.transparent,
                          focusColor: Colors.transparent,
                          hoverColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          onTap: () async {
                            FFAppState().deliveryType = 'notSet';
                            FFAppState().selectedEuropostPoint =
                                EuropostPointsStruct();
                            FFAppState().selectedSdekPoint = SdekPointStruct();
                            safeSetState(() {});

                            context.pushNamed(CartGiftWidget.routeName);
                          },
                          child: Container(
                            width: MediaQuery.sizeOf(context).width * 1.0,
                            decoration: BoxDecoration(),
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  20.0, 0.0, 0.0, 20.0),
                              child: FutureBuilder<List<CartItemsDetailsRow>>(
                                future: CartItemsDetailsTable().queryRows(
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
                                      rowCartItemsDetailsRowList =
                                      snapshot.data!;

                                  return SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: Row(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: List.generate(
                                          rowCartItemsDetailsRowList.length,
                                          (rowIndex) {
                                        final rowCartItemsDetailsRow =
                                            rowCartItemsDetailsRowList[
                                                rowIndex];
                                        return Container(
                                          width: 80.0,
                                          height: 86.0,
                                          decoration: BoxDecoration(
                                            color: FlutterFlowTheme.of(context)
                                                .accent2,
                                          ),
                                          child: AppNetworkImage(
                                            imageUrl:
                                                rowCartItemsDetailsRow.cover,
                                            width: 77.0,
                                            height: 85.0,
                                            fit: BoxFit.cover,
                                            borderRadius:
                                                BorderRadius.circular(1.0),
                                          ),
                                        );
                                      }).divide(SizedBox(width: 20.0)),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                        ),
                        Container(
                          height: MediaQuery.sizeOf(context).height * 0.5,
                          decoration: BoxDecoration(),
                          child: SingleChildScrollView(
                            child: Column(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      20.0, 0.0, 20.0, 0.0),
                                  child: Container(
                                    width:
                                        MediaQuery.sizeOf(context).width * 1.0,
                                    decoration: BoxDecoration(
                                      color: FlutterFlowTheme.of(context)
                                          .primaryBackground,
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 10.0, 0.0, 0.0),
                                          child: Container(
                                            width: 6.0,
                                            height: 175.0,
                                            decoration: BoxDecoration(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryBackground,
                                            ),
                                            child: ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                              child: Image.asset(
                                                'assets/images/Group_19.png',
                                                width: 200.0,
                                                height: 200.0,
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                          ),
                                        ),
                                        Container(
                                          width:
                                              MediaQuery.sizeOf(context).width *
                                                  0.84,
                                          decoration: BoxDecoration(),
                                          child: Column(
                                            mainAxisSize: MainAxisSize.max,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Container(
                                                decoration: BoxDecoration(),
                                                child: Column(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      'АДРЕС И СПОСОБ ДОСТАВКИ',
                                                      style: FlutterFlowTheme
                                                              .of(context)
                                                          .bodyLarge
                                                          .override(
                                                            font: GoogleFonts
                                                                .tenorSans(
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500,
                                                              fontStyle:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyLarge
                                                                      .fontStyle,
                                                            ),
                                                            letterSpacing: 0.0,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyLarge
                                                                    .fontStyle,
                                                          ),
                                                    ),
                                                    Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  0.0,
                                                                  6.0,
                                                                  0.0,
                                                                  0.0),
                                                      child: Text(
                                                        'Выберите способ доставки',
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodySmall
                                                                .override(
                                                                  font: GoogleFonts
                                                                      .manrope(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodySmall
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodySmall
                                                                        .fontStyle,
                                                                  ),
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .secondaryText,
                                                                  fontSize:
                                                                      10.0,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodySmall
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodySmall
                                                                      .fontStyle,
                                                                ),
                                                      ),
                                                    ),
                                                    AuthUserStreamWidget(
                                                      builder: (context) =>
                                                          FutureBuilder<
                                                              List<
                                                                  DeliveryRulesRow>>(
                                                        future: (_model
                                                                    .requestCompleter2 ??=
                                                                Completer<
                                                                    List<
                                                                        DeliveryRulesRow>>()
                                                                  ..complete(
                                                                      DeliveryRulesTable()
                                                                          .queryRows(
                                                                    queryFn: (q) =>
                                                                        q.eqOrNull(
                                                                      'country_id',
                                                                      valueOrDefault(
                                                                          currentUserDocument
                                                                              ?.countryId,
                                                                          0),
                                                                    ),
                                                                  )))
                                                            .future,
                                                        builder: (context,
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
                                                          List<DeliveryRulesRow>
                                                              deliveryRulesDeliveryRulesRowList =
                                                              snapshot.data!;

                                                          return Container(
                                                            width: MediaQuery
                                                                        .sizeOf(
                                                                            context)
                                                                    .width *
                                                                1.0,
                                                            height: 50.0,
                                                            decoration:
                                                                BoxDecoration(),
                                                            child: Builder(
                                                              builder:
                                                                  (context) {
                                                                final deliveryType = functions
                                                                        .filterDeliveryRules(
                                                                            deliveryRulesDeliveryRulesRowList
                                                                                .toList(),
                                                                            valueOrDefault<bool>(currentUserDocument?.isMinsk,
                                                                                false))
                                                                        ?.toList() ??
                                                                    [];

                                                                return SingleChildScrollView(
                                                                  scrollDirection:
                                                                      Axis.horizontal,
                                                                  child: Row(
                                                                    mainAxisSize:
                                                                        MainAxisSize
                                                                            .max,
                                                                    children: List.generate(
                                                                        deliveryType
                                                                            .length,
                                                                        (deliveryTypeIndex) {
                                                                      final deliveryTypeItem =
                                                                          deliveryType[
                                                                              deliveryTypeIndex];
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
                                                                          FFAppState().deliveryType =
                                                                              deliveryTypeItem.deliveryType;
                                                                          safeSetState(
                                                                              () {});
                                                                          safeSetState(() =>
                                                                              _model.requestCompleter2 = null);
                                                                          await _model
                                                                              .waitForRequestCompleted2();
                                                                          if (deliveryTypeItem.deliveryType ==
                                                                              DeliveryType
                                                                                  .courier.name) {
                                                                            if (FFAppState().sumCart >=
                                                                                deliveryTypeItem.freeShippingRegular!) {
                                                                              _model.deliverySum = functions.calculateDeliveryCost(deliveryRulesDeliveryRulesRowList.toList(), FFAppState().sumCart, FFAppState().deliveryType, valueOrDefault<bool>(currentUserDocument?.pro, false), valueOrDefault(currentUserDocument?.countryIso, ''));
                                                                              safeSetState(() {});
                                                                              FFAppState().sumDelivery = functions.calculateDeliveryCost(deliveryRulesDeliveryRulesRowList.toList(), FFAppState().sumCart, FFAppState().deliveryType, valueOrDefault<bool>(currentUserDocument?.pro, false), valueOrDefault(currentUserDocument?.countryIso, ''));
                                                                              safeSetState(() {});
                                                                            } else {
                                                                              _model.deliverySum = functions.calculateDeliveryCost(deliveryRulesDeliveryRulesRowList.toList(), FFAppState().sumCart, FFAppState().deliveryType, valueOrDefault<bool>(currentUserDocument?.pro, false), valueOrDefault(currentUserDocument?.countryIso, ''));
                                                                              safeSetState(() {});
                                                                              FFAppState().sumDelivery = functions.calculateDeliveryCost(deliveryRulesDeliveryRulesRowList.toList(), FFAppState().sumCart, FFAppState().deliveryType, valueOrDefault<bool>(currentUserDocument?.pro, false), valueOrDefault(currentUserDocument?.countryIso, ''));
                                                                              safeSetState(() {});
                                                                              if (valueOrDefault<bool>(currentUserDocument?.pro, false)) {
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
                                                                                            text: 'Бесплатная доставка для выбранного способа при сумме заказа от ${deliveryTypeItem.freeShippingPro?.toString()}${valueOrDefault(currentUserDocument?.countryIso, '') == 'RU' ? ' ₽' : ' BYN'}',
                                                                                            buttonTxt: 'Вернуться к покупкам',
                                                                                            action: () async {
                                                                                              FFAppState().deliveryType = 'notSet';
                                                                                              safeSetState(() {});

                                                                                              context.pushNamed(CategoriesWidget.routeName);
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
                                                                                            text: 'Бесплатная доставка для выбранного способа при сумме заказа от ${deliveryTypeItem.freeShippingRegular?.toString()}${valueOrDefault(currentUserDocument?.countryIso, '') == 'RU' ? ' ₽' : ' BYN'}',
                                                                                            buttonTxt: 'Вернуться к покупкам',
                                                                                            action: () async {
                                                                                              FFAppState().deliveryType = 'notSet';
                                                                                              safeSetState(() {});

                                                                                              context.pushNamed(CategoriesWidget.routeName);
                                                                                            },
                                                                                          ),
                                                                                        ),
                                                                                      ),
                                                                                    );
                                                                                  },
                                                                                ).then((value) => safeSetState(() {}));
                                                                              }
                                                                            }
                                                                          } else if (deliveryTypeItem.deliveryType ==
                                                                              DeliveryType
                                                                                  .europost.name) {
                                                                            if (FFAppState().sumCart >=
                                                                                deliveryTypeItem.freeShippingRegular!) {
                                                                              _model.deliverySum = functions.calculateDeliveryCost(deliveryRulesDeliveryRulesRowList.toList(), FFAppState().sumCart, FFAppState().deliveryType, valueOrDefault<bool>(currentUserDocument?.pro, false), valueOrDefault(currentUserDocument?.countryIso, ''));
                                                                              safeSetState(() {});
                                                                              FFAppState().sumDelivery = functions.calculateDeliveryCost(deliveryRulesDeliveryRulesRowList.toList(), FFAppState().sumCart, FFAppState().deliveryType, valueOrDefault<bool>(currentUserDocument?.pro, false), valueOrDefault(currentUserDocument?.countryIso, ''));
                                                                              safeSetState(() {});
                                                                            } else {
                                                                              _model.deliverySum = functions.calculateDeliveryCost(deliveryRulesDeliveryRulesRowList.toList(), FFAppState().sumCart, FFAppState().deliveryType, valueOrDefault<bool>(currentUserDocument?.pro, false), valueOrDefault(currentUserDocument?.countryIso, ''));
                                                                              safeSetState(() {});
                                                                              FFAppState().sumDelivery = functions.calculateDeliveryCost(deliveryRulesDeliveryRulesRowList.toList(), FFAppState().sumCart, FFAppState().deliveryType, valueOrDefault<bool>(currentUserDocument?.pro, false), valueOrDefault(currentUserDocument?.countryIso, ''));
                                                                              safeSetState(() {});
                                                                              if (valueOrDefault<bool>(currentUserDocument?.pro, false)) {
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
                                                                                            text: 'Бесплатная доставка для выбранного способа при сумме заказа от ${deliveryTypeItem.freeShippingPro?.toString()}${valueOrDefault(currentUserDocument?.countryIso, '') == 'RU' ? ' ₽' : ' BYN'}',
                                                                                            buttonTxt: 'Вернуться к покупкам',
                                                                                            action: () async {
                                                                                              FFAppState().deliveryType = 'notSet';
                                                                                              safeSetState(() {});

                                                                                              context.pushNamed(CategoriesWidget.routeName);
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
                                                                                            text: 'Бесплатная доставка для выбранного способа при сумме заказа от ${deliveryTypeItem.freeShippingRegular?.toString()}${valueOrDefault(currentUserDocument?.countryIso, '') == 'RU' ? ' ₽' : ' BYN'}',
                                                                                            buttonTxt: 'Вернуться к покупкам',
                                                                                            action: () async {
                                                                                              FFAppState().deliveryType = 'notSet';
                                                                                              safeSetState(() {});

                                                                                              context.pushNamed(CategoriesWidget.routeName);
                                                                                            },
                                                                                          ),
                                                                                        ),
                                                                                      ),
                                                                                    );
                                                                                  },
                                                                                ).then((value) => safeSetState(() {}));
                                                                              }
                                                                            }
                                                                          } else if (deliveryTypeItem.deliveryType ==
                                                                              DeliveryType
                                                                                  .post.name) {
                                                                            if (FFAppState().sumCart >=
                                                                                deliveryTypeItem.freeShippingRegular!) {
                                                                              _model.deliverySum = functions.calculateDeliveryCost(deliveryRulesDeliveryRulesRowList.toList(), FFAppState().sumCart, FFAppState().deliveryType, valueOrDefault<bool>(currentUserDocument?.pro, false), valueOrDefault(currentUserDocument?.countryIso, ''));
                                                                              safeSetState(() {});
                                                                              FFAppState().sumDelivery = functions.calculateDeliveryCost(deliveryRulesDeliveryRulesRowList.toList(), FFAppState().sumCart, FFAppState().deliveryType, valueOrDefault<bool>(currentUserDocument?.pro, false), valueOrDefault(currentUserDocument?.countryIso, ''));
                                                                              safeSetState(() {});
                                                                            } else {
                                                                              _model.deliverySum = functions.calculateDeliveryCost(deliveryRulesDeliveryRulesRowList.toList(), FFAppState().sumCart, FFAppState().deliveryType, valueOrDefault<bool>(currentUserDocument?.pro, false), valueOrDefault(currentUserDocument?.countryIso, ''));
                                                                              safeSetState(() {});
                                                                              FFAppState().sumDelivery = functions.calculateDeliveryCost(deliveryRulesDeliveryRulesRowList.toList(), FFAppState().sumCart, FFAppState().deliveryType, valueOrDefault<bool>(currentUserDocument?.pro, false), valueOrDefault(currentUserDocument?.countryIso, ''));
                                                                              safeSetState(() {});
                                                                              if (valueOrDefault<bool>(currentUserDocument?.pro, false)) {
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
                                                                                            text: 'Бесплатная доставка для выбранного способа при сумме заказа от ${deliveryTypeItem.freeShippingPro?.toString()}${valueOrDefault(currentUserDocument?.countryIso, '') == 'RU' ? ' ₽' : ' BYN'}',
                                                                                            buttonTxt: 'Вернуться к покупкам',
                                                                                            action: () async {
                                                                                              FFAppState().deliveryType = 'notSet';
                                                                                              safeSetState(() {});

                                                                                              context.pushNamed(CategoriesWidget.routeName);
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
                                                                                            text: 'Бесплатная доставка для выбранного способа при сумме заказа от ${deliveryTypeItem.freeShippingRegular?.toString()}${valueOrDefault(currentUserDocument?.countryIso, '') == 'RU' ? ' ₽' : ' BYN'}',
                                                                                            buttonTxt: 'Вернуться к покупкам',
                                                                                            action: () async {
                                                                                              FFAppState().deliveryType = 'notSet';
                                                                                              safeSetState(() {});

                                                                                              context.pushNamed(CategoriesWidget.routeName);
                                                                                            },
                                                                                          ),
                                                                                        ),
                                                                                      ),
                                                                                    );
                                                                                  },
                                                                                ).then((value) => safeSetState(() {}));
                                                                              }
                                                                            }
                                                                          } else if (deliveryTypeItem.deliveryType ==
                                                                              DeliveryType
                                                                                  .sdek_pvz.name) {
                                                                            if (FFAppState().sumCart >=
                                                                                deliveryTypeItem.freeShippingRegular!) {
                                                                              _model.deliverySum = functions.calculateDeliveryCost(deliveryRulesDeliveryRulesRowList.toList(), FFAppState().sumCart, FFAppState().deliveryType, valueOrDefault<bool>(currentUserDocument?.pro, false), valueOrDefault(currentUserDocument?.countryIso, ''));
                                                                              safeSetState(() {});
                                                                              FFAppState().sumDelivery = functions.calculateDeliveryCost(deliveryRulesDeliveryRulesRowList.toList(), FFAppState().sumCart, FFAppState().deliveryType, valueOrDefault<bool>(currentUserDocument?.pro, false), valueOrDefault(currentUserDocument?.countryIso, ''));
                                                                              safeSetState(() {});
                                                                            } else {
                                                                              _model.deliverySum = functions.calculateDeliveryCost(deliveryRulesDeliveryRulesRowList.toList(), FFAppState().sumCart, FFAppState().deliveryType, valueOrDefault<bool>(currentUserDocument?.pro, false), valueOrDefault(currentUserDocument?.countryIso, ''));
                                                                              safeSetState(() {});
                                                                              FFAppState().sumDelivery = functions.calculateDeliveryCost(deliveryRulesDeliveryRulesRowList.toList(), FFAppState().sumCart, FFAppState().deliveryType, valueOrDefault<bool>(currentUserDocument?.pro, false), valueOrDefault(currentUserDocument?.countryIso, ''));
                                                                              safeSetState(() {});
                                                                              if (valueOrDefault<bool>(currentUserDocument?.pro, false)) {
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
                                                                                            text: 'Бесплатная доставка для выбранного способа при сумме заказа от ${deliveryTypeItem.freeShippingPro?.toString()}${valueOrDefault(currentUserDocument?.countryIso, '') == 'RU' ? ' ₽' : ' BYN'}',
                                                                                            buttonTxt: 'Вернуться к покупкам',
                                                                                            action: () async {
                                                                                              FFAppState().deliveryType = 'notSet';
                                                                                              safeSetState(() {});

                                                                                              context.pushNamed(CategoriesWidget.routeName);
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
                                                                                            text: 'Бесплатная доставка для выбранного способа при сумме заказа от ${deliveryTypeItem.freeShippingRegular?.toString()}${valueOrDefault(currentUserDocument?.countryIso, '') == 'RU' ? ' ₽' : ' BYN'}',
                                                                                            buttonTxt: 'Вернуться к покупкам',
                                                                                            action: () async {
                                                                                              FFAppState().deliveryType = 'notSet';
                                                                                              safeSetState(() {});

                                                                                              context.pushNamed(CategoriesWidget.routeName);
                                                                                            },
                                                                                          ),
                                                                                        ),
                                                                                      ),
                                                                                    );
                                                                                  },
                                                                                ).then((value) => safeSetState(() {}));
                                                                              }
                                                                            }
                                                                          } else if (deliveryTypeItem.deliveryType ==
                                                                              DeliveryType.sdek_courier.name) {
                                                                            if (FFAppState().sumCart >=
                                                                                deliveryTypeItem.freeShippingRegular!) {
                                                                              _model.deliverySum = functions.calculateDeliveryCost(deliveryRulesDeliveryRulesRowList.toList(), FFAppState().sumCart, FFAppState().deliveryType, valueOrDefault<bool>(currentUserDocument?.pro, false), valueOrDefault(currentUserDocument?.countryIso, ''));
                                                                              safeSetState(() {});
                                                                              FFAppState().sumDelivery = functions.calculateDeliveryCost(deliveryRulesDeliveryRulesRowList.toList(), FFAppState().sumCart, FFAppState().deliveryType, valueOrDefault<bool>(currentUserDocument?.pro, false), valueOrDefault(currentUserDocument?.countryIso, ''));
                                                                              safeSetState(() {});
                                                                            } else {
                                                                              _model.deliverySum = functions.calculateDeliveryCost(deliveryRulesDeliveryRulesRowList.toList(), FFAppState().sumCart, FFAppState().deliveryType, valueOrDefault<bool>(currentUserDocument?.pro, false), valueOrDefault(currentUserDocument?.countryIso, ''));
                                                                              safeSetState(() {});
                                                                              FFAppState().sumDelivery = functions.calculateDeliveryCost(deliveryRulesDeliveryRulesRowList.toList(), FFAppState().sumCart, FFAppState().deliveryType, valueOrDefault<bool>(currentUserDocument?.pro, false), valueOrDefault(currentUserDocument?.countryIso, ''));
                                                                              safeSetState(() {});
                                                                              if (valueOrDefault<bool>(currentUserDocument?.pro, false)) {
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
                                                                                            text: 'Бесплатная доставка для выбранного способа при сумме заказа от ${deliveryTypeItem.freeShippingPro?.toString()}${valueOrDefault(currentUserDocument?.countryIso, '') == 'RU' ? ' ₽' : ' BYN'}',
                                                                                            buttonTxt: 'Вернуться к покупкам',
                                                                                            action: () async {
                                                                                              FFAppState().deliveryType = 'notSet';
                                                                                              safeSetState(() {});

                                                                                              context.pushNamed(CategoriesWidget.routeName);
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
                                                                                            text: 'Бесплатная доставка для выбранного способа при сумме заказа от ${deliveryTypeItem.freeShippingRegular?.toString()}${valueOrDefault(currentUserDocument?.countryIso, '') == 'RU' ? ' ₽' : ' BYN'}',
                                                                                            buttonTxt: 'Вернуться к покупкам',
                                                                                            action: () async {
                                                                                              FFAppState().deliveryType = 'notSet';
                                                                                              safeSetState(() {});

                                                                                              context.pushNamed(CategoriesWidget.routeName);
                                                                                            },
                                                                                          ),
                                                                                        ),
                                                                                      ),
                                                                                    );
                                                                                  },
                                                                                ).then((value) => safeSetState(() {}));
                                                                              }
                                                                            }
                                                                          }
                                                                        },
                                                                        child:
                                                                            ChipDeliveryTypeWidget(
                                                                          key: Key(
                                                                              'Key3gs_${deliveryTypeIndex}_of_${deliveryType.length}'),
                                                                          sortDelivery:
                                                                              deliveryTypeItem.deliveryType,
                                                                          selected:
                                                                              FFAppState().deliveryType,
                                                                        ),
                                                                      );
                                                                    }).divide(SizedBox(
                                                                        width:
                                                                            30.0)),
                                                                  ),
                                                                );
                                                              },
                                                            ),
                                                          );
                                                        },
                                                      ),
                                                    ),
                                                    Container(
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
                                                    FutureBuilder<
                                                        List<AddressesRow>>(
                                                      future: AddressesTable()
                                                          .queryRows(
                                                        queryFn: (q) =>
                                                            q.eqOrNull(
                                                          'user_id',
                                                          currentUserUid,
                                                        ),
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

                                                        return Container(
                                                          decoration:
                                                              BoxDecoration(),
                                                          child: Padding(
                                                            padding:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        0.0,
                                                                        12.0,
                                                                        0.0,
                                                                        0.0),
                                                            child: Container(
                                                              decoration:
                                                                  BoxDecoration(),
                                                              child: Builder(
                                                                builder:
                                                                    (context) {
                                                                  if (FFAppState()
                                                                              .deliveryAddress
                                                                              .fullAddress !=
                                                                          '') {
                                                                    return Container(
                                                                      decoration:
                                                                          BoxDecoration(),
                                                                      child:
                                                                          Row(
                                                                        mainAxisSize:
                                                                            MainAxisSize.max,
                                                                        mainAxisAlignment:
                                                                            MainAxisAlignment.spaceBetween,
                                                                        children: [
                                                                          Padding(
                                                                            padding: EdgeInsetsDirectional.fromSTEB(
                                                                                0.0,
                                                                                8.0,
                                                                                0.0,
                                                                                0.0),
                                                                            child:
                                                                                Row(
                                                                              mainAxisSize: MainAxisSize.max,
                                                                              mainAxisAlignment: MainAxisAlignment.start,
                                                                              crossAxisAlignment: CrossAxisAlignment.start,
                                                                              children: [
                                                                                Icon(
                                                                                  Icons.place_outlined,
                                                                                  color: FlutterFlowTheme.of(context).primaryText,
                                                                                  size: 24.0,
                                                                                ),
                                                                                Container(
                                                                                  width: MediaQuery.sizeOf(context).width * 0.63,
                                                                                  decoration: BoxDecoration(),
                                                                                  child: Column(
                                                                                    mainAxisSize: MainAxisSize.max,
                                                                                    mainAxisAlignment: MainAxisAlignment.start,
                                                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                                                    children: [
                                                                                      Row(
                                                                                        mainAxisSize: MainAxisSize.max,
                                                                                        children: [
                                                                                          Expanded(
                                                                                            child: Text(
                                                                                              FFAppState().deliveryAddress.fullAddress != '' ? functions.trimCityLine(FFAppState().deliveryAddress.fullAddress) : 'Выберите адрес',
                                                                                              style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                    fontFamily: FlutterFlowTheme.of(context).bodyMediumFamily,
                                                                                                    color: FFAppState().deliveryAddress.fullAddress != '' ? FlutterFlowTheme.of(context).primaryText : FlutterFlowTheme.of(context).accent1,
                                                                                                    letterSpacing: 0.0,
                                                                                                    fontWeight: FontWeight.normal,
                                                                                                    useGoogleFonts: !FlutterFlowTheme.of(context).bodyMediumIsCustom,
                                                                                                  ),
                                                                                            ),
                                                                                          ),
                                                                                        ],
                                                                                      ),
                                                                                      Row(
                                                                                        mainAxisSize: MainAxisSize.max,
                                                                                        children: [
                                                                                          if (functions.trimAppartmentLine(FFAppState().deliveryAddress.fullAddress) != '')
                                                                                            Expanded(
                                                                                              child: Text(
                                                                                                functions.trimAppartmentLine(FFAppState().deliveryAddress.fullAddress),
                                                                                                style: FlutterFlowTheme.of(context).bodySmall.override(
                                                                                                      fontFamily: FlutterFlowTheme.of(context).bodySmallFamily,
                                                                                                      color: FFAppState().deliveryAddress.fullAddress != '' ? FlutterFlowTheme.of(context).primaryText : FlutterFlowTheme.of(context).accent1,
                                                                                                      letterSpacing: 0.0,
                                                                                                      fontWeight: FontWeight.normal,
                                                                                                      useGoogleFonts: !FlutterFlowTheme.of(context).bodySmallIsCustom,
                                                                                                    ),
                                                                                              ),
                                                                                            ),
                                                                                        ],
                                                                                      ),
                                                                                    ],
                                                                                  ),
                                                                                ),
                                                                              ].divide(SizedBox(width: 2.0)),
                                                                            ),
                                                                          ),
                                                                          FlutterFlowIconButton(
                                                                            borderRadius:
                                                                                8.0,
                                                                            buttonSize:
                                                                                40.0,
                                                                            icon:
                                                                                Icon(
                                                                              Icons.chevron_right_rounded,
                                                                              color: FlutterFlowTheme.of(context).secondary,
                                                                              size: 20.0,
                                                                            ),
                                                                            onPressed:
                                                                                () async {
                                                                              context.pushNamed(SelectAddressWidget.routeName);
                                                                            },
                                                                          ),
                                                                        ],
                                                                      ),
                                                                    );
                                                                  } else {
                                                                    return InkWell(
                                                                      splashColor:
                                                                          Colors
                                                                              .transparent,
                                                                      focusColor:
                                                                          Colors
                                                                              .transparent,
                                                                      hoverColor:
                                                                          Colors
                                                                              .transparent,
                                                                      highlightColor:
                                                                          Colors
                                                                              .transparent,
                                                                      onTap:
                                                                          () async {
                                                                        context.pushNamed(
                                                                            SelectAddressWidget.routeName);
                                                                      },
                                                                      child:
                                                                          Container(
                                                                        decoration:
                                                                            BoxDecoration(),
                                                                        child:
                                                                            Row(
                                                                          mainAxisSize:
                                                                              MainAxisSize.max,
                                                                          children:
                                                                              [
                                                                            Icon(
                                                                              Icons.add,
                                                                              color: FlutterFlowTheme.of(context).accent1,
                                                                              size: 24.0,
                                                                            ),
                                                                            Text(
                                                                              'Добавить адрес доставки',
                                                                              style: FlutterFlowTheme.of(context).bodySmall.override(
                                                                                    fontFamily: FlutterFlowTheme.of(context).bodySmallFamily,
                                                                                    color: FlutterFlowTheme.of(context).accent1,
                                                                                    letterSpacing: 0.0,
                                                                                    fontWeight: FontWeight.w600,
                                                                                    useGoogleFonts: !FlutterFlowTheme.of(context).bodySmallIsCustom,
                                                                                  ),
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
                                                        );
                                                      },
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        0.0, 16.0, 0.0, 0.0),
                                                child: Container(
                                                  width:
                                                      MediaQuery.sizeOf(context)
                                                              .width *
                                                          1.0,
                                                  decoration: BoxDecoration(),
                                                  child: Column(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    mainAxisAlignment:
                                                        MainAxisAlignment.start,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                        'ПОЛУЧАТЕЛЬ',
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyLarge
                                                                .override(
                                                                  font: GoogleFonts
                                                                      .tenorSans(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w500,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyLarge
                                                                        .fontStyle,
                                                                  ),
                                                                  color: FFAppState().selectedRecipient.name !=
                                                                              ''
                                                                      ? FlutterFlowTheme.of(
                                                                              context)
                                                                          .primaryText
                                                                      : FlutterFlowTheme.of(
                                                                              context)
                                                                          .secondaryText,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w500,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyLarge
                                                                      .fontStyle,
                                                                ),
                                                      ),
                                                      Builder(
                                                        builder: (context) {
                                                          if (FFAppState()
                                                                      .selectedRecipient
                                                                      .name !=
                                                                  '') {
                                                            return Container(
                                                              decoration:
                                                                  BoxDecoration(),
                                                              child: Row(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .spaceBetween,
                                                                children: [
                                                                  Flexible(
                                                                    flex: 5,
                                                                    child:
                                                                        Column(
                                                                      mainAxisSize:
                                                                          MainAxisSize
                                                                              .max,
                                                                      children:
                                                                          [
                                                                        Row(
                                                                          mainAxisSize:
                                                                              MainAxisSize.max,
                                                                          children: [
                                                                            Expanded(
                                                                              child: Text(
                                                                                FFAppState().selectedRecipient.fullName,
                                                                                textAlign: TextAlign.justify,
                                                                                style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                      font: GoogleFonts.manrope(
                                                                                        fontWeight: FontWeight.normal,
                                                                                        fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                      ),
                                                                                      color: Color(0xFF797979),
                                                                                      letterSpacing: 0.0,
                                                                                      fontWeight: FontWeight.normal,
                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                    ),
                                                                              ),
                                                                            ),
                                                                          ],
                                                                        ),
                                                                        Row(
                                                                          mainAxisSize:
                                                                              MainAxisSize.max,
                                                                          children: [
                                                                            Text(
                                                                              FFAppState().selectedRecipient.phone,
                                                                              textAlign: TextAlign.justify,
                                                                              style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                    font: GoogleFonts.manrope(
                                                                                      fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                    ),
                                                                                    color: Color(0xFF797979),
                                                                                    letterSpacing: 0.0,
                                                                                    fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                            ),
                                                                          ],
                                                                        ),
                                                                        Row(
                                                                          mainAxisSize:
                                                                              MainAxisSize.max,
                                                                          children: [
                                                                            Expanded(
                                                                              child: Text(
                                                                                FFAppState().selectedRecipient.email,
                                                                                textAlign: TextAlign.justify,
                                                                                style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                      font: GoogleFonts.manrope(
                                                                                        fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                        fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                      ),
                                                                                      color: Color(0xFF797979),
                                                                                      letterSpacing: 0.0,
                                                                                      fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                    ),
                                                                              ),
                                                                            ),
                                                                          ],
                                                                        ),
                                                                      ].divide(SizedBox(
                                                                              height: 4.0)),
                                                                    ),
                                                                  ),
                                                                  FlutterFlowIconButton(
                                                                    borderRadius:
                                                                        8.0,
                                                                    buttonSize:
                                                                        40.0,
                                                                    icon: Icon(
                                                                      Icons
                                                                          .chevron_right_rounded,
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .secondary,
                                                                      size:
                                                                          20.0,
                                                                    ),
                                                                    onPressed:
                                                                        () async {
                                                                      context.pushNamed(
                                                                          ListRecipientsWidget
                                                                              .routeName);
                                                                    },
                                                                  ),
                                                                ].divide(SizedBox(
                                                                    width:
                                                                        8.0)),
                                                              ),
                                                            );
                                                          } else {
                                                            return InkWell(
                                                              splashColor: Colors
                                                                  .transparent,
                                                              focusColor: Colors
                                                                  .transparent,
                                                              hoverColor: Colors
                                                                  .transparent,
                                                              highlightColor:
                                                                  Colors
                                                                      .transparent,
                                                              onTap: () async {
                                                                context.pushNamed(
                                                                    ListRecipientsWidget
                                                                        .routeName);
                                                              },
                                                              child: Container(
                                                                decoration:
                                                                    BoxDecoration(),
                                                                child: Row(
                                                                  mainAxisSize:
                                                                      MainAxisSize
                                                                          .max,
                                                                  children: [
                                                                    Icon(
                                                                      Icons.add,
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .accent1,
                                                                      size:
                                                                          24.0,
                                                                    ),
                                                                    Text(
                                                                      'Добавить данные получателя',
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodySmall
                                                                          .override(
                                                                            fontFamily:
                                                                                FlutterFlowTheme.of(context).bodySmallFamily,
                                                                            color:
                                                                                FlutterFlowTheme.of(context).accent1,
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FontWeight.w600,
                                                                            useGoogleFonts:
                                                                                !FlutterFlowTheme.of(context).bodySmallIsCustom,
                                                                          ),
                                                                    ),
                                                                  ].divide(SizedBox(
                                                                      width:
                                                                          8.0)),
                                                                ),
                                                              ),
                                                            );
                                                          }
                                                        },
                                                      ),
                                                    ],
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
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 16.0, 0.0, 0.0),
                                  child: Container(
                                    width:
                                        MediaQuery.sizeOf(context).width * 1.0,
                                    decoration: BoxDecoration(),
                                    child: Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          20.0, 0.0, 20.0, 0.0),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          InkWell(
                                            splashColor: Colors.transparent,
                                            focusColor: Colors.transparent,
                                            hoverColor: Colors.transparent,
                                            highlightColor: Colors.transparent,
                                            onTap: () async {
                                              _model.addComment = true;
                                              safeSetState(() {});
                                            },
                                            child: Container(
                                              decoration: BoxDecoration(),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.max,
                                                children: [
                                                  Icon(
                                                    Icons.add_comment_outlined,
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .secondaryText,
                                                    size: 24.0,
                                                  ),
                                                  Text(
                                                    'Комментарий к заказу',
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
                                                          letterSpacing: 0.0,
                                                          useGoogleFonts:
                                                              !FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodyMediumIsCustom,
                                                        ),
                                                  ),
                                                ].divide(SizedBox(width: 4.0)),
                                              ),
                                            ),
                                          ),
                                          if (_model.addComment)
                                            TextFormField(
                                              controller:
                                                  _model.commentTextController,
                                              focusNode:
                                                  _model.commentFocusNode,
                                              onChanged: (_) =>
                                                  EasyDebounce.debounce(
                                                '_model.commentTextController',
                                                Duration(milliseconds: 2000),
                                                () async {
                                                  FFAppState().selectedComment =
                                                      _model
                                                          .commentTextController
                                                          .text;
                                                  safeSetState(() {});
                                                },
                                              ),
                                              autofocus: false,
                                              obscureText: false,
                                              decoration: InputDecoration(
                                                labelStyle: FlutterFlowTheme.of(
                                                        context)
                                                    .labelLarge
                                                    .override(
                                                      fontFamily:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelLargeFamily,
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .primaryText,
                                                      letterSpacing: 0.0,
                                                      useGoogleFonts:
                                                          !FlutterFlowTheme.of(
                                                                  context)
                                                              .labelLargeIsCustom,
                                                    ),
                                                hintText: 'Введите коментарий',
                                                hintStyle: FlutterFlowTheme.of(
                                                        context)
                                                    .bodySmall
                                                    .override(
                                                      fontFamily:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodySmallFamily,
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .secondaryText,
                                                      letterSpacing: 0.0,
                                                      useGoogleFonts:
                                                          !FlutterFlowTheme.of(
                                                                  context)
                                                              .bodySmallIsCustom,
                                                    ),
                                                enabledBorder:
                                                    UnderlineInputBorder(
                                                  borderSide: BorderSide(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .alternate,
                                                    width: 1.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          4.0),
                                                ),
                                                focusedBorder:
                                                    UnderlineInputBorder(
                                                  borderSide: BorderSide(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .primary,
                                                    width: 1.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          4.0),
                                                ),
                                                errorBorder:
                                                    UnderlineInputBorder(
                                                  borderSide: BorderSide(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .error,
                                                    width: 1.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          4.0),
                                                ),
                                                focusedErrorBorder:
                                                    UnderlineInputBorder(
                                                  borderSide: BorderSide(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .error,
                                                    width: 1.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          4.0),
                                                ),
                                                filled: true,
                                                fillColor:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryBackground,
                                                contentPadding:
                                                    EdgeInsetsDirectional
                                                        .fromSTEB(0.0, 16.0,
                                                            16.0, 16.0),
                                              ),
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .bodySmall
                                                      .override(
                                                        fontFamily:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodySmallFamily,
                                                        letterSpacing: 0.0,
                                                        useGoogleFonts:
                                                            !FlutterFlowTheme
                                                                    .of(context)
                                                                .bodySmallIsCustom,
                                                      ),
                                              maxLines: null,
                                              maxLength: 250,
                                              maxLengthEnforcement:
                                                  MaxLengthEnforcement.enforced,
                                              cursorColor:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryText,
                                              validator: _model
                                                  .commentTextControllerValidator
                                                  .asValidator(context),
                                            ),
                                        ].addToEnd(SizedBox(height: 10.0)),
                                      ),
                                    ),
                                  ),
                                ),
                              ].addToEnd(SizedBox(height: 150.0)),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
                if ((isWeb
                        ? MediaQuery.viewInsetsOf(context).bottom > 0
                        : _isKeyboardVisible) ==
                    false)
                  Align(
                    alignment: AlignmentDirectional(0.0, 0.0),
                    child: FutureBuilder<List<ConstantsRow>>(
                      future: AppQueryCache.instance.getOrFetch('constants_single', () => ConstantsTable().querySingleRow(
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
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  Color(0xFFCD8882),
                                ),
                              ),
                            ),
                          );
                        }
                        List<ConstantsRow> columnConstantsRowList =
                            snapshot.data!;

                        final columnConstantsRow =
                            columnConstantsRowList.isNotEmpty
                                ? columnConstantsRowList.first
                                : null;

                        return Column(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            if ((isWeb
                                    ? MediaQuery.viewInsetsOf(context).bottom >
                                        0
                                    : _isKeyboardVisible) ==
                                false)
                              FutureBuilder<List<CartItemsDetailsRow>>(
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
                                        MediaQuery.sizeOf(context).width * 1.0,
                                    decoration: BoxDecoration(
                                      color: FlutterFlowTheme.of(context)
                                          .secondary,
                                    ),
                                    child: Padding(
                                      padding: EdgeInsets.all(20.0),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          Row(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                'Стоимость товаров без скидки',
                                                style:
                                                    FlutterFlowTheme.of(context)
                                                        .bodySmall
                                                        .override(
                                                          fontFamily:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodySmallFamily,
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .secondaryBackground,
                                                          letterSpacing: 0.0,
                                                          useGoogleFonts:
                                                              !FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodySmallIsCustom,
                                                        ),
                                              ),
                                              AuthUserStreamWidget(
                                                builder: (context) => Text(
                                                  valueOrDefault(
                                                              currentUserDocument
                                                                  ?.countryIso,
                                                              '') ==
                                                          'RU'
                                                      ? '${functions.getRoublePrice(FFAppState().sumCart, 1.0).toString()} ₽'
                                                      : '${functions.formatDelivery(FFAppState().sumCart)} BYN',
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodySmall
                                                      .override(
                                                        font:
                                                            GoogleFonts.manrope(
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodySmall
                                                                  .fontStyle,
                                                        ),
                                                        color: FlutterFlowTheme
                                                                .of(context)
                                                            .secondaryBackground,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodySmall
                                                                .fontStyle,
                                                      ),
                                                ),
                                              ),
                                            ],
                                          ),
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 12.0, 0.0, 0.0),
                                            child: Container(
                                              decoration: BoxDecoration(),
                                              child: Visibility(
                                                visible: true,
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Text(
                                                      'Доставка',
                                                      style:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodySmall
                                                              .override(
                                                                fontFamily: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodySmallFamily,
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .secondaryBackground,
                                                                letterSpacing:
                                                                    0.0,
                                                                useGoogleFonts:
                                                                    !FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodySmallIsCustom,
                                                              ),
                                                    ),
                                                    AuthUserStreamWidget(
                                                      builder: (context) =>
                                                          Text(
                                                        valueOrDefault(
                                                                    currentUserDocument
                                                                        ?.countryIso,
                                                                    '') ==
                                                                'RU'
                                                            ? '${functions.getRoublePrice(FFAppState().sumDelivery, 1.0).toString()} ₽'
                                                            : '${functions.formatDelivery(FFAppState().sumDelivery)} BYN',
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodySmall
                                                                .override(
                                                                  font: GoogleFonts
                                                                      .manrope(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w500,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodySmall
                                                                        .fontStyle,
                                                                  ),
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .secondaryBackground,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w500,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodySmall
                                                                      .fontStyle,
                                                                ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 12.0, 0.0, 0.0),
                                            child: Container(
                                              decoration: BoxDecoration(),
                                              child: Visibility(
                                                visible: FFAppState()
                                                            .selectedPromocode
                                                            .name !=
                                                        '',
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Text(
                                                      'Скидка по промокоду',
                                                      style:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodySmall
                                                              .override(
                                                                fontFamily: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodySmallFamily,
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .primary,
                                                                letterSpacing:
                                                                    0.0,
                                                                useGoogleFonts:
                                                                    !FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodySmallIsCustom,
                                                              ),
                                                    ),
                                                    AuthUserStreamWidget(
                                                      builder: (context) =>
                                                          Text(
                                                        valueOrDefault(
                                                                    currentUserDocument
                                                                        ?.countryIso,
                                                                    '') ==
                                                                'RU'
                                                            ? '${functions.getRoublePrice(FFAppState().sumDiscountPromocode, 1.0).toString()} ₽'
                                                            : '${FFAppState().sumDiscountPromocode.toString()} BYN',
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodySmall
                                                                .override(
                                                                  font: GoogleFonts
                                                                      .manrope(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w500,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodySmall
                                                                        .fontStyle,
                                                                  ),
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .primary,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w500,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodySmall
                                                                      .fontStyle,
                                                                ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 12.0, 0.0, 0.0),
                                            child: FutureBuilder<
                                                List<CartSummaryRow>>(
                                              future: (_model
                                                          .requestCompleter3 ??=
                                                      Completer<
                                                          List<
                                                              CartSummaryRow>>()
                                                        ..complete(
                                                            CartSummaryTable()
                                                                .querySingleRow(
                                                          queryFn: (q) =>
                                                              q.eqOrNull(
                                                            'user_id',
                                                            currentUserUid,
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
                                                  decoration: BoxDecoration(),
                                                  child: FutureBuilder<
                                                      List<AdminDataRow>>(
                                                    future: AdminDataTable()
                                                        .querySingleRow(
                                                      queryFn: (q) => q,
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
                                                      List<AdminDataRow>
                                                          adminAdminDataRowList =
                                                          snapshot.data!;

                                                      final adminAdminDataRow =
                                                          adminAdminDataRowList
                                                                  .isNotEmpty
                                                              ? adminAdminDataRowList
                                                                  .first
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
                                                        onTap: () async {
                                                          var _shouldSetState =
                                                              false;
                                                          if (FFAppState()
                                                                  .deliveryType ==
                                                              'notSet') {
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
                                                                          SucElementWidget(
                                                                        text:
                                                                            'Выберите тип доставки',
                                                                      ),
                                                                    ),
                                                                  ),
                                                                );
                                                              },
                                                            ).then((value) =>
                                                                safeSetState(
                                                                    () {}));

                                                            return;
                                                          }
                                                          if (loggedIn) {
                                                            _model.buttonPressed =
                                                                true;
                                                            safeSetState(() {});
                                                            _model.cartCheckResult =
                                                                await CheckCartItemsTimewebCall
                                                                    .call(
                                                              userId:
                                                                  currentUserUid,
                                                            );

                                                            _shouldSetState =
                                                                true;
                                                            _model.isCartOk =
                                                                CheckCartItemsTimewebCall
                                                                    .success(
                                                              (_model.cartCheckResult
                                                                      ?.jsonBody ??
                                                                  ''),
                                                            )!;
                                                            safeSetState(() {});
                                                            if (_model
                                                                    .isCartOk !=
                                                                true) {
                                                              _model.buttonPressed =
                                                                  false;
                                                              safeSetState(
                                                                  () {});
                                                              safeSetState(() =>
                                                                  _model.requestCompleter1 =
                                                                      null);
                                                              await _model
                                                                  .waitForRequestCompleted1();
                                                              safeSetState(() =>
                                                                  _model.requestCompleter3 =
                                                                      null);
                                                              await _model
                                                                  .waitForRequestCompleted3();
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
                                                                              'Количество некоторых товаров изменено. Проверьте корзину.',
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  );
                                                                },
                                                              ).then((value) =>
                                                                  safeSetState(
                                                                      () {}));

                                                              if (_shouldSetState)
                                                                safeSetState(
                                                                    () {});
                                                              return;
                                                            }
                                                            if (cartItemsCartItemsDetailsRowList
                                                                    .length <=
                                                                0) {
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
                                                                              'Добавьте товары в корзину для оформления заказа',
                                                                          buttonTxt:
                                                                              'Добавить',
                                                                          action:
                                                                              () async {
                                                                            context.pushNamed(CategoriesWidget.routeName);
                                                                          },
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  );
                                                                },
                                                              ).then((value) =>
                                                                  safeSetState(
                                                                      () {}));

                                                              if (_shouldSetState)
                                                                safeSetState(
                                                                    () {});
                                                              return;
                                                            }
                                                            if (FFAppState()
                                                                    .sumCart <
                                                                columnConstantsRow!
                                                                    .limitSumOrder
                                                                    .toDouble()) {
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
                                                                              'Минимальная сумма заказа р. Добавьте товары, чтобы оформить доставку.',
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  );
                                                                },
                                                              ).then((value) =>
                                                                  safeSetState(
                                                                      () {}));

                                                              if (_shouldSetState)
                                                                safeSetState(
                                                                    () {});
                                                              return;
                                                            }
                                                            if (!(FFAppState()
                                                                        .deliveryAddress
                                                                        .fullAddress !=
                                                                    '')) {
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
                                                                              'Выберите адрес доставки.',
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  );
                                                                },
                                                              ).then((value) =>
                                                                  safeSetState(
                                                                      () {}));

                                                              if (_shouldSetState)
                                                                safeSetState(
                                                                    () {});
                                                              return;
                                                            }
                                                            if (!(FFAppState()
                                                                        .selectedRecipient
                                                                        .fullName !=
                                                                    '')) {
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
                                                                              'Добавьте данные получателя',
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  );
                                                                },
                                                              ).then((value) =>
                                                                  safeSetState(
                                                                      () {}));

                                                              if (_shouldSetState)
                                                                safeSetState(
                                                                    () {});
                                                              return;
                                                            }
                                                            _model.summOrderFromAction =
                                                                await actions
                                                                    .sumOrderCartItems(
                                                              cartItemsCartItemsDetailsRowList
                                                                  .toList(),
                                                            );
                                                            _shouldSetState =
                                                                true;
                                                            _model.buttonPressed =
                                                                true;
                                                            safeSetState(() {});
                                                            _model.newOrder =
                                                                await OrdersTable()
                                                                    .insert({
                                                              'user_id':
                                                                  currentUserUid,
                                                              'status':
                                                                  StatusOrder
                                                                      .created
                                                                      .name,
                                                              'sum_order':
                                                                  FFAppState()
                                                                      .sumCart,
                                                              'sum_delivery':
                                                                  FFAppState()
                                                                      .sumDelivery,
                                                              'sum_to_pay': functions.sumToPay(
                                                                  FFAppState()
                                                                      .sumCart,
                                                                  FFAppState()
                                                                      .sumDelivery,
                                                                  0),
                                                              'recipient_id':
                                                                  FFAppState()
                                                                      .selectedRecipient
                                                                      .id,
                                                              'currency_rate':
                                                                  1.0,
                                                              'order_type':
                                                                  OrderType
                                                                      .product
                                                                      .name,
                                                              'pro_user':
                                                                  valueOrDefault<
                                                                          bool>(
                                                                      currentUserDocument
                                                                          ?.pro,
                                                                      false),
                                                              'client_address':
                                                                  FFAppState()
                                                                      .deliveryAddress
                                                                      .fullAddress,
                                                              'city': FFAppState()
                                                                  .deliveryAddress
                                                                  .city,
                                                              'comment':
                                                                  FFAppState()
                                                                      .selectedComment,
                                                              'delivery_type':
                                                                  FFAppState()
                                                                      .deliveryType,
                                                            });
                                                            _shouldSetState =
                                                                true;
                                                            if (valueOrDefault(
                                                                    currentUserDocument
                                                                        ?.countryIso,
                                                                    '') ==
                                                                'RU') {
                                                              await OrdersTable()
                                                                  .update(
                                                                data: {
                                                                  'sum_order_currency': functions
                                                                      .getRoublePrice(
                                                                          FFAppState()
                                                                              .sumCart,
                                                                          1.0)
                                                                      .toDouble(),
                                                                  'sum_delivery_currency':
                                                                      FFAppState()
                                                                          .sumDelivery,
                                                                  'sum_to_pay_currency': functions
                                                                      .sumToPayRub(
                                                                          FFAppState()
                                                                              .sumCart,
                                                                          FFAppState()
                                                                              .sumDelivery,
                                                                          0,
                                                                          columnConstantsRow
                                                                              .bynRubRate)
                                                                      .toDouble(),
                                                                  'currency_rate':
                                                                      columnConstantsRow
                                                                          .bynRubRate,
                                                                  'currency_code':
                                                                      'RUB',
                                                                  'sum_order': functions.convertRubOrderByn(
                                                                      FFAppState()
                                                                          .sumCart,
                                                                      columnConstantsRow
                                                                          .bynRubRate),
                                                                },
                                                                matchingRows:
                                                                    (rows) => rows
                                                                        .eqOrNull(
                                                                  'id',
                                                                  _model
                                                                      .newOrder
                                                                      ?.id,
                                                                ),
                                                              );
                                                            }
                                                            if (FFAppState()
                                                                .useBonuses) {
                                                              await OrdersTable()
                                                                  .update(
                                                                data: {
                                                                  'iskra_used':
                                                                      cartSummaryCartSummaryRow
                                                                          ?.maxIskra,
                                                                },
                                                                matchingRows:
                                                                    (rows) => rows
                                                                        .eqOrNull(
                                                                  'id',
                                                                  _model
                                                                      .newOrder
                                                                      ?.id,
                                                                ),
                                                              );
                                                            }
                                                            if (FFAppState()
                                                                        .selectedPromocode
                                                                        .name !=
                                                                    '') {
                                                              if (valueOrDefault(
                                                                      currentUserDocument
                                                                          ?.countryIso,
                                                                      '') ==
                                                                  'RU') {
                                                                await OrdersTable()
                                                                    .update(
                                                                  data: {
                                                                    'promo_id':
                                                                        FFAppState()
                                                                            .selectedPromocode
                                                                            .id,
                                                                    'promo_code':
                                                                        FFAppState()
                                                                            .selectedPromocode
                                                                            .name,
                                                                    'promo_discount': FFAppState()
                                                                        .selectedPromocode
                                                                        .discount
                                                                        .toDouble(),
                                                                    'sum_discount_promo': functions.getPromocodeSumByn(
                                                                        FFAppState()
                                                                            .sumDiscountPromocode,
                                                                        columnConstantsRow
                                                                            .bynRubRate),
                                                                    'sum_disc_promo_cur':
                                                                        FFAppState()
                                                                            .sumDiscountPromocode,
                                                                  },
                                                                  matchingRows:
                                                                      (rows) =>
                                                                          rows.eqOrNull(
                                                                    'id',
                                                                    _model
                                                                        .newOrder
                                                                        ?.id,
                                                                  ),
                                                                );
                                                              } else {
                                                                await OrdersTable()
                                                                    .update(
                                                                  data: {
                                                                    'promo_id':
                                                                        FFAppState()
                                                                            .selectedPromocode
                                                                            .id,
                                                                    'promo_code':
                                                                        FFAppState()
                                                                            .selectedPromocode
                                                                            .name,
                                                                    'promo_discount': FFAppState()
                                                                        .selectedPromocode
                                                                        .discount
                                                                        .toDouble(),
                                                                    'sum_discount_promo':
                                                                        FFAppState()
                                                                            .sumDiscountPromocode,
                                                                    'sum_disc_promo_cur':
                                                                        FFAppState()
                                                                            .sumDiscountPromocode,
                                                                  },
                                                                  matchingRows:
                                                                      (rows) =>
                                                                          rows.eqOrNull(
                                                                    'id',
                                                                    _model
                                                                        .newOrder
                                                                        ?.id,
                                                                  ),
                                                                );
                                                              }
                                                            }
                                                            await NotificationsTable()
                                                                .insert({
                                                              'titel':
                                                                  'Новый заказ',
                                                              'text':
                                                                  'Поступил новый заказ № ${_model.newOrder?.id.toString()}',
                                                              'user_id':
                                                                  adminAdminDataRow
                                                                      ?.userId,
                                                              'order_id': _model
                                                                  .newOrder?.id,
                                                              'status':
                                                                  NotificationStatus
                                                                      .unread
                                                                      .name,
                                                            });
                                                            FFAppState()
                                                                    .useBonuses =
                                                                false;
                                                            FFAppState()
                                                                    .selectedPromocode =
                                                                PromocodeStruct();
                                                            FFAppState()
                                                                    .deliveryType =
                                                                'notSet';
                                                            FFAppState()
                                                                .selectedComment = '';
                                                            safeSetState(() {});
                                                            await showModalBottomSheet(
                                                              isScrollControlled:
                                                                  true,
                                                              backgroundColor:
                                                                  Colors
                                                                      .transparent,
                                                              isDismissible:
                                                                  false,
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
                                                                          SucElementActionWidget(
                                                                        text:
                                                                            'Заказ создан. Сейчас вы будете перенаправлены на оплату.',
                                                                        action:
                                                                            () async {
                                                                          if (valueOrDefault(currentUserDocument?.countryIso, '') ==
                                                                              'RU') {
                                                                            _model.ukassaUrl =
                                                                                await YooKassaTimewebCall.call(
                                                                              order: _model.newOrder?.id.toString(),
                                                                            );

                                                                            if ((_model.ukassaUrl?.succeeded ??
                                                                                true)) {
                                                                              await OrdersTable().update(
                                                                                data: {
                                                                                  'payment_id': YooKassaTimewebCall.paymentID(
                                                                                    (_model.ukassaUrl?.jsonBody ?? ''),
                                                                                  ),
                                                                                },
                                                                                matchingRows: (rows) => rows.eqOrNull(
                                                                                  'id',
                                                                                  _model.newOrder?.id,
                                                                                ),
                                                                              );

                                                                              context.pushNamed(
                                                                                PaymentYouKassaWidget.routeName,
                                                                                queryParameters: {
                                                                                  'paymentUrl': serializeParam(
                                                                                    YooKassaTimewebCall.paymentUrl(
                                                                                      (_model.ukassaUrl?.jsonBody ?? ''),
                                                                                    ),
                                                                                    ParamType.String,
                                                                                  ),
                                                                                  'orderID': serializeParam(
                                                                                    _model.newOrder?.id,
                                                                                    ParamType.int,
                                                                                  ),
                                                                                  'orderType': serializeParam(
                                                                                    OrderType.product.name,
                                                                                    ParamType.String,
                                                                                  ),
                                                                                }.withoutNulls,
                                                                              );
                                                                            } else {
                                                                              await showModalBottomSheet(
                                                                                isScrollControlled: true,
                                                                                backgroundColor: Colors.transparent,
                                                                                isDismissible: false,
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
                                                                                          text: 'Временные неполадки с оплатой. Попробуйте попытку еще раз позднее.',
                                                                                        ),
                                                                                      ),
                                                                                    ),
                                                                                  );
                                                                                },
                                                                              ).then((value) => safeSetState(() {}));

                                                                              await OrdersTable().delete(
                                                                                matchingRows: (rows) => rows.eqOrNull(
                                                                                  'id',
                                                                                  _model.newOrder?.id,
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
                                                                                          text: 'Процесс оплаты прерван',
                                                                                        ),
                                                                                      ),
                                                                                    ),
                                                                                  );
                                                                                },
                                                                              ).then((value) => safeSetState(() {}));

                                                                              context.pushNamed(CartGiftWidget.routeName);
                                                                            }
                                                                          } else {
                                                                            _model.paymentUrl =
                                                                                await BePaidOnRequestCall.call(
                                                                              order: _model.newOrder?.id.toString(),
                                                                            );

                                                                            if ((_model.paymentUrl?.succeeded ??
                                                                                true)) {
                                                                              FFAppState().paymentTokenBepaid = BePaidOnRequestCall.checkoutId(
                                                                                (_model.paymentUrl?.jsonBody ?? ''),
                                                                              )!;
                                                                              safeSetState(() {});

                                                                              context.pushNamed(
                                                                                PaymentBepaidWidget.routeName,
                                                                                queryParameters: {
                                                                                  'urlPayment': serializeParam(
                                                                                    BePaidOnRequestCall.paymentUrl(
                                                                                      (_model.paymentUrl?.jsonBody ?? ''),
                                                                                    ),
                                                                                    ParamType.String,
                                                                                  ),
                                                                                  'orderID': serializeParam(
                                                                                    _model.newOrder?.id,
                                                                                    ParamType.int,
                                                                                  ),
                                                                                  'orderType': serializeParam(
                                                                                    OrderType.product.name,
                                                                                    ParamType.String,
                                                                                  ),
                                                                                }.withoutNulls,
                                                                              );
                                                                            } else {
                                                                              await showModalBottomSheet(
                                                                                isScrollControlled: true,
                                                                                backgroundColor: Colors.transparent,
                                                                                isDismissible: false,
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
                                                                                          text: 'Временные неполадки с оплатой. Попробуйте попытку еще раз позднее.',
                                                                                        ),
                                                                                      ),
                                                                                    ),
                                                                                  );
                                                                                },
                                                                              ).then((value) => safeSetState(() {}));

                                                                              await OrdersTable().delete(
                                                                                matchingRows: (rows) => rows.eqOrNull(
                                                                                  'id',
                                                                                  _model.newOrder?.id,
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
                                                                                          text: 'Процесс оплаты прерван',
                                                                                        ),
                                                                                      ),
                                                                                    ),
                                                                                  );
                                                                                },
                                                                              ).then((value) => safeSetState(() {}));

                                                                              context.pushNamed(CartGiftWidget.routeName);
                                                                            }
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
                                                          } else {
                                                            await showModalBottomSheet(
                                                              isScrollControlled:
                                                                  true,
                                                              backgroundColor:
                                                                  Colors
                                                                      .transparent,
                                                              isDismissible:
                                                                  false,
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
                                                                            'Войдите, чтобы оформить заказ.',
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

                                                          if (_shouldSetState)
                                                            safeSetState(() {});
                                                        },
                                                        child: Container(
                                                          width:
                                                              MediaQuery.sizeOf(
                                                                          context)
                                                                      .width *
                                                                  1.0,
                                                          height: 48.0,
                                                          decoration:
                                                              BoxDecoration(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .primaryText,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        1.0),
                                                            border: Border.all(
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .secondaryBackground,
                                                            ),
                                                          ),
                                                          child: Padding(
                                                            padding:
                                                                EdgeInsetsDirectional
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
                                                                  'ПЕРЕЙТИ К ОПЛАТЕ',
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .override(
                                                                        fontFamily:
                                                                            FlutterFlowTheme.of(context).bodyMediumFamily,
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .secondaryBackground,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        useGoogleFonts:
                                                                            !FlutterFlowTheme.of(context).bodyMediumIsCustom,
                                                                      ),
                                                                ),
                                                                AuthUserStreamWidget(
                                                                  builder:
                                                                      (context) =>
                                                                          Text(
                                                                    valueOrDefault(currentUserDocument?.countryIso,
                                                                                '') ==
                                                                            'RU'
                                                                        ? '${functions.sumToPayRub(FFAppState().sumCart, FFAppState().sumDelivery, 0, columnConstantsRow!.bynRubRate).toString()} ₽'
                                                                        : '${functions.formatDelivery(functions.sumToPay(FFAppState().sumCart, FFAppState().sumDelivery, 0))} BYN',
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .override(
                                                                          font:
                                                                              GoogleFonts.manrope(
                                                                            fontWeight:
                                                                                FontWeight.w500,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                          color:
                                                                              FlutterFlowTheme.of(context).secondaryBackground,
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight:
                                                                              FontWeight.w500,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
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
                                  );
                                },
                              ),
                          ],
                        );
                      },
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
