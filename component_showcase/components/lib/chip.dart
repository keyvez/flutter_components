
import 'package:flutter/material.dart';

/// A simple chip widget.
class BasicChip extends StatelessWidget {
  /// Creates a basic chip.
  const BasicChip({
    super.key,
    required this.label,
  });

  /// The widget to display in the chip.
  final Widget label;

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: label,
    );
  }
}
