import '/backend/schema/enums/enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'chip_delivery_type_model.dart';
export 'chip_delivery_type_model.dart';

class ChipDeliveryTypeWidget extends StatefulWidget {
  const ChipDeliveryTypeWidget({
    super.key,
    required this.sortDelivery,
    required this.selected,
  });

  final String? sortDelivery;
  final String? selected;

  @override
  State<ChipDeliveryTypeWidget> createState() => _ChipDeliveryTypeWidgetState();
}

class _ChipDeliveryTypeWidgetState extends State<ChipDeliveryTypeWidget> {
  late ChipDeliveryTypeModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ChipDeliveryTypeModel());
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
                  if (widget.sortDelivery == DeliveryType.courier.name) {
                    return Builder(
                      builder: (context) {
                        if (widget.sortDelivery == widget.selected) {
                          return ClipRRect(
                            borderRadius: BorderRadius.circular(0.0),
                            child: SvgPicture.asset(
                              'assets/images/courier_minsk.svg',
                              width: 50.0,
                              height: 50.0,
                              fit: BoxFit.contain,
                            ),
                          );
                        } else {
                          return ClipRRect(
                            borderRadius: BorderRadius.circular(0.0),
                            child: SvgPicture.asset(
                              'assets/images/curierNoActiv.svg',
                              width: 50.0,
                              height: 50.0,
                              fit: BoxFit.contain,
                            ),
                          );
                        }
                      },
                    );
                  } else if (widget.sortDelivery ==
                      DeliveryType.europost.name) {
                    return Builder(
                      builder: (context) {
                        if (widget.sortDelivery == widget.selected) {
                          return ClipRRect(
                            borderRadius: BorderRadius.circular(0.0),
                            child: SvgPicture.asset(
                              'assets/images/europost.svg',
                              width: 50.0,
                              height: 50.0,
                              fit: BoxFit.contain,
                            ),
                          );
                        } else {
                          return ClipRRect(
                            borderRadius: BorderRadius.circular(0.0),
                            child: SvgPicture.asset(
                              'assets/images/euroNoActiv.svg',
                              width: 50.0,
                              height: 50.0,
                              fit: BoxFit.contain,
                              alignment: Alignment(0.0, -1.0),
                            ),
                          );
                        }
                      },
                    );
                  } else if (widget.sortDelivery == DeliveryType.post.name) {
                    return Builder(
                      builder: (context) {
                        if (widget.sortDelivery == widget.selected) {
                          return ClipRRect(
                            borderRadius: BorderRadius.circular(0.0),
                            child: SvgPicture.asset(
                              'assets/images/belpost.svg',
                              width: 50.0,
                              height: 50.0,
                              fit: BoxFit.contain,
                            ),
                          );
                        } else {
                          return ClipRRect(
                            borderRadius: BorderRadius.circular(0.0),
                            child: SvgPicture.asset(
                              'assets/images/postNoActiv.svg',
                              width: 50.0,
                              height: 50.0,
                              fit: BoxFit.contain,
                            ),
                          );
                        }
                      },
                    );
                  } else if (widget.sortDelivery ==
                      DeliveryType.sdek_pvz.name) {
                    return Builder(
                      builder: (context) {
                        if (widget.sortDelivery == widget.selected) {
                          return ClipRRect(
                            borderRadius: BorderRadius.circular(0.0),
                            child: SvgPicture.asset(
                              'assets/images/pvz_sdek.svg',
                              width: 50.0,
                              height: 50.0,
                              fit: BoxFit.contain,
                            ),
                          );
                        } else {
                          return ClipRRect(
                            borderRadius: BorderRadius.circular(0.0),
                            child: SvgPicture.asset(
                              'assets/images/sdekNoActiv.svg',
                              width: 50.0,
                              height: 50.0,
                              fit: BoxFit.contain,
                            ),
                          );
                        }
                      },
                    );
                  } else if (widget.sortDelivery ==
                      DeliveryType.sdek_courier.name) {
                    return Builder(
                      builder: (context) {
                        if (widget.sortDelivery == widget.selected) {
                          return ClipRRect(
                            borderRadius: BorderRadius.circular(0.0),
                            child: SvgPicture.asset(
                              'assets/images/courier_sdek.svg',
                              width: 50.0,
                              height: 50.0,
                              fit: BoxFit.contain,
                            ),
                          );
                        } else {
                          return ClipRRect(
                            borderRadius: BorderRadius.circular(0.0),
                            child: SvgPicture.asset(
                              'assets/images/sdekcurierNoActiv.svg',
                              width: 50.0,
                              height: 50.0,
                              fit: BoxFit.contain,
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
                  if (widget.sortDelivery == DeliveryType.courier.name) {
                    return 'КУРЬЕР';
                  } else if (widget.sortDelivery ==
                      DeliveryType.europost.name) {
                    return 'ПВЗ ЕВРОПОЧТА';
                  } else if (widget.sortDelivery == DeliveryType.post.name) {
                    return 'ПОЧТА РБ';
                  } else if (widget.sortDelivery ==
                      DeliveryType.sdek_pvz.name) {
                    return 'ПВЗ СДЭК';
                  } else if (widget.sortDelivery ==
                      DeliveryType.sdek_courier.name) {
                    return 'КУРЬЕР СДЭК';
                  } else {
                    return 'КУРЬЕР';
                  }
                }(),
                style: FlutterFlowTheme.of(context).bodyMedium.override(
                      fontFamily: FlutterFlowTheme.of(context).bodyMediumFamily,
                      color: widget.sortDelivery == widget.selected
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
