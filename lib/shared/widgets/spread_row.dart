import 'package:flutter/material.dart';

/// Places its children at opposite ends of a line, and wraps them onto separate
/// lines when they do not fit (small phones or large text).
class SpreadRow extends StatelessWidget {
  final List<Widget> children;

  const SpreadRow({super.key, required this.children});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 8,
        runSpacing: 8,
        children: children,
      ),
    );
  }
}
