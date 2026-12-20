// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart' hide RepeatMode;
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

class ColorSwatchRow extends StatefulWidget {
  const ColorSwatchRow({
    super.key,
    this.width,
    this.height,
    this.items,
    required this.productID,
  });

  final double? width;
  final double? height;
  final List<ProductsWithDetailsRow>? items;
  final int productID;

  @override
  State<ColorSwatchRow> createState() => _ColorSwatchRowState();
}

class _ColorSwatchRowState extends State<ColorSwatchRow> {
  final ScrollController _scrollController = ScrollController();

  static const double _itemWidth = 38.0;
  static const double _itemSpacing = 4.0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToSelected());
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToSelected() {
    final items = widget.items;
    if (items == null || !_scrollController.hasClients) return;

    final index = items.indexWhere((item) => item.id == widget.productID);
    if (index <= 0) return;

    // Сдвигаем на 4 влево — воздух как между карточками
    final offset = index * (_itemWidth + _itemSpacing) - _itemSpacing;
    final maxOffset = _scrollController.position.maxScrollExtent;

    _scrollController.animateTo(
      offset.clamp(0.0, maxOffset),
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final items = widget.items;

    if (items == null || items.isEmpty) {
      return const SizedBox.shrink();
    }

    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        controller: _scrollController,
        child: Row(
          mainAxisSize: MainAxisSize.max,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ...items.asMap().entries.map((entry) {
              final index = entry.key;
              final item = entry.value;
              final isSelected = item.id == widget.productID;

              return Padding(
                padding: EdgeInsets.only(
                  left: index == 0 ? 0 : _itemSpacing,
                ),
                child: GestureDetector(
                  onTap: isSelected
                      ? null
                      : () => context.pushNamed(
                            'DetailsProductOld',
                            queryParameters: {
                              'productID': serializeParam(
                                item.id,
                                ParamType.int,
                              ),
                            }.withoutNulls,
                          ),
                  child: Container(
                    width: _itemWidth,
                    height: 59,
                    decoration: BoxDecoration(
                      color: isSelected
                          ? FlutterFlowTheme.of(context).secondary
                          : FlutterFlowTheme.of(context).primaryBackground,
                      border: Border.all(
                        color: isSelected
                            ? FlutterFlowTheme.of(context).secondary
                            : FlutterFlowTheme.of(context).secondaryText,
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(2),
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(1),
                            child: Image.network(
                              item.photo ?? '',
                              width: 34,
                              height: 34,
                              fit: BoxFit.cover,
                            ),
                          ),
                          Row(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsetsDirectional.fromSTEB(
                                      0, 6, 0, 0),
                                  child: Text(
                                    item.color ?? '',
                                    maxLines: 1,
                                    overflow: TextOverflow.clip,
                                    style: FlutterFlowTheme.of(context)
                                        .bodySmall
                                        .override(
                                          fontFamily:
                                              FlutterFlowTheme.of(context)
                                                  .bodySmallFamily,
                                          color: isSelected
                                              ? FlutterFlowTheme.of(context)
                                                  .secondaryBackground
                                              : FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          fontSize: 10,
                                          letterSpacing: 0.0,
                                          useGoogleFonts:
                                              !FlutterFlowTheme.of(context)
                                                  .bodySmallIsCustom,
                                        ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }),
            const SizedBox(width: 16),
          ],
        ),
      ),
    );
  }
}
