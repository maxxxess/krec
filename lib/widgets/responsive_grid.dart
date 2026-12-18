import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Equal height cards in [columns] columns (CSS grid with items-stretch).
/// With one column the cards are simply stacked.
///
/// Children must not use LayoutBuilder: it does not work inside IntrinsicHeight.
class ResponsiveGrid extends StatelessWidget {
  const ResponsiveGrid({
    super.key,
    required this.columns,
    required this.children,
    this.gap = 24,
    this.flex,
    this.stretch = true,
  });

  final int columns;
  final List<Widget> children;
  final double gap;
  final List<int>? flex; // column widths, e.g. [699, 493] for a 7 / 5 split
  final bool stretch; // false = cards keep their own height (items-start)

  @override
  Widget build(BuildContext context) {
    if (columns == 1) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: gap.h,
        children: children,
      );
    }
    return Column(
      mainAxisSize: MainAxisSize.min,
      spacing: gap.h,
      children: [for (var start = 0; start < children.length; start += columns) _row(start)],
    );
  }

  Widget _row(int start) {
    final row = Row(
      crossAxisAlignment: stretch ? CrossAxisAlignment.stretch : CrossAxisAlignment.start,
      spacing: gap.w,
      children: [
        for (var i = 0; i < columns; i++)
          Expanded(
            flex: flex?[i] ?? 1,
            child: start + i < children.length ? children[start + i] : const SizedBox.shrink(),
          ),
      ],
    );
    return stretch ? IntrinsicHeight(child: row) : row;
  }
}
