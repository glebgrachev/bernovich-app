import '/backend/schema/enums/enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'chip_payment_type_model.dart';
export 'chip_payment_type_model.dart';

class ChipPaymentTypeWidget extends StatefulWidget {
  const ChipPaymentTypeWidget({
    super.key,
    required this.paymentType,
    required this.selected,
  });

  final PaymentType? paymentType;
  final PaymentType? selected;

  @override
  State<ChipPaymentTypeWidget> createState() => _ChipPaymentTypeWidgetState();
}

class _ChipPaymentTypeWidgetState extends State<ChipPaymentTypeWidget> {
  late ChipPaymentTypeModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ChipPaymentTypeModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 46.0,
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).primaryBackground,
      ),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(4.0, 4.0, 4.0, 4.0),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            Container(
              width: 18.0,
              height: 18.0,
              decoration: BoxDecoration(),
              child: Builder(
                builder: (context) {
                  if (widget.paymentType == PaymentType.online) {
                    return Builder(
                      builder: (context) {
                        if (widget.paymentType == widget.selected) {
                          return ClipRRect(
                            borderRadius: BorderRadius.circular(0.0),
                            child: SvgPicture.asset(
                              'assets/images/icon-phone-check-pink-fixed-color.svg',
                              width: 80.0,
                              height: 80.0,
                              fit: BoxFit.contain,
                            ),
                          );
                        } else {
                          return ClipRRect(
                            borderRadius: BorderRadius.circular(0.0),
                            child: SvgPicture.asset(
                              'assets/images/icon-phone-check-black-icomoon.svg',
                              width: 80.0,
                              height: 80.0,
                              fit: BoxFit.contain,
                            ),
                          );
                        }
                      },
                    );
                  } else if (widget.paymentType == PaymentType.courier) {
                    return Builder(
                      builder: (context) {
                        if (widget.paymentType == widget.selected) {
                          return ClipRRect(
                            borderRadius: BorderRadius.circular(0.0),
                            child: SvgPicture.asset(
                              'assets/images/wallet_pink.svg',
                              width: 100.0,
                              height: 80.0,
                              fit: BoxFit.cover,
                            ),
                          );
                        } else {
                          return ClipRRect(
                            borderRadius: BorderRadius.circular(0.0),
                            child: SvgPicture.asset(
                              'assets/images/wallet_black.svg',
                              width: 100.0,
                              height: 80.0,
                              fit: BoxFit.cover,
                              alignment: Alignment(0.0, -1.0),
                            ),
                          );
                        }
                      },
                    );
                  } else {
                    return ClipRRect(
                      borderRadius: BorderRadius.circular(0.0),
                      child: Image.asset(
                        'assets/images/xKTzKRvOMzw.jpg',
                        width: 50.0,
                        height: 50.0,
                        fit: BoxFit.contain,
                      ),
                    );
                  }
                },
              ),
            ),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 8.0, 0.0, 0.0),
              child: Text(
                () {
                  if (widget.paymentType == PaymentType.online) {
                    return 'ОНЛАЙН';
                  } else if (widget.paymentType == PaymentType.courier) {
                    return 'НАЛИЧНЫМИ';
                  } else {
                    return 'ОНЛАЙН';
                  }
                }(),
                style: FlutterFlowTheme.of(context).bodyMedium.override(
                      fontFamily: FlutterFlowTheme.of(context).bodyMediumFamily,
                      color: widget.paymentType == widget.selected
                          ? FlutterFlowTheme.of(context).error
                          : FlutterFlowTheme.of(context).secondaryText,
                      fontSize: 10.0,
                      letterSpacing: 0.0,
                      fontWeight: FontWeight.w500,
                      useGoogleFonts:
                          !FlutterFlowTheme.of(context).bodyMediumIsCustom,
                    ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
