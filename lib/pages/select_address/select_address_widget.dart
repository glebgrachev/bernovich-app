import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/backend/supabase/supabase.dart';
import '/components/add_address_new/add_address_new_widget.dart';
import '/components/edit_address/edit_address_widget.dart';
import '/components/empty_state_bern/empty_state_bern_widget.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/success/suc_element/suc_element_widget.dart';
import '/warning/warn_element_button/warn_element_button_widget.dart';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'select_address_model.dart';
import '/shared/index.dart';
export 'select_address_model.dart';

class SelectAddressWidget extends StatefulWidget {
  const SelectAddressWidget({super.key});

  static String routeName = 'SelectAddress';
  static String routePath = '/selectAddress';

  @override
  State<SelectAddressWidget> createState() => _SelectAddressWidgetState();
}

class _SelectAddressWidgetState extends State<SelectAddressWidget>
    with TickerProviderStateMixin {
  late SelectAddressModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  final animationsMap = <String, AnimationInfo>{};

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SelectAddressModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await actions.lockOrientation();
      _model.addresses = await AddressesTable().queryRows(
        queryFn: (q) => q.eqOrNull(
          'user_id',
          currentUserUid,
        ),
      );
      if (_model.addresses!.length <= 0) {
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
                  child: AddAddressNewWidget(),
                ),
              ),
            );
          },
        ).then((value) => safeSetState(() {}));
      }
      safeSetState(() => _model.requestCompleter = null);
      await _model.waitForRequestCompleted();
    });

    animationsMap.addAll({
      'containerOnPageLoadAnimation': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: null,
      ),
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
                if (context.canPop()) {
                  context.pop();
                } else {
                  context.goNamed(MakingOrderWidget.routeName);
                }
              },
            ),
            title: Align(
              alignment: AlignmentDirectional(0.0, -1.0),
              child: Text(
                'ВЫБОР АДРЕСА',
                style: FlutterFlowTheme.of(context).labelSmall.override(
                      font: GoogleFonts.tenorSans(
                        fontWeight: FontWeight.w500,
                        fontStyle:
                            FlutterFlowTheme.of(context).labelSmall.fontStyle,
                      ),
                      color: FlutterFlowTheme.of(context).primaryText,
                      fontSize: 12.0,
                      letterSpacing: 0.0,
                      fontWeight: FontWeight.w500,
                      fontStyle:
                          FlutterFlowTheme.of(context).labelSmall.fontStyle,
                    ),
              ),
            ),
            actions: [
              FutureBuilder<List<AddressesRow>>(
                future: AddressesTable().queryRows(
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
                  List<AddressesRow> containerAddressesRowList = snapshot.data!;

                  return Container(
                    decoration: BoxDecoration(),
                    child: Visibility(
                      visible: (valueOrDefault<bool>(
                                  currentUserDocument?.pro, false) ==
                              false) ||
                          ((valueOrDefault<bool>(
                                      currentUserDocument?.pro, false) ==
                                  true) &&
                              (containerAddressesRowList.length < 2)),
                      child: Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 16.0, 0.0),
                        child: AuthUserStreamWidget(
                          builder: (context) => FlutterFlowIconButton(
                            borderRadius: 8.0,
                            buttonSize: 40.0,
                            icon: Icon(
                              Icons.add,
                              color: FlutterFlowTheme.of(context).primaryText,
                              size: 24.0,
                            ),
                            onPressed: () async {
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
                                        FocusManager.instance.primaryFocus
                                            ?.unfocus();
                                      },
                                      child: Padding(
                                        padding:
                                            MediaQuery.viewInsetsOf(context),
                                        child: AddAddressNewWidget(),
                                      ),
                                    ),
                                  );
                                },
                              ).then((value) => safeSetState(() {}));

                              safeSetState(
                                  () => _model.requestCompleter = null);
                              await _model.waitForRequestCompleted();

                              safeSetState(() {});
                            },
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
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
                    return Container(
                      height: MediaQuery.sizeOf(context).height * 0.89,
                      decoration: BoxDecoration(),
                      child: Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 4.0, 0.0, 0.0),
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Flexible(
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    16.0, 0.0, 16.0, 0.0),
                                child: FutureBuilder<List<AddressesRow>>(
                                  future: (_model.requestCompleter ??=
                                          Completer<List<AddressesRow>>()
                                            ..complete(
                                                AddressesTable().queryRows(
                                              queryFn: (q) => q.eqOrNull(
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
                                          child: CircularProgressIndicator(
                                            valueColor:
                                                AlwaysStoppedAnimation<Color>(
                                              Color(0xFFCD8882),
                                            ),
                                          ),
                                        ),
                                      );
                                    }
                                    List<AddressesRow>
                                        listViewAddressesRowList =
                                        snapshot.data!;

                                    if (listViewAddressesRowList.isEmpty) {
                                      return EmptyStateBernWidget(
                                        title: 'Адреса отсутствуют',
                                        body:
                                            'Добавьте адрес доставки для оформления вашего заказа',
                                      );
                                    }

                                    return ListView.separated(
                                      padding: EdgeInsets.fromLTRB(
                                        0,
                                        0,
                                        0,
                                        56.0,
                                      ),
                                      shrinkWrap: true,
                                      scrollDirection: Axis.vertical,
                                      itemCount:
                                          listViewAddressesRowList.length,
                                      separatorBuilder: (_, __) =>
                                          SizedBox(height: 8.0),
                                      itemBuilder: (context, listViewIndex) {
                                        final listViewAddressesRow =
                                            listViewAddressesRowList[
                                                listViewIndex];
                                        return InkWell(
                                          splashColor: Colors.transparent,
                                          focusColor: Colors.transparent,
                                          hoverColor: Colors.transparent,
                                          highlightColor: Colors.transparent,
                                          onTap: () async {
                                            _model.selectedAddress =
                                                AddressStruct(
                                              fullAddress: listViewAddressesRow
                                                  .fullAddress,
                                              lat: listViewAddressesRow.lat,
                                              lng: listViewAddressesRow.lng,
                                            );
                                            safeSetState(() {});
                                            FFAppState().deliveryAddress =
                                                AddressStruct(
                                              fullAddress: listViewAddressesRow
                                                  .fullAddress,
                                              lat: listViewAddressesRow.lat,
                                              lng: listViewAddressesRow.lng,
                                            );
                                            safeSetState(() {});
                                          },
                                          child: Container(
                                            width: double.infinity,
                                            decoration: BoxDecoration(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryBackground,
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                              border: Border.all(
                                                color: listViewAddressesRow
                                                            .fullAddress ==
                                                        FFAppState()
                                                            .deliveryAddress
                                                            .fullAddress
                                                    ? FlutterFlowTheme.of(
                                                            context)
                                                        .primaryBackground
                                                    : Color(0x00E0E3E7),
                                              ),
                                            ),
                                            child: Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 8.0, 8.0, 8.0),
                                              child: Column(
                                                mainAxisSize: MainAxisSize.max,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Row(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Icon(
                                                        Icons.place_outlined,
                                                        color: listViewAddressesRow.fullAddress ==
                                                                FFAppState()
                                                                    .deliveryAddress
                                                                    .fullAddress
                                                            ? FlutterFlowTheme
                                                                    .of(context)
                                                                .primaryText
                                                            : FlutterFlowTheme
                                                                    .of(context)
                                                                .secondaryText,
                                                        size: 24.0,
                                                      ),
                                                      Flexible(
                                                        flex: 8,
                                                        child: InkWell(
                                                          splashColor: Colors
                                                              .transparent,
                                                          focusColor: Colors
                                                              .transparent,
                                                          hoverColor: Colors
                                                              .transparent,
                                                          highlightColor: Colors
                                                              .transparent,
                                                          onTap: () async {
                                                            _model.selectedAddress =
                                                                AddressStruct(
                                                              fullAddress:
                                                                  listViewAddressesRow
                                                                      .fullAddress,
                                                              lat:
                                                                  listViewAddressesRow
                                                                      .lat,
                                                              lng:
                                                                  listViewAddressesRow
                                                                      .lng,
                                                            );
                                                            safeSetState(() {});
                                                            FFAppState()
                                                                    .deliveryAddress =
                                                                AddressStruct(
                                                              fullAddress:
                                                                  listViewAddressesRow
                                                                      .fullAddress,
                                                              lat:
                                                                  listViewAddressesRow
                                                                      .lat,
                                                              lng:
                                                                  listViewAddressesRow
                                                                      .lng,
                                                            );
                                                            safeSetState(() {});
                                                          },
                                                          child: Column(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            children: [
                                                              Row(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                children: [
                                                                  Expanded(
                                                                    child: Text(
                                                                      functions.trimCityLine(
                                                                          listViewAddressesRow
                                                                              .fullAddress!),
                                                                      textAlign:
                                                                          TextAlign
                                                                              .start,
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.tenorSans(
                                                                              fontWeight: FontWeight.w500,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                            color: listViewAddressesRow.fullAddress == FFAppState().deliveryAddress.fullAddress
                                                                                ? FlutterFlowTheme.of(context).primaryText
                                                                                : FlutterFlowTheme.of(context).secondaryText,
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FontWeight.w500,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                              Row(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                children: [
                                                                  if (functions.trimAppartmentLine(
                                                                              listViewAddressesRow.fullAddress) !=
                                                                          '')
                                                                    Expanded(
                                                                      child:
                                                                          Text(
                                                                        functions
                                                                            .trimAppartmentLine(listViewAddressesRow.fullAddress),
                                                                        textAlign:
                                                                            TextAlign.start,
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .override(
                                                                              font: GoogleFonts.tenorSans(
                                                                                fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                              color: listViewAddressesRow.fullAddress == FFAppState().deliveryAddress.fullAddress ? FlutterFlowTheme.of(context).primaryText : FlutterFlowTheme.of(context).secondaryText,
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                      ),
                                                                    ),
                                                                ],
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                      Builder(
                                                        builder: (context) {
                                                          if (listViewAddressesRow
                                                                  .fullAddress ==
                                                              FFAppState()
                                                                  .deliveryAddress
                                                                  .fullAddress) {
                                                            return FlutterFlowIconButton(
                                                              borderRadius: 8.0,
                                                              buttonSize: 40.0,
                                                              icon: Icon(
                                                                Icons
                                                                    .star_purple500_sharp,
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .secondary,
                                                                size: 24.0,
                                                              ),
                                                              onPressed: () {
                                                                print(
                                                                    'IconButton pressed ...');
                                                              },
                                                            );
                                                          } else {
                                                            return FlutterFlowIconButton(
                                                              borderRadius: 8.0,
                                                              buttonSize: 40.0,
                                                              icon: Icon(
                                                                Icons
                                                                    .star_border_outlined,
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .secondary,
                                                                size: 24.0,
                                                              ),
                                                              onPressed:
                                                                  () async {
                                                                _model.selectedAddress =
                                                                    AddressStruct(
                                                                  fullAddress:
                                                                      listViewAddressesRow
                                                                          .fullAddress,
                                                                  lat:
                                                                      listViewAddressesRow
                                                                          .lat,
                                                                  lng:
                                                                      listViewAddressesRow
                                                                          .lng,
                                                                  city:
                                                                      listViewAddressesRow
                                                                          .city,
                                                                );
                                                                safeSetState(
                                                                    () {});
                                                                FFAppState()
                                                                        .deliveryAddress =
                                                                    AddressStruct(
                                                                  fullAddress:
                                                                      listViewAddressesRow
                                                                          .fullAddress,
                                                                  lat:
                                                                      listViewAddressesRow
                                                                          .lat,
                                                                  lng:
                                                                      listViewAddressesRow
                                                                          .lng,
                                                                );
                                                                safeSetState(
                                                                    () {});
                                                              },
                                                            );
                                                          }
                                                        },
                                                      ),
                                                      FlutterFlowIconButton(
                                                        borderRadius: 8.0,
                                                        buttonSize: 40.0,
                                                        icon: Icon(
                                                          Icons.delete_outline,
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .secondary,
                                                          size: 24.0,
                                                        ),
                                                        onPressed: () async {
                                                          if (valueOrDefault<
                                                                  bool>(
                                                              currentUserDocument
                                                                  ?.pro,
                                                              false)) {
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
                                                                            'Для удаления адреса обратитесь в поддержку.',
                                                                        buttonTxt:
                                                                            'Обратиться',
                                                                        action:
                                                                            () async {
                                                                          context
                                                                              .pushNamed(SupportFormWidget.routeName);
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
                                                                            'Удалить текущий адрес?',
                                                                        buttonTxt:
                                                                            'Удалить',
                                                                        action:
                                                                            () async {
                                                                          await AddressesTable()
                                                                              .delete(
                                                                            matchingRows: (rows) =>
                                                                                rows.eqOrNull(
                                                                              'id',
                                                                              listViewAddressesRow.id,
                                                                            ),
                                                                          );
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
                                                                                      text: 'Адрес удален',
                                                                                    ),
                                                                                  ),
                                                                                ),
                                                                              );
                                                                            },
                                                                          ).then((value) =>
                                                                              safeSetState(() {}));

                                                                          safeSetState(() =>
                                                                              _model.requestCompleter = null);
                                                                          await _model
                                                                              .waitForRequestCompleted();
                                                                          context
                                                                              .safePop();
                                                                        },
                                                                      ),
                                                                    ),
                                                                  ),
                                                                );
                                                              },
                                                            ).then((value) =>
                                                                safeSetState(
                                                                    () {}));

                                                            safeSetState(() =>
                                                                _model.requestCompleter =
                                                                    null);
                                                            await _model
                                                                .waitForRequestCompleted();
                                                          }
                                                        },
                                                      ),
                                                      FlutterFlowIconButton(
                                                        borderRadius: 8.0,
                                                        buttonSize: 40.0,
                                                        icon: Icon(
                                                          Icons.edit_outlined,
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .secondary,
                                                          size: 24.0,
                                                        ),
                                                        onPressed: () async {
                                                          if (valueOrDefault<
                                                                  bool>(
                                                              currentUserDocument
                                                                  ?.pro,
                                                              false)) {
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
                                                                            'Для редактирования адреса обратитесь в поддержку.',
                                                                        buttonTxt:
                                                                            'Обратиться',
                                                                        action:
                                                                            () async {
                                                                          context
                                                                              .pushNamed(SupportFormWidget.routeName);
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
                                                                          EditAddressWidget(
                                                                        addressRow:
                                                                            listViewAddressesRow,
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
                                                      ),
                                                    ].divide(
                                                        SizedBox(width: 4.0)),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ).animateOnPageLoad(
                                          animationsMap[
                                              'containerOnPageLoadAnimation']!,
                                          effects: [
                                            VisibilityEffect(
                                                duration: max(
                                                        1.0,
                                                        [
                                                              valueOrDefault<
                                                                  double>(
                                                                listViewIndex *
                                                                    600,
                                                                0.0,
                                                              ),
                                                              valueOrDefault<
                                                                  double>(
                                                                listViewIndex *
                                                                    600,
                                                                0.0,
                                                              )
                                                            ].reduce((curr,
                                                                    next) =>
                                                                curr < next
                                                                    ? curr
                                                                    : next))
                                                    .toInt()
                                                    .ms),
                                            FadeEffect(
                                              curve: Curves.easeInOut,
                                              delay: valueOrDefault<double>(
                                                listViewIndex * 600,
                                                0.0,
                                              ).ms,
                                              duration: 600.0.ms,
                                              begin: 0.0,
                                              end: 1.0,
                                            ),
                                            MoveEffect(
                                              curve: Curves.easeInOut,
                                              delay: valueOrDefault<double>(
                                                listViewIndex * 600,
                                                0.0,
                                              ).ms,
                                              duration: 600.0.ms,
                                              begin: Offset(-80.0, 0.0),
                                              end: Offset(0.0, 0.0),
                                            ),
                                          ],
                                        );
                                      },
                                    );
                                  },
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
                Padding(
                  padding:
                      EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 16.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Expanded(
                            child: Align(
                              alignment: AlignmentDirectional(0.0, 0.0),
                              child: FFButtonWidget(
                                onPressed: (_model.selectedAddress == null)
                                    ? null
                                    : () async {
                                        FFAppState().deliveryAddress =
                                            AddressStruct(
                                          fullAddress: _model
                                              .selectedAddress?.fullAddress,
                                          lat: _model.selectedAddress?.lat,
                                          lng: _model.selectedAddress?.lng,
                                          city: _model.selectedAddress?.city,
                                        );
                                        context.safePop();
                                      },
                                text: 'Выбрать',
                                options: FFButtonOptions(
                                  width: double.infinity,
                                  height: 48.0,
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 0.0),
                                  iconPadding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 0.0),
                                  color:
                                      FlutterFlowTheme.of(context).primaryText,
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
                                    color: Colors.transparent,
                                    width: 1.0,
                                  ),
                                  borderRadius: BorderRadius.circular(1.0),
                                  disabledColor: Color(0x42B4B8CC),
                                  disabledTextColor:
                                      FlutterFlowTheme.of(context)
                                          .secondaryText,
                                ),
                              ),
                            ),
                          ),
                        ].divide(SizedBox(width: 8.0)),
                      ),
                    ],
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
