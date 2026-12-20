import '/backend/schema/enums/enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'chip_about_model.dart';
export 'chip_about_model.dart';

class ChipAboutWidget extends StatefulWidget {
  const ChipAboutWidget({
    super.key,
    required this.about,
    required this.selected,
  });

  final About? about;
  final About? selected;

  @override
  State<ChipAboutWidget> createState() => _ChipAboutWidgetState();
}

class _ChipAboutWidgetState extends State<ChipAboutWidget> {
  late ChipAboutModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ChipAboutModel());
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
                  if (widget.about == About.about) {
                    return 'О КОМПАНИИ';
                  } else if (widget.about == About.contacts) {
                    return 'КОНТАКТЫ';
                  } else if (widget.about == About.offer) {
                    return 'ОФЕРТА';
                  } else if (widget.about == About.policy) {
                    return 'ПОЛИТИКА КОНФИДЕНЦИАЛЬНОСТИ';
                  } else if (widget.about == About.proOffer) {
                    return 'ОФЕРТА PRO';
                  } else {
                    return 'О компании ';
                  }
                }(),
                style: FlutterFlowTheme.of(context).bodyMedium.override(
                      font: GoogleFonts.tenorSans(
                        fontWeight: FontWeight.w500,
                        fontStyle:
                            FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                      ),
                      color: widget.about == widget.selected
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
