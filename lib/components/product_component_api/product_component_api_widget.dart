import '/auth/firebase_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'product_component_api_model.dart';
export 'product_component_api_model.dart';

class ProductComponentApiWidget extends StatefulWidget {
  const ProductComponentApiWidget({
    super.key,
    required this.addToCart,
    required this.removeCart,
    required this.cartItemsRows,
    required this.favorite,
    required this.unfavorite,
    required this.currencyRate,
    required this.discount,
    bool? isNew,
    bool? isHit,
    required this.subName,
    required this.color,
    required this.name,
    required this.proPriceRub,
    required this.proPriceByn,
    required this.discountPrice,
    required this.fullPrice,
    required this.imagesList,
    required this.productId,
  })  : this.isNew = isNew ?? false,
        this.isHit = isHit ?? false;

  final Future Function()? addToCart;
  final Future Function()? removeCart;
  final List<CartItemsDetailsRow>? cartItemsRows;
  final Future Function()? favorite;
  final Future Function()? unfavorite;
  final double? currencyRate;
  final int? discount;
  final bool isNew;
  final bool isHit;
  final String? subName;
  final String? color;
  final String? name;
  final double? proPriceRub;
  final double? proPriceByn;
  final double? discountPrice;
  final double? fullPrice;
  final List<String>? imagesList;
  final int? productId;

  @override
  State<ProductComponentApiWidget> createState() =>
      _ProductComponentApiWidgetState();
}

