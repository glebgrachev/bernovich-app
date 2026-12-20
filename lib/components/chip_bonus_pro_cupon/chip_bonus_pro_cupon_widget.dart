import '/backend/schema/enums/enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'chip_bonus_pro_cupon_model.dart';
export 'chip_bonus_pro_cupon_model.dart';

class ChipBonusProCuponWidget extends StatefulWidget {
  const ChipBonusProCuponWidget({
    super.key,
    required this.bonusProCupon,
    required this.selected,
  });

  final BonusProCupon? bonusProCupon;
  final BonusProCupon? selected;

  @override
  State<ChipBonusProCuponWidget> createState() =>
      _ChipBonusProCuponWidgetState();
}

class _ChipBonusProCuponWidgetState extends State<ChipBonusProCuponWidget> {
  late ChipBonusProCuponModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ChipBonusProCuponModel());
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
        color: FlutterFlowTheme.of(context).primaryBackground,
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
            child: Text(
              () {
                if (widget.bonusProCupon == BonusProCupon.bonus) {
                  return 'БОНУСЫ ISKRA';
                } else if (widget.bonusProCupon == BonusProCupon.pro) {
                  return 'PRO';
                } else if (widget.bonusProCupon == BonusProCupon.referal) {
                  return 'РЕФЕРАЛЬНАЯ';
                } else if (widget.bonusProCupon == BonusProCupon.cupon) {
                  return 'КУПОНЫ';
                } else {
                  return 'БОНУСЫ ISKRA';
                }
              }(),
              style: FlutterFlowTheme.of(context).bodyMedium.override(
                    font: GoogleFonts.tenorSans(
                      fontWeight: FontWeight.w500,
                      fontStyle:
                          FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                    ),
                    color: widget.bonusProCupon == widget.selected
                        ? FlutterFlowTheme.of(context).accent1
                        : FlutterFlowTheme.of(context).primaryText,
                    fontSize: 12.0,
                    letterSpacing: 0.0,
                    fontWeight: FontWeight.w500,
                    fontStyle:
                        FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}
