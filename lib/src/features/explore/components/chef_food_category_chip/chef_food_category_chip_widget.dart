import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'chef_food_category_chip_model.dart';
export 'chef_food_category_chip_model.dart';

class ChefFoodCategoryChipWidget extends StatefulWidget {
  const ChefFoodCategoryChipWidget({
    super.key,
    String? image,
    String? label,
  })  : this.image = image ??
            'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/cookio-pu69oi/assets/hlro2g6ym4uq/chinese.png',
        this.label = label ?? 'Chinese';

  final String image;
  final String label;

  @override
  State<ChefFoodCategoryChipWidget> createState() =>
      _ChefFoodCategoryChipWidgetState();
}

class _ChefFoodCategoryChipWidgetState
    extends State<ChefFoodCategoryChipWidget> {
  late ChefFoodCategoryChipModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ChefFoodCategoryChipModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40.0,
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).info02,
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8.0),
            child: Image.network(
              valueOrDefault<String>(
                widget.image,
                'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/cookio-pu69oi/assets/hlro2g6ym4uq/chinese.png',
              ),
              width: 24.0,
              height: 24.0,
              fit: BoxFit.cover,
            ),
          ),
          Text(
            valueOrDefault<String>(
              widget.label,
              'Chinese',
            ),
            style: FlutterFlowTheme.of(context).bodyMedium.override(
                  font: GoogleFonts.poppins(
                    fontWeight: FontWeight.w500,
                    fontStyle:
                        FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                  ),
                  color: FlutterFlowTheme.of(context).primaryText,
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.w500,
                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                ),
          ),
        ]
            .divide(SizedBox(width: 15.0))
            .addToStart(SizedBox(width: 15.0))
            .addToEnd(SizedBox(width: 15.0)),
      ),
    );
  }
}