class _ProductComponentApiWidgetState extends State<ProductComponentApiWidget> {
  late ProductComponentApiModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ProductComponentApiModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return InkWell(
      splashColor: Colors.transparent,
      focusColor: Colors.transparent,
      hoverColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () async {
        context.pushNamed(
          DetailsProductWidget.routeName,
          queryParameters: {
            'productID': serializeParam(
              widget.productId,
              ParamType.int,
            ),
          }.withoutNulls,
        );
      },
      child: Container(
        width: MediaQuery.sizeOf(context).width * 0.44,
        height: MediaQuery.sizeOf(context).height * 0.341,
        decoration: BoxDecoration(
          color: FlutterFlowTheme.of(context).primaryBackground,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            Stack(
              alignment: AlignmentDirectional(-1.0, 1.0),
              children: [
                Container(
                  width: MediaQuery.sizeOf(context).width * 1.0,
                  height: 176.0,
                  decoration: BoxDecoration(
                    color: FlutterFlowTheme.of(context).primaryBackground,
                    borderRadius: BorderRadius.circular(1.0),
                    border: Border.all(
                      color: widget.isNew
                          ? FlutterFlowTheme.of(context).customColor4
                          : FlutterFlowTheme.of(context).primaryBackground,
                    ),
                  ),
                  child: Builder(
                    builder: (context) {
                      final imagesList = widget.imagesList!.toList();

                      return Container(
                        width: double.infinity,
                        height: 500.0,
                        child: PageView.builder(
                          controller: _model.pageViewController ??=
                              PageController(
                                  initialPage:
                                      max(0, min(0, imagesList.length - 1))),
                          scrollDirection: Axis.horizontal,
                          itemCount: imagesList.length,
                          itemBuilder: (context, imagesListIndex) {
                            final imagesListItem = imagesList[imagesListIndex];
                            return ClipRRect(
                              borderRadius: BorderRadius.circular(1.0),
                              child: CachedNetworkImage(
                                fadeInDuration: Duration(milliseconds: 100),
                                fadeOutDuration: Duration(milliseconds: 100),
                                imageUrl: imagesListItem,
                                width: MediaQuery.sizeOf(context).width * 1.0,
                                height: 176.0,
                                fit: BoxFit.cover,
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
                ),
                Container(
                  height: 176.0,
                  decoration: BoxDecoration(),
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          if ((widget.discount! > 0) &&
                              (valueOrDefault<bool>(
                                      currentUserDocument?.pro, false) ==
                                  false))
                            Align(
                              alignment: AlignmentDirectional(-1.0, -1.0),
                              child: AuthUserStreamWidget(
                                builder: (context) => Container(
                                  width: 36.0,
                                  height: 18.0,
                                  decoration: BoxDecoration(
                                    color: FlutterFlowTheme.of(context)
                                        .secondaryBackground,
                                    image: DecorationImage(
                                      fit: BoxFit.cover,
                                      image: Image.asset(
                                        'assets/images/image_3_(41).png',
                                      ).image,
                                    ),
                                  ),
                                  child: Align(
                                    alignment: AlignmentDirectional(0.0, 0.0),
                                    child: Text(
                                      valueOrDefault<String>(
                                        '-${widget.discount?.toString()}%',
                                        '-5%',
                                      ),
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            fontFamily:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMediumFamily,
                                            fontSize: 10.0,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w600,
                                            useGoogleFonts:
                                                !FlutterFlowTheme.of(context)
                                                    .bodyMediumIsCustom,
                                          ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          if (widget.isNew)
                            Container(
                              width: 50.0,
                              height: 18.0,
                              decoration: BoxDecoration(
                                color: FlutterFlowTheme.of(context)
                                    .secondaryBackground,
                                image: DecorationImage(
                                  fit: BoxFit.cover,
                                  image: Image.asset(
                                    'assets/images/new.png',
                                  ).image,
                                ),
                              ),
                            ),
                          if (widget.isHit)
                            Container(
                              width: 50.0,
                              height: 18.0,
                              decoration: BoxDecoration(
                                color: FlutterFlowTheme.of(context)
                                    .secondaryBackground,
                                image: DecorationImage(
                                  fit: BoxFit.cover,
                                  image: Image.asset(
                                    'assets/images/hit.png',
                                  ).image,
                                ),
                              ),
                            ),
                        ],
                      ),
                      Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(1.0, 0.0, 0.0, 1.0),
                        child: Builder(
                          builder: (context) {
                            if (FFAppState()
                                    .cartItems
                                    .contains(widget.productId) ==
                                false) {
                              return InkWell(
                                splashColor: Colors.transparent,
                                focusColor: Colors.transparent,
                                hoverColor: Colors.transparent,
                                highlightColor: Colors.transparent,
                                onTap: () async {
                                  await widget.addToCart?.call();
                                },
                                child: Container(
                                  width: 40.0,
                                  height: 40.0,
                                  decoration: BoxDecoration(),
                                  child: Padding(
                                    padding: EdgeInsets.all(12.0),
                                    child: Container(
                                      width: 16.0,
                                      height: 16.0,
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(context)
                                            .secondary,
                                        borderRadius:
                                            BorderRadius.circular(1.0),
                                      ),
                                      child: Icon(
                                        Icons.add,
                                        color: FlutterFlowTheme.of(context)
                                            .primary,
                                        size: 10.0,
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            } else {
                              return InkWell(
                                splashColor: Colors.transparent,
                                focusColor: Colors.transparent,
                                hoverColor: Colors.transparent,
                                highlightColor: Colors.transparent,
                                onTap: () async {
                                  await widget.removeCart?.call();
                                },
                                child: Container(
                                  width: 40.0,
                                  height: 40.0,
                                  decoration: BoxDecoration(),
                                  child: Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 4.0, 4.0, 0.0),
                                    child: Stack(
                                      alignment:
                                          AlignmentDirectional(1.0, -1.0),
                                      children: [
                                        Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 8.0, 8.0, 0.0),
                                          child: Container(
                                            width: 16.0,
                                            height: 16.0,
                                            decoration: BoxDecoration(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primary,
                                              borderRadius:
                                                  BorderRadius.circular(1.0),
                                            ),
                                            child: Icon(
                                              Icons.remove_sharp,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryText,
                                              size: 10.0,
                                            ),
                                          ),
                                        ),
                                        Container(
                                          width: 14.0,
                                          height: 14.0,
                                          decoration: BoxDecoration(
                                            color: FlutterFlowTheme.of(context)
                                                .primaryText,
                                            shape: BoxShape.circle,
                                          ),
                                          alignment:
                                              AlignmentDirectional(0.0, 0.0),
                                          child: Text(
                                            '1',
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  fontFamily:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMediumFamily,
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .primary,
                                                  fontSize: 8.0,
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.w600,
                                                  useGoogleFonts:
                                                      !FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMediumIsCustom,
                                                ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 8.0, 0.0, 0.0),
              child: Container(
                width: MediaQuery.sizeOf(context).width * 1.0,
                decoration: BoxDecoration(
                  color: FlutterFlowTheme.of(context).primaryBackground,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${widget.subName} ${widget.color}'.toUpperCase(),
                      style: FlutterFlowTheme.of(context).bodySmall.override(
                            fontFamily:
                                FlutterFlowTheme.of(context).bodySmallFamily,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.w500,
                            useGoogleFonts:
                                !FlutterFlowTheme.of(context).bodySmallIsCustom,
                          ),
                    ),
                    Align(
                      alignment: AlignmentDirectional(1.0, -1.0),
                      child: Builder(
                        builder: (context) {
                          if (FFAppState()
                                  .favorites
                                  .contains(widget.productId) ==
                              true) {
                            return InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                await widget.favorite?.call();
                              },
                              child: Container(
                                width: 40.0,
                                height: 24.0,
                                decoration: BoxDecoration(
                                  color: FlutterFlowTheme.of(context)
                                      .primaryBackground,
                                ),
                                alignment: AlignmentDirectional(1.0, 0.0),
                                child: Icon(
                                  Icons.favorite_sharp,
                                  color:
                                      FlutterFlowTheme.of(context).primaryText,
                                  size: 14.0,
                                ),
                              ),
                            );
                          } else {
                            return InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                await widget.unfavorite?.call();
                              },
                              child: Container(
                                width: 40.0,
                                height: 24.0,
                                decoration: BoxDecoration(),
                                alignment: AlignmentDirectional(1.0, 0.0),
                                child: Icon(
                                  Icons.favorite_border,
                                  color:
                                      FlutterFlowTheme.of(context).primaryText,
                                  size: 14.0,
                                ),
                              ),
                            );
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 4.0, 0.0, 0.0),
              child: Container(
                width: MediaQuery.sizeOf(context).width * 1.0,
                height: 25.0,
                decoration: BoxDecoration(
                  color: FlutterFlowTheme.of(context).primaryBackground,
                ),
                child: Text(
                  valueOrDefault<String>(
                    widget.name,
                    'Название',
                  ),
                  maxLines: 1,
                  style: FlutterFlowTheme.of(context).labelSmall.override(
                        fontFamily:
                            FlutterFlowTheme.of(context).labelSmallFamily,
                        color: FlutterFlowTheme.of(context).secondaryOld,
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.normal,
                        useGoogleFonts:
                            !FlutterFlowTheme.of(context).labelSmallIsCustom,
                      ),
                ),
              ),
            ),
            Align(
              alignment: AlignmentDirectional(-1.0, 0.0),
              child: Container(
                width: MediaQuery.sizeOf(context).width * 1.0,
                decoration: BoxDecoration(),
                child: Builder(
                  builder: (context) {
                    if (widget.discount! > 0) {
                      return Builder(
                        builder: (context) {
                          if (valueOrDefault<bool>(
                                  currentUserDocument?.pro, false) ==
                              true) {
                            return Row(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Text(
                                  valueOrDefault(
                                              currentUserDocument?.countryIso,
                                              '') ==
                                          'RU'
                                      ? '${functions.priceToInt(widget.proPriceRub!).toString()} ₽'
                                      : '${widget.proPriceByn?.toString()} BYN',
                                  maxLines: 1,
                                  style: FlutterFlowTheme.of(context)
                                      .labelSmall
                                      .override(
                                        fontFamily: FlutterFlowTheme.of(context)
                                            .labelSmallFamily,
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryOld,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.w500,
                                        useGoogleFonts:
                                            !FlutterFlowTheme.of(context)
                                                .labelSmallIsCustom,
                                      ),
                                ),
                              ].divide(SizedBox(width: 4.0)),
                            );
                          } else {
                            return Row(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                AuthUserStreamWidget(
                                  builder: (context) => Text(
                                    (valueOrDefault(
                                                    currentUserDocument
                                                        ?.countryIso,
                                                    '') ==
                                                'RU') ||
                                            (FFAppState()
                                                    .selectedCountry
                                                    .isoCode ==
                                                'RU')
                                        ? '${functions.getRoublePrice(widget.discountPrice!, widget.currencyRate).toString()} ₽'
                                        : '${widget.discountPrice?.toString()} BYN',
                                    maxLines: 1,
                                    style: FlutterFlowTheme.of(context)
                                        .labelSmall
                                        .override(
                                          fontFamily:
                                              FlutterFlowTheme.of(context)
                                                  .labelSmallFamily,
                                          color: FlutterFlowTheme.of(context)
                                              .secondaryOld,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.w500,
                                          useGoogleFonts:
                                              !FlutterFlowTheme.of(context)
                                                  .labelSmallIsCustom,
                                        ),
                                  ),
                                ),
                                AuthUserStreamWidget(
                                  builder: (context) => Text(
                                    (valueOrDefault(
                                                    currentUserDocument
                                                        ?.countryIso,
                                                    '') ==
                                                'RU') ||
                                            (FFAppState()
                                                    .selectedCountry
                                                    .isoCode ==
                                                'RU')
                                        ? '${functions.getRoublePrice(widget.fullPrice!, widget.currencyRate).toString()} ₽'
                                        : '${widget.fullPrice?.toString()} BYN',
                                    maxLines: 1,
                                    style: FlutterFlowTheme.of(context)
                                        .labelSmall
                                        .override(
                                          fontFamily:
                                              FlutterFlowTheme.of(context)
                                                  .labelSmallFamily,
                                          color: FlutterFlowTheme.of(context)
                                              .secondaryOld,
                                          fontSize: 10.0,
                                          letterSpacing: 0.0,
                                          decoration:
                                              TextDecoration.lineThrough,
                                          useGoogleFonts:
                                              !FlutterFlowTheme.of(context)
                                                  .labelSmallIsCustom,
                                        ),
                                  ),
                                ),
                              ].divide(SizedBox(width: 4.0)),
                            );
                          }
                        },
                      );
                    } else {
                      return Column(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Builder(
                            builder: (context) {
                              if (valueOrDefault<bool>(
                                      currentUserDocument?.pro, false) ==
                                  true) {
                                return Text(
                                  valueOrDefault(
                                              currentUserDocument?.countryIso,
                                              '') ==
                                          'RU'
                                      ? '${functions.priceToInt(widget.proPriceRub!).toString()} ₽'
                                      : '${widget.proPriceByn?.toString()} BYN',
                                  maxLines: 1,
                                  style: FlutterFlowTheme.of(context)
                                      .labelSmall
                                      .override(
                                        fontFamily: FlutterFlowTheme.of(context)
                                            .labelSmallFamily,
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryOld,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.w500,
                                        useGoogleFonts:
                                            !FlutterFlowTheme.of(context)
                                                .labelSmallIsCustom,
                                      ),
                                );
                              } else {
                                return AuthUserStreamWidget(
                                  builder: (context) => Text(
                                    (valueOrDefault(
                                                    currentUserDocument
                                                        ?.countryIso,
                                                    '') ==
                                                'RU') ||
                                            (FFAppState()
                                                    .selectedCountry
                                                    .isoCode ==
                                                'RU')
                                        ? '${functions.getRoublePrice(widget.discountPrice!, widget.currencyRate).toString()} ₽'
                                        : '${widget.discountPrice?.toString()} BYN',
                                    maxLines: 1,
                                    style: FlutterFlowTheme.of(context)
                                        .labelSmall
                                        .override(
                                          fontFamily:
                                              FlutterFlowTheme.of(context)
                                                  .labelSmallFamily,
                                          color: FlutterFlowTheme.of(context)
                                              .secondaryOld,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.w500,
                                          useGoogleFonts:
                                              !FlutterFlowTheme.of(context)
                                                  .labelSmallIsCustom,
                                        ),
                                  ),
                                );
                              }
                            },
                          ),
                        ],
                      );
                    }
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
