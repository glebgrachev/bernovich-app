import '/auth/firebase_auth/auth_util.dart';
import '/backend/schema/enums/enums.dart';
import '/backend/supabase/supabase.dart';
import '/components/card_notification/card_notification_widget.dart';
import '/components/chip_notification_status/chip_notification_status_widget.dart';
import '/components/empty_state_simple/empty_state_simple_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'list_notifications_model.dart';
import '/shared/index.dart';
export 'list_notifications_model.dart';

class ListNotificationsWidget extends StatefulWidget {
  const ListNotificationsWidget({super.key});

  static String routeName = 'ListNotifications';
  static String routePath = '/listNotifications';

  @override
  State<ListNotificationsWidget> createState() =>
      _ListNotificationsWidgetState();
}

class _ListNotificationsWidgetState extends State<ListNotificationsWidget> {
  late ListNotificationsModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ListNotificationsModel());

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
              color: FlutterFlowTheme.of(context).secondary,
              size: 24.0,
            ),
            onPressed: () async {
              context.pop();
            },
          ),
          title: Text(
            'УВЕДОМЛЕНИЯ',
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
                  fontStyle: FlutterFlowTheme.of(context).labelSmall.fontStyle,
                ),
          ),
          actions: [],
          centerTitle: true,
          elevation: 0.0,
        ),
        body: SafeArea(
          top: true,
          child: Container(
            height: MediaQuery.sizeOf(context).height * 0.89,
            decoration: BoxDecoration(),
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(16.0, 4.0, 16.0, 0.0),
              child: Column(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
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
                  Flexible(
                    child: Container(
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
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 0.0, 0.0, 16.0),
                              child: Builder(
                                builder: (context) {
                                  final statusNotifs =
                                      NotificationStatus.values.toList();

                                  return Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: List.generate(statusNotifs.length,
                                        (statusNotifsIndex) {
                                      final statusNotifsItem =
                                          statusNotifs[statusNotifsIndex];
                                      return InkWell(
                                        splashColor: Colors.transparent,
                                        focusColor: Colors.transparent,
                                        hoverColor: Colors.transparent,
                                        highlightColor: Colors.transparent,
                                        onTap: () async {
                                          _model.selected = statusNotifsItem;
                                          safeSetState(() {});
                                        },
                                        child: ChipNotificationStatusWidget(
                                          key: Key(
                                              'Keys38_${statusNotifsIndex}_of_${statusNotifs.length}'),
                                          status: statusNotifsItem,
                                          selected: _model.selected!,
                                        ),
                                      );
                                    }).divide(SizedBox(width: 4.0)),
                                  );
                                },
                              ),
                            ),
                            FutureBuilder<List<NotificationsRow>>(
                              future: (_model.requestCompleter ??= Completer<
                                      List<NotificationsRow>>()
                                    ..complete(NotificationsTable().queryRows(
                                      queryFn: (q) => q
                                          .eqOrNull(
                                            'user_id',
                                            currentUserUid,
                                          )
                                          .order('created_at'),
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
                                List<NotificationsRow>
                                    notificationsNotificationsRowList =
                                    snapshot.data!;

                                return Container(
                                  height:
                                      MediaQuery.sizeOf(context).height * 0.77,
                                  decoration: BoxDecoration(),
                                  child: Builder(
                                    builder: (context) {
                                      final sortNotifications = functions
                                              .sortNotifications(
                                                  notificationsNotificationsRowList
                                                      .toList(),
                                                  _model.selected!)
                                              ?.toList() ??
                                          [];
                                      if (sortNotifications.isEmpty) {
                                        return Center(
                                          child: EmptyStateSimpleWidget(
                                            icon: Icon(
                                              Icons.list_alt,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryText,
                                              size: 90.0,
                                            ),
                                            title: 'Уведомления отсутствуют',
                                            body:
                                                'Нет уведомлений с таким статусом',
                                          ),
                                        );
                                      }

                                      return SingleChildScrollView(
                                        child: Column(
                                          mainAxisSize: MainAxisSize.max,
                                          children: List.generate(
                                                  sortNotifications.length,
                                                  (sortNotificationsIndex) {
                                            final sortNotificationsItem =
                                                sortNotifications[
                                                    sortNotificationsIndex];
                                            return CardNotificationWidget(
                                              key: Key(
                                                  'Keygdx_${sortNotificationsIndex}_of_${sortNotifications.length}'),
                                              notification:
                                                  sortNotificationsItem,
                                              read: () async {
                                                if (sortNotificationsItem
                                                        .status ==
                                                    NotificationStatus
                                                        .unread.name) {
                                                  await NotificationsTable()
                                                      .update(
                                                    data: {
                                                      'status':
                                                          NotificationStatus
                                                              .read.name,
                                                    },
                                                    matchingRows: (rows) =>
                                                        rows.eqOrNull(
                                                      'id',
                                                      sortNotificationsItem.id,
                                                    ),
                                                  );
                                                  safeSetState(() => _model
                                                      .requestCompleter = null);
                                                  await _model
                                                      .waitForRequestCompleted();

                                                  safeSetState(() {});
                                                }
                                              },
                                              delete: () async {
                                                await NotificationsTable()
                                                    .delete(
                                                  matchingRows: (rows) =>
                                                      rows.eqOrNull(
                                                    'id',
                                                    sortNotificationsItem.id,
                                                  ),
                                                );
                                                safeSetState(() => _model
                                                    .requestCompleter = null);
                                                await _model
                                                    .waitForRequestCompleted();

                                                safeSetState(() {});
                                              },
                                            );
                                          })
                                              .divide(SizedBox(height: 12.0))
                                              .addToEnd(SizedBox(height: 56.0)),
                                        ),
                                      );
                                    },
                                  ),
                                );
                              },
                            ),
                          ],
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
    );
  }
}
