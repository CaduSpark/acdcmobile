import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'recommended_recipe_item_model.dart';
export 'recommended_recipe_item_model.dart';

class RecommendedRecipeItemWidget extends StatefulWidget {
  const RecommendedRecipeItemWidget({
    super.key,
    required this.recipeObj,
  });

  final RecipeStruct? recipeObj;

  @override
  State<RecommendedRecipeItemWidget> createState() =>
      _RecommendedRecipeItemWidgetState();
}

class _RecommendedRecipeItemWidgetState
    extends State<RecommendedRecipeItemWidget> {
  late RecommendedRecipeItemModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => RecommendedRecipeItemModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12.0),
          child: Image.asset(
            'assets/images/Gemini_Generated_Image_q20xqq20xqq20xqq.png',
            width: double.infinity,
            height: 290.0,
            fit: BoxFit.cover,
            alignment: Alignment(0.0, 0.4),
          ),
        ),
        Align(
          alignment: AlignmentDirectional(-1.0, 1.0),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(0.0),
            child: BackdropFilter(
              filter: ImageFilter.blur(
                sigmaX: 2.0,
                sigmaY: 2.0,
              ),
              child: Container(
                decoration: BoxDecoration(
                  color: Color(0x65000000),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(12.0),
                    bottomRight: Radius.circular(12.0),
                    topLeft: Radius.circular(0.0),
                    topRight: Radius.circular(0.0),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
