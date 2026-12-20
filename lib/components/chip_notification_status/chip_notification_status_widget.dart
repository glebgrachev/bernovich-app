import '/backend/schema/enums/enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'chip_notification_status_model.dart';
export 'chip_notification_status_model.dart';

class ChipNotificationStatusWidget extends StatefulWidget {
  const ChipNotificationStatusWidget({
    super.key,
    required this.status,
    required this.selected,
  });

  final NotificationStatus? status;
  final NotificationStatus? selected;

  @override
  State<ChipNotificationStatusWidget> createState() =>
      _ChipNotificationStatusWidgetState();
}

class _ChipNotificationStatusWidgetState
    extends State<ChipNotificationStatusWidget> {
  late ChipNotificationStatusModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ChipNotificationStatusModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 28.0,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.0),
        border: Border.all(
          color: FlutterFlowTheme.of(context).primaryBackground,
          width: 1.0,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Align(
            alignment: AlignmentDirectional(0.0, 0.0),
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 0.0),
              child: Text(
                () {
                  if (widget.status == NotificationStatus.all) {
                    return 'Все';
                  } else if (widget.status == NotificationStatus.unread) {
                    return 'Новые';
                  } else if (widget.status == NotificationStatus.read) {
                    return 'Архивные';
                  } else {
                    return 'Все';
                  }
                }(),
                style: FlutterFlowTheme.of(context).bodyMedium.override(
                      font: GoogleFonts.tenorSans(
                        fontWeight: FontWeight.w500,
                        fontStyle:
                            FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                      ),
                      color: widget.status == widget.selected
                          ? FlutterFlowTheme.of(context).accent1
                          : FlutterFlowTheme.of(context).primaryText,
                      letterSpacing: 0.0,
                      fontWeight: FontWeight.w500,
                      fontStyle:
                          FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                    ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
