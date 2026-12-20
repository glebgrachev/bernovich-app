import '/backend/schema/enums/enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'chip_order_status_model.dart';
export 'chip_order_status_model.dart';

class ChipOrderStatusWidget extends StatefulWidget {
  const ChipOrderStatusWidget({
    super.key,
    required this.status,
  });

  final String? status;

  @override
  State<ChipOrderStatusWidget> createState() => _ChipOrderStatusWidgetState();
}

class _ChipOrderStatusWidgetState extends State<ChipOrderStatusWidget> {
  late ChipOrderStatusModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ChipOrderStatusModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 20.0,
      decoration: BoxDecoration(
        color: () {
          if (widget.status == StatusOrder.created.name) {
            return Color(0xFFFBF2F3);
          } else if (widget.status == StatusOrder.confirmed.name) {
            return Color(0xFFC6E3FA);
          } else if (widget.status == StatusOrder.canceled.name) {
            return FlutterFlowTheme.of(context).accent3;
          } else if (widget.status == StatusOrder.delivery.name) {
            return Color(0xFFEDE8FF);
          } else if (widget.status == StatusOrder.done.name) {
            return Color(0xFFE6F7D8);
          } else {
            return FlutterFlowTheme.of(context).alternate;
          }
        }(),
        borderRadius: BorderRadius.circular(24.0),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Align(
            alignment: AlignmentDirectional(0.0, 0.0),
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(8.0, 2.0, 8.0, 2.0),
              child: Text(
                () {
                  if (widget.status == StatusOrder.created.name) {
                    return 'НОВЫЙ';
                  } else if (widget.status == StatusOrder.confirmed.name) {
                    return 'В ОБРАБОТКЕ';
                  } else if (widget.status == StatusOrder.delivery.name) {
                    return 'НA ДОСТАВКЕ';
                  } else if (widget.status == StatusOrder.canceled.name) {
                    return 'ОТМЕНЕН';
                  } else if (widget.status == StatusOrder.done.name) {
                    return 'ДОСТАВЛЕН';
                  } else {
                    return 'НЕ ОПРЕДЕЛЕН';
                  }
                }(),
                maxLines: 1,
                style: FlutterFlowTheme.of(context).bodyMedium.override(
                      font: GoogleFonts.manrope(
                        fontWeight:
                            FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                        fontStyle:
                            FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                      ),
                      color: () {
                        if (widget.status == StatusOrder.created.name) {
                          return FlutterFlowTheme.of(context).accent1;
                        } else if (widget.status ==
                            StatusOrder.confirmed.name) {
                          return Color(0xFF0A93FF);
                        } else if (widget.status ==
                            StatusOrder.canceled.name) {
                          return FlutterFlowTheme.of(context).error;
                        } else if (widget.status ==
                            StatusOrder.delivery.name) {
                          return Color(0xFF7D5AFC);
                        } else if (widget.status == StatusOrder.done.name) {
                          return Color(0xFF468216);
                        } else {
                          return FlutterFlowTheme.of(context).primaryText;
                        }
                      }(),
                      fontSize: 12.0,
                      letterSpacing: 0.0,
                      fontWeight:
                          FlutterFlowTheme.of(context).bodyMedium.fontWeight,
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
