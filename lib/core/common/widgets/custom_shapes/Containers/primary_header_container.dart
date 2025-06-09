import 'package:flutter/material.dart';

import '../../../../constants/colors.dart';
import '../curved_edges/curved_edges_widget.dart';
import 'circular_container.dart';

class RPrimaryHeaderContainer extends StatelessWidget {
  const RPrimaryHeaderContainer({
    super.key,
    required this.child,
  });

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return RCurvedEdgeWidget(
      child: Container(
          color: RColors.primary,
          padding: const EdgeInsets.all(0),

          ///-- if [size.isFinite' : is not true in Stack ] error occurred -> README.md file at [DESIGN ERRORS] #1
          child: Stack(
            ///-- Background custom shapes
            children: [
              Positioned(
                  top: -150,
                  right: -250,
                  child: RCircularContainer(
                      backgroundColor: RColors.textWhite.withOpacity(0.1))),
              Positioned(
                  top: 100,
                  right: -300,
                  child: RCircularContainer(
                      backgroundColor: RColors.textWhite.withOpacity(0.1))),
              child,
            ],
          )),
    );
  }
}
