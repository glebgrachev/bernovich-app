import '/auth/firebase_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/backend/schema/enums/enums.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/instant_timer.dart';
import '/success/suc_element/suc_element_widget.dart';
import '/warning/warn_element_button/warn_element_button_widget.dart';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'payment_you_kassa_model.dart';
export 'payment_you_kassa_model.dart';

class PaymentYouKassaWidget extends StatefulWidget {
  const PaymentYouKassaWidget({
    super.key,
    required this.paymentUrl,
    required this.orderID,
    required this.orderType,
  });

  final String? paymentUrl;
  final int? orderID;
  final String? orderType;

  static String routeName = 'PaymentYouKassa';
  static String routePath = '/paymentYouKassa';

  @override
  State<PaymentYouKassaWidget> createState() => _PaymentYouKassaWidgetState();
}

class _PaymentYouKassaWidgetState extends State<PaymentYouKassaWidget> {
  late PaymentYouKassaModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PaymentYouKassaModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await actions.lockOrientation();
      await launchURL(widget.paymentUrl!);
      await Future.delayed(
        Duration(
          milliseconds: 5,
        ),
      );
      _model.instantTimer = InstantTimer.periodic(
        duration: Duration(milliseconds: 2000),
        callback: (timer) async {
          _model.paymentStatus = await GetPaymentStatusTimewebCall.call(
            orderId: widget.orderID?.toString(),
          );

          if ((_model.paymentStatus?.succeeded ?? true)) {
            _model.statusPayment = GetPaymentStatusTimewebCall.status(
              (_model.paymentStatus?.jsonBody ?? ''),
            );
            safeSetState(() {});
            if (_model.statusPayment == 'succeeded') {
              _model.instantTimer?.cancel();
              await OrdersTable().update(
                data: {
                  'status_payment_Ukassa': _model.statusPayment,
                  'status_payment': true,
                },
                matchingRows: (rows) => rows.eqOrNull(
                  'id',
                  widget.orderID,
                ),
              );
              FFAppState().deleteCartItems(resetState: true);
              FFAppState().cartItemsCount = 0;
              FFAppState().giftCartItems = [];
              safeSetState(() {});
              if (widget.orderType == OrderType.product.name) {
                context.goNamed(
                  SuccessOrderWidget.routeName,
                  queryParameters: {
                    'orderID': serializeParam(
                      widget.orderID,
                      ParamType.int,
                    ),
                  }.withoutNulls,
                );
              } else {
                final nextProEnds = functions.getProEnd();
                final nextProPromo = functions.generateProPromoCode();
                bool supaUpdated = false;
                try {
                  final updatedRows = await UsersTable().update(
                    data: {
                      'pro': true,
                      'pro_ends': supaSerialize<DateTime>(nextProEnds),
                      'pro_promocode': nextProPromo,
                    },
                    matchingRows: (rows) => rows.eqOrNull(
                      'firebase_uid',
                      currentUserUid,
                    ),
                    returnRows: true,
                  );
                  supaUpdated = updatedRows.isNotEmpty;
                } catch (e) {
                  debugPrint('PRO activation Supabase error: $e');
                }
                if (!supaUpdated) {
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Не удалось активировать PRO-подписку. Обратитесь в поддержку.',
                        ),
                      ),
                    );
                  }
                  return;
                }
                await currentUserReference?.update(createUsersRecordData(
                  pro: true,
                  proEnds: nextProEnds,
                  proPromocode: nextProPromo,
                ));

                context.goNamed(
                  SuccessProWidget.routeName,
                  queryParameters: {
                    'orderID': serializeParam(
                      0,
                      ParamType.int,
                    ),
                  }.withoutNulls,
                );
              }
            } else {
              if (_model.statusPayment == 'canceled') {
                _model.instantTimer?.cancel();
                await OrdersTable().delete(
                  matchingRows: (rows) => rows.eqOrNull(
                    'id',
                    widget.orderID,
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
                            text: 'Оплата не прошла',
                          ),
                        ),
                      ),
                    );
                  },
                ).then((value) => safeSetState(() {}));

                if (widget.orderType == OrderType.product.name) {
                  context.pushNamed(CartGiftWidget.routeName);
                } else {
                  context.pushNamed(ListPromocodesWidget.routeName);
                }
              }
            }
          }
        },
        startImmediately: true,
      );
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
                            text:
                                'Вы действительно хотите прервать процесс оплаты?',
                            buttonTxt: 'Прервать',
                            action: () async {
                              await OrdersTable().delete(
                                matchingRows: (rows) => rows.eqOrNull(
                                  'id',
                                  widget.orderID,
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
                                        FocusManager.instance.primaryFocus
                                            ?.unfocus();
                                      },
                                      child: Padding(
                                        padding:
                                            MediaQuery.viewInsetsOf(context),
                                        child: SucElementWidget(
                                          text: 'Процесс оплаты прерван',
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ).then((value) => safeSetState(() {}));

                              context.goNamed(HomeWidget.routeName);
                            },
                          ),
                        ),
                      ),
                    );
                  },
                ).then((value) => safeSetState(() {}));
              },
            ),
            title: Text(
              'ОПЛАТА ЗАКАЗА',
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
            child: Column(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Align(
                  alignment: AlignmentDirectional(0.0, 0.0),
                  child: Container(
                    height: MediaQuery.sizeOf(context).height * 0.85,
                    decoration: BoxDecoration(),
                    child: Builder(
                      builder: (context) {
                        if (_model.statusPayment == 'pending') {
                          return Column(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  Lottie.network(
                                    'https://lottie.host/c88ae3b3-a7ee-4e7a-a222-898dd4be578e/TY0iINRT59.json',
                                    width: 150.0,
                                    height: 130.0,
                                    fit: BoxFit.cover,
                                    animate: true,
                                  ),
                                  Text(
                                    'Ожидание оплаты',
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMediumFamily,
                                          letterSpacing: 0.0,
                                          useGoogleFonts:
                                              !FlutterFlowTheme.of(context)
                                                  .bodyMediumIsCustom,
                                        ),
                                  ),
                                ].divide(SizedBox(height: 16.0)),
                              ),
                              Align(
                                alignment: AlignmentDirectional(0.0, 1.0),
                                child: Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      16.0, 0.0, 16.0, 0.0),
                                  child: FFButtonWidget(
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
                                                FocusScope.of(context)
                                                    .unfocus();
                                                FocusManager
                                                    .instance.primaryFocus
                                                    ?.unfocus();
                                              },
                                              child: Padding(
                                                padding:
                                                    MediaQuery.viewInsetsOf(
                                                        context),
                                                child: WarnElementButtonWidget(
                                                  text:
                                                      'Вы действительно хотите прервать процесс оплаты?',
                                                  buttonTxt: 'Прервать',
                                                  action: () async {
                                                    await OrdersTable().delete(
                                                      matchingRows: (rows) =>
                                                          rows.eqOrNull(
                                                        'id',
                                                        widget.orderID,
                                                      ),
                                                    );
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
                                                                  SucElementWidget(
                                                                text:
                                                                    'Процесс оплаты прерван',
                                                              ),
                                                            ),
                                                          ),
                                                        );
                                                      },
                                                    ).then((value) =>
                                                        safeSetState(() {}));

                                                    context.pushNamed(
                                                        HomeWidget.routeName);
                                                  },
                                                ),
                                              ),
                                            ),
                                          );
                                        },
                                      ).then((value) => safeSetState(() {}));
                                    },
                                    text: 'Прервать оплату',
                                    options: FFButtonOptions(
                                      width: double.infinity,
                                      height: 48.0,
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 0.0, 0.0, 0.0),
                                      iconPadding:
                                          EdgeInsetsDirectional.fromSTEB(
                                              0.0, 0.0, 0.0, 0.0),
                                      color: FlutterFlowTheme.of(context)
                                          .primaryText,
                                      textStyle: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .override(
                                            fontFamily:
                                                FlutterFlowTheme.of(context)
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
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          );
                        } else if (_model.statusPayment == 'succeeded') {
                          return Column(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Align(
                                alignment: AlignmentDirectional(0.0, 0.0),
                                child: Lottie.asset(
                                  'assets/jsons/Animation_-_1702391807014.json',
                                  width: 150.0,
                                  height: 130.0,
                                  fit: BoxFit.cover,
                                  animate: true,
                                ),
                              ),
                              Text(
                                'Оплата прошла успешно',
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
                              ),
                            ].divide(SizedBox(height: 16.0)),
                          );
                        } else if (_model.statusPayment == 'canceled') {
                          return Column(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Align(
                                alignment: AlignmentDirectional(0.0, 0.0),
                                child: Lottie.asset(
                                  'assets/jsons/Animation_-_1702392000688.json',
                                  width: 150.0,
                                  height: 130.0,
                                  fit: BoxFit.cover,
                                  animate: true,
                                ),
                              ),
                              Text(
                                'Оплата не прошла',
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
                              ),
                            ].divide(SizedBox(height: 16.0)),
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
              ].divide(SizedBox(height: 12.0)),
            ),
          ),
        ),
      ),
    );
  }
}
