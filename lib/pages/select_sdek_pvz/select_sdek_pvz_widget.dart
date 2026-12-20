import '/auth/firebase_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/components/empty_state_simple/empty_state_simple_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'select_sdek_pvz_model.dart';
export 'select_sdek_pvz_model.dart';

class SelectSdekPvzWidget extends StatefulWidget {
  const SelectSdekPvzWidget({super.key});

  static String routeName = 'SelectSdekPvz';
  static String routePath = '/selectSdekPvz';

  @override
  State<SelectSdekPvzWidget> createState() => _SelectSdekPvzWidgetState();
}

class _SelectSdekPvzWidgetState extends State<SelectSdekPvzWidget> {
  late SelectSdekPvzModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SelectSdekPvzModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await actions.lockOrientation();
      _model.tokenSdek = await TestTokenSdekCall.call(
        clientId: FFAppState().clientidSdek,
        clientSecret: FFAppState().clientsecretSdek,
      );

      if ((_model.tokenSdek?.succeeded ?? true)) {
        FFAppState().JWTSdek = TestTokenSdekCall.token(
          (_model.tokenSdek?.jsonBody ?? ''),
        )!;
        safeSetState(() {});
      }
    });

    _model.cityNameTextController ??= TextEditingController();
    _model.cityNameFocusNode ??= FocusNode();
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
            'ВЫБОР ПВЗ',
            style: FlutterFlowTheme.of(context).labelSmall.override(
                  font: GoogleFonts.tenorSans(
                    fontWeight:
                        FlutterFlowTheme.of(context).labelSmall.fontWeight,
                    fontStyle:
                        FlutterFlowTheme.of(context).labelSmall.fontStyle,
                  ),
                  color: FlutterFlowTheme.of(context).secondary,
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
          child: Visibility(
            visible: responsiveVisibility(
              context: context,
              tablet: false,
              tabletLandscape: false,
              desktop: false,
            ),
            child: Container(
              height: MediaQuery.sizeOf(context).height * 0.9,
              decoration: BoxDecoration(),
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: 50.0,
                        decoration: BoxDecoration(
                          color: FlutterFlowTheme.of(context).primaryBackground,
                          borderRadius: BorderRadius.circular(1.0),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Flexible(
                              child: Container(
                                width: 300.0,
                                child: TextFormField(
                                  controller: _model.cityNameTextController,
                                  focusNode: _model.cityNameFocusNode,
                                  onChanged: (_) => EasyDebounce.debounce(
                                    '_model.cityNameTextController',
                                    Duration(milliseconds: 2000),
                                    () async {
                                      _model.selectedCity =
                                          _model.cityNameTextController.text;
                                      safeSetState(() {});
                                      _model.listCitiesSDEK =
                                          await SdekCitiesCall.call(
                                        token: FFAppState().JWTSdek,
                                        city:
                                            _model.cityNameTextController.text,
                                        country: valueOrDefault(
                                            currentUserDocument?.countryIso,
                                            ''),
                                      );

                                      if ((_model.listCitiesSDEK?.succeeded ??
                                          true)) {
                                        _model.listCities =
                                            ((_model.listCitiesSDEK
                                                                ?.jsonBody ??
                                                            '')
                                                        .toList()
                                                        .map<SdekCityStruct?>(
                                                            SdekCityStruct
                                                                .maybeFromMap)
                                                        .toList()
                                                    as Iterable<
                                                        SdekCityStruct?>)
                                                .withoutNulls
                                                .toList()
                                                .cast<SdekCityStruct>();
                                        safeSetState(() {});
                                      }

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
                                          fontFamily:
                                              FlutterFlowTheme.of(context)
                                                  .labelMediumFamily,
                                          letterSpacing: 0.0,
                                          useGoogleFonts:
                                              !FlutterFlowTheme.of(context)
                                                  .labelMediumIsCustom,
                                        ),
                                    hintText: 'Введите город получателя',
                                    hintStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .override(
                                          fontFamily:
                                              FlutterFlowTheme.of(context)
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
                                        color:
                                            FlutterFlowTheme.of(context).error,
                                        width: 1.0,
                                      ),
                                      borderRadius: BorderRadius.circular(8.0),
                                    ),
                                    focusedErrorBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color:
                                            FlutterFlowTheme.of(context).error,
                                        width: 1.0,
                                      ),
                                      borderRadius: BorderRadius.circular(8.0),
                                    ),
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
                                  cursorColor:
                                      FlutterFlowTheme.of(context).primaryText,
                                  validator: _model
                                      .cityNameTextControllerValidator
                                      .asValidator(context),
                                ),
                              ),
                            ),
                            FlutterFlowIconButton(
                              borderColor: FlutterFlowTheme.of(context)
                                  .primaryBackground,
                              borderRadius: 8.0,
                              buttonSize: 40.0,
                              fillColor: FlutterFlowTheme.of(context)
                                  .primaryBackground,
                              icon: Icon(
                                Icons.clear,
                                color:
                                    FlutterFlowTheme.of(context).secondaryText,
                                size: 24.0,
                              ),
                              onPressed: () async {
                                _model.selectedCity = null;
                                _model.selectedCityData = null;
                                _model.listPointsSdek = [];
                                _model.listCities = [];
                                safeSetState(() {});
                                FFAppState().selectedSdekPoint =
                                    SdekPointStruct();
                                FFAppState().sumDelivery = 0.0;
                                safeSetState(() {});
                                safeSetState(() {
                                  _model.cityNameTextController?.clear();
                                });
                              },
                            ),
                          ],
                        ),
                      ),
                      Builder(
                        builder: (context) {
                          if (_model.selectedCityData?.code != null) {
                            return Container(
                              width: MediaQuery.sizeOf(context).width * 1.0,
                              decoration: BoxDecoration(),
                              child: Column(
                                mainAxisSize: MainAxisSize.max,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Выбранный город:',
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
                                          fontSize: 16.0,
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
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 10.0, 0.0, 0.0),
                                    child: Text(
                                      _model.selectedCityData!.fullName,
                                      style: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .override(
                                            fontFamily:
                                                FlutterFlowTheme.of(context)
                                                    .labelMediumFamily,
                                            color: FlutterFlowTheme.of(context)
                                                .primaryText,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.normal,
                                            useGoogleFonts:
                                                !FlutterFlowTheme.of(context)
                                                    .labelMediumIsCustom,
                                          ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          } else {
                            return Visibility(
                              visible: _model.listCities.length > 0,
                              child: Container(
                                width: MediaQuery.sizeOf(context).width * 1.0,
                                decoration: BoxDecoration(),
                                child: Column(
                                  mainAxisSize: MainAxisSize.max,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Выберите город:',
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            font: GoogleFonts.tenorSans(
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                            fontSize: 16.0,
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
                                    Builder(
                                      builder: (context) {
                                        final cities =
                                            _model.listCities.toList();
                                        if (cities.isEmpty) {
                                          return EmptyStateSimpleWidget(
                                            icon: Icon(
                                              Icons.domain_disabled_sharp,
                                              size: 90.0,
                                            ),
                                            title: 'ПВЗ не найдены',
                                            body:
                                                'Попробуйте выбрать другой город',
                                          );
                                        }

                                        return SingleChildScrollView(
                                          child: Column(
                                            mainAxisSize: MainAxisSize.max,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: List.generate(
                                                cities.length, (citiesIndex) {
                                              final citiesItem =
                                                  cities[citiesIndex];
                                              return Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        0.0, 10.0, 0.0, 0.0),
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
                                                    _model.selectedCityData =
                                                        citiesItem;
                                                    safeSetState(() {});
                                                    _model.pointsList =
                                                        await SdekPointsCall
                                                            .call(
                                                      token:
                                                          FFAppState().JWTSdek,
                                                      cityCode: citiesItem.code
                                                          .toString(),
                                                    );

                                                    if ((_model.pointsList
                                                            ?.succeeded ??
                                                        true)) {
                                                      _model.listPointsSdek = functions
                                                          .parseSdekPoints((_model
                                                                  .pointsList
                                                                  ?.jsonBody ??
                                                              ''))
                                                          .toList()
                                                          .cast<
                                                              SdekPointStruct>();
                                                      safeSetState(() {});
                                                    }

                                                    safeSetState(() {});
                                                  },
                                                  child: Text(
                                                    valueOrDefault<String>(
                                                      citiesItem.fullName,
                                                      'г.Москва',
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .labelMedium
                                                        .override(
                                                          fontFamily:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMediumFamily,
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .primaryText,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.normal,
                                                          useGoogleFonts:
                                                              !FlutterFlowTheme
                                                                      .of(context)
                                                                  .labelMediumIsCustom,
                                                        ),
                                                  ),
                                                ),
                                              );
                                            }),
                                          ),
                                        );
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }
                        },
                      ),
                      if (_model.selectedCityData?.fullName != null &&
                          _model.selectedCityData?.fullName != '')
                        Container(
                          decoration: BoxDecoration(),
                          child: Visibility(
                            visible: _model.listPointsSdek.length > 0,
                            child: Builder(
                              builder: (context) {
                                if ((_model.cityNameTextController.text !=
                                            '') &&
                                    (FFAppState()
                                                .selectedSdekPoint
                                                .address ==
                                            '')) {
                                  return Container(
                                    width:
                                        MediaQuery.sizeOf(context).width * 1.0,
                                    decoration: BoxDecoration(),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.max,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Выберите пункт выдачи заказа:',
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
                                                fontSize: 16.0,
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
                                        Builder(
                                          builder: (context) {
                                            final points =
                                                _model.listPointsSdek.toList();
                                            if (points.isEmpty) {
                                              return EmptyStateSimpleWidget(
                                                icon: Icon(
                                                  Icons.domain_disabled_sharp,
                                                  size: 90.0,
                                                ),
                                                title: 'ПВЗ не найдены',
                                                body:
                                                    'Попробуйте выбрать другой город',
                                              );
                                            }

                                            return SingleChildScrollView(
                                              child: Column(
                                                mainAxisSize: MainAxisSize.max,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children:
                                                    List.generate(points.length,
                                                        (pointsIndex) {
                                                  final pointsItem =
                                                      points[pointsIndex];
                                                  return Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(0.0, 10.0,
                                                                0.0, 0.0),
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
                                                        FFAppState()
                                                                .selectedSdekPoint =
                                                            pointsItem;
                                                        safeSetState(() {});
                                                        if (valueOrDefault(
                                                                currentUserDocument
                                                                    ?.countryIso,
                                                                '') ==
                                                            'RU') {
                                                          _model.deliveryCostRus =
                                                              await GetSdekDeliveryPriceCall
                                                                  .call(
                                                            token: FFAppState()
                                                                .JWTSdek,
                                                            type: 1,
                                                            tariffCode: 136,
                                                            currency: 1,
                                                            fromLocation: 9220,
                                                            toLocation:
                                                                pointsItem
                                                                    .cityCode,
                                                            weight: 500,
                                                          );

                                                          if ((_model
                                                                  .deliveryCostRus
                                                                  ?.succeeded ??
                                                              true)) {
                                                            FFAppState()
                                                                    .sumDelivery =
                                                                functions
                                                                    .getRoublePrice(
                                                                        getJsonField(
                                                                          (_model.deliveryCostRus?.jsonBody ??
                                                                              ''),
                                                                          r'''$.total_sum''',
                                                                        ),
                                                                        1.0)
                                                                    .toDouble();
                                                            safeSetState(() {});
                                                          }
                                                        } else {
                                                          _model.deliveryCost =
                                                              await GetSdekDeliveryPriceCall
                                                                  .call(
                                                            token: FFAppState()
                                                                .JWTSdek,
                                                            type: 1,
                                                            tariffCode: 136,
                                                            currency: 7,
                                                            fromLocation: 9220,
                                                            toLocation:
                                                                pointsItem
                                                                    .cityCode,
                                                            weight: 500,
                                                          );

                                                          if ((_model
                                                                  .deliveryCost
                                                                  ?.succeeded ??
                                                              true)) {
                                                            FFAppState()
                                                                    .sumDelivery =
                                                                getJsonField(
                                                              (_model.deliveryCost
                                                                      ?.jsonBody ??
                                                                  ''),
                                                              r'''$.total_sum''',
                                                            );
                                                            safeSetState(() {});
                                                          }
                                                        }

                                                        safeSetState(() {});
                                                      },
                                                      child: Text(
                                                        valueOrDefault<String>(
                                                          pointsItem.address,
                                                          'Адрес ПВЗ',
                                                        ),
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .override(
                                                                  fontFamily: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMediumFamily,
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .primaryText,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .normal,
                                                                  useGoogleFonts:
                                                                      !FlutterFlowTheme.of(
                                                                              context)
                                                                          .labelMediumIsCustom,
                                                                ),
                                                      ),
                                                    ),
                                                  );
                                                }),
                                              ),
                                            );
                                          },
                                        ),
                                      ],
                                    ),
                                  );
                                } else if ((FFAppState()
                                                .selectedSdekPoint
                                                .address !=
                                            '') &&
                                    (_model.cityNameTextController.text !=
                                            '')) {
                                  return Container(
                                    width:
                                        MediaQuery.sizeOf(context).width * 1.0,
                                    decoration: BoxDecoration(),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.max,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Выбранный ПВЗ:',
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.tenorSans(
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
                                        Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 10.0, 0.0, 0.0),
                                          child: Text(
                                            FFAppState()
                                                .selectedSdekPoint
                                                .address,
                                            style: FlutterFlowTheme.of(context)
                                                .labelMedium
                                                .override(
                                                  fontFamily:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .labelMediumFamily,
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .primaryText,
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.normal,
                                                  useGoogleFonts:
                                                      !FlutterFlowTheme.of(
                                                              context)
                                                          .labelMediumIsCustom,
                                                ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                } else {
                                  return Row(
                                    mainAxisSize: MainAxisSize.max,
                                    children: [],
                                  );
                                }
                              },
                            ),
                          ),
                        ),
                      if (FFAppState().sumDelivery > 0.0)
                        Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Стоимость доставки:',
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    font: GoogleFonts.manrope(
                                      fontWeight: FontWeight.w500,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    color: FlutterFlowTheme.of(context)
                                        .primaryText,
                                    fontSize: 16.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w500,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                            ),
                            AuthUserStreamWidget(
                              builder: (context) => Text(
                                '${FFAppState().sumDelivery.toString()}${valueOrDefault(currentUserDocument?.countryIso, '') == 'RU' ? ' ₽' : 'BYN'}',
                                style: FlutterFlowTheme.of(context)
                                    .bodyLarge
                                    .override(
                                      fontFamily: FlutterFlowTheme.of(context)
                                          .bodyLargeFamily,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.w500,
                                      useGoogleFonts:
                                          !FlutterFlowTheme.of(context)
                                              .bodyLargeIsCustom,
                                    ),
                              ),
                            ),
                          ],
                        ),
                      Align(
                        alignment: AlignmentDirectional(0.0, 1.0),
                        child: Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 16.0, 0.0, 16.0),
                          child: FFButtonWidget(
                            onPressed: (FFAppState().selectedSdekPoint.address ==
                                        '')
                                ? null
                                : () async {
                                    context.safePop();
                                  },
                            text: 'Сохранить выбор',
                            options: FFButtonOptions(
                              width: double.infinity,
                              height: 48.0,
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 0.0, 0.0, 0.0),
                              iconPadding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 0.0, 0.0, 0.0),
                              color: FlutterFlowTheme.of(context).secondary,
                              textStyle: FlutterFlowTheme.of(context)
                                  .titleSmall
                                  .override(
                                    fontFamily: FlutterFlowTheme.of(context)
                                        .titleSmallFamily,
                                    color: Colors.white,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w500,
                                    useGoogleFonts:
                                        !FlutterFlowTheme.of(context)
                                            .titleSmallIsCustom,
                                  ),
                              elevation: 0.0,
                              borderSide: BorderSide(
                                color: Color(0x00FCFBFB),
                                width: 0.0,
                              ),
                              borderRadius: BorderRadius.circular(1.0),
                              disabledColor:
                                  FlutterFlowTheme.of(context).secondaryText,
                              disabledTextColor: FlutterFlowTheme.of(context)
                                  .secondaryBackground,
                            ),
                          ),
                        ),
                      ),
                    ].divide(SizedBox(height: 12.0)),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
