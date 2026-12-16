// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import '../theme/worthit_theme.dart';

class WorthItTableColumn {
  const WorthItTableColumn({
    required this.label,
    this.flex = 1,
    this.alignment = Alignment.centerLeft,
  });

  final String label;
  final int flex;
  final Alignment alignment;
}

/// Clean, editorial data table with subtle borders and responsive mobile layout.
class WorthItTable<T> extends StatelessWidget {
  const WorthItTable({
    super.key,
    required this.columns,
    required this.rows,
    required this.cellBuilder,
    this.mobileRowBuilder,
    this.onRowTap,
  });

  final List<WorthItTableColumn> columns;
  final List<T> rows;
  final List<Widget> Function(T item) cellBuilder;
  final Widget Function(T item)? mobileRowBuilder;
  final void Function(T item)? onRowTap;

  @override
  Widget build(BuildContext context) {
    final isCompact = MediaQuery.sizeOf(context).width < 720;

    if (isCompact && mobileRowBuilder != null) {
      return Container(
        decoration: BoxDecoration(
          color: WorthItColors.surface,
          borderRadius: BorderRadius.circular(WorthItSpacing.radiusMd),
          border: Border.all(color: WorthItColors.border),
        ),
        child: Column(
          children: [
            for (int i = 0; i < rows.length; i++)
              _HoverableRow(
                onTap: onRowTap != null ? () => onRowTap!(rows[i]) : null,
                showBottomBorder: i < rows.length - 1,
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: mobileRowBuilder!(rows[i]),
                ),
              ),
          ],
        ),
      );
    }

    final textTheme = Theme.of(context).textTheme;

    return Container(
      decoration: BoxDecoration(
        color: WorthItColors.surface,
        borderRadius: BorderRadius.circular(WorthItSpacing.radiusMd),
        border: Border.all(color: WorthItColors.border),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
            decoration: const BoxDecoration(
              color: WorthItColors.background,
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(WorthItSpacing.radiusMd),
              ),
              border: Border(bottom: BorderSide(color: WorthItColors.border)),
            ),
            child: Row(
              children: [
                for (final col in columns)
                  Expanded(
                    flex: col.flex,
                    child: Align(
                      alignment: col.alignment,
                      child: Text(
                        col.label,
                        style: textTheme.labelMedium?.copyWith(
                          color: WorthItColors.textSecondary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          for (int i = 0; i < rows.length; i++)
            _TableDataRow<T>(
              item: rows[i],
              columns: columns,
              cells: cellBuilder(rows[i]),
              showBottomBorder: i < rows.length - 1,
              onTap: onRowTap != null ? () => onRowTap!(rows[i]) : null,
            ),
        ],
      ),
    );
  }
}

class _TableDataRow<T> extends StatelessWidget {
  const _TableDataRow({
    required this.item,
    required this.columns,
    required this.cells,
    required this.showBottomBorder,
    this.onTap,
  });

  final T item;
  final List<WorthItTableColumn> columns;
  final List<Widget> cells;
  final bool showBottomBorder;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return _HoverableRow(
      onTap: onTap,
      showBottomBorder: showBottomBorder,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
        child: Row(
          children: [
            for (int i = 0; i < columns.length; i++)
              Expanded(
                flex: columns[i].flex,
                child: Align(
                  alignment: columns[i].alignment,
                  child: i < cells.length ? cells[i] : const SizedBox.shrink(),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _HoverableRow extends StatefulWidget {
  const _HoverableRow({
    required this.child,
    required this.showBottomBorder,
    this.onTap,
  });

  final Widget child;
  final bool showBottomBorder;
  final VoidCallback? onTap;

  @override
  State<_HoverableRow> createState() => _HoverableRowState();
}

class _HoverableRowState extends State<_HoverableRow> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: widget.onTap != null
          ? SystemMouseCursors.click
          : SystemMouseCursors.basic,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Container(
          decoration: BoxDecoration(
            color: _hovered
                ? WorthItColors.background.withValues(alpha: 0.7)
                : Colors.transparent,
            border: widget.showBottomBorder
                ? const Border(bottom: BorderSide(color: WorthItColors.border))
                : null,
          ),
          child: widget.child,
        ),
      ),
    );
  }
}
