import 'package:flutter/material.dart';

class Pill extends StatefulWidget {
  const Pill({super.key, required this.label, this.value, this.onValueChanged});

  final String label;
  final String? value;
  final ValueChanged<String>? onValueChanged;

  @override
  State<Pill> createState() => _PillState();
}

class _PillState extends State<Pill> with SingleTickerProviderStateMixin {
  bool _isEditing = false;
  late TextEditingController _textController;
  late FocusNode _focusNode;
  late AnimationController _controller;
  late Animation<Decoration> _animation;

  @override
  void initState() {
    super.initState();
    _textController = TextEditingController(text: widget.value);
    _focusNode = FocusNode();
    _focusNode.addListener(() {
      if (!_focusNode.hasFocus) {
        setState(() {
          _isEditing = false;
        });
        _controller.reverse();
      }
    });

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    );

    _animation = DecorationTween(
      begin: BoxDecoration(
        borderRadius: BorderRadius.circular(24.0),
        border: Border.all(color: Colors.black, width: 1.0),
      ),
      end: BoxDecoration(
        borderRadius: BorderRadius.circular(24.0),
        border: Border.all(color: Colors.black, width: 1.0),
      ),
    ).animate(_controller);
  }

  @override
  void dispose() {
    _textController.dispose();
    _focusNode.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (widget.value != null) {
          setState(() {
            _isEditing = true;
          });
          _focusNode.requestFocus();
          _controller.forward();
        }
      },
      child: DecoratedBoxTransition(
        decoration: _animation,
        child: _isEditing ? _buildEditingView() : _buildDisplayView(),
      ),
    );
  }

  Widget _buildDisplayView() {
    if (widget.value == null) {
      return Padding(
        padding: const EdgeInsets.only(
          left: 16.0,
          right: 16.0,
          top: 7.0,
          bottom: 9.0,
        ),
        child: Text(
          widget.label,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      );
    } else {
      return IntrinsicHeight(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.only(
                left: 16.0,
                right: 8.5,
                top: 6.0,
                bottom: 8.0,
              ),
              child: Text(
                widget.label,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            const VerticalDivider(indent: 1, endIndent: 1, color: Colors.black),
            Padding(
              padding: const EdgeInsets.only(
                left: 8.5,
                right: 16.0,
                top: 8.0,
                bottom: 8.0,
              ),
              child: Text(widget.value!),
            ),
          ],
        ),
      );
    }
  }

  Widget _buildEditingView() {
    return IntrinsicHeight(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.only(
              left: 16.0,
              right: 8.5,
              top: 6.0,
              bottom: 8.0,
            ),
            child: Text(
              widget.label,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          const VerticalDivider(indent: 1, endIndent: 1, color: Colors.black),
          Padding(
            padding: const EdgeInsets.only(
              left: 8.5,
              right: 16.0,
              top: 8.0,
              bottom: 8.0,
            ),
            child: IntrinsicWidth(
              child: TextField(
                controller: _textController,
                focusNode: _focusNode,
                autofocus: true,
                onSubmitted: (newValue) {
                  widget.onValueChanged?.call(newValue);
                  setState(() {
                    _isEditing = false;
                  });
                  _controller.reverse();
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
