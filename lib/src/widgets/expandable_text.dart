import 'package:flutter/material.dart';

/// A text widget that can be expanded and collapsed.
class ExpandableText extends StatefulWidget {
  /// The text to display.
  final String text;
  
  /// The maximum number of lines to show when collapsed.
  final int maxLines;
  
  /// The text style.
  final TextStyle? style;
  
  /// The text alignment.
  final TextAlign? textAlign;
  
  /// The text direction.
  final TextDirection? textDirection;
  
  /// The text overflow behavior.
  final TextOverflow? overflow;
  
  /// The text scale factor.
  final double? textScaleFactor;
  
  /// The text to display for the expand/collapse button.
  final String expandText;
  
  /// The text to display for the collapse button.
  final String collapseText;
  
  /// The style for the expand/collapse button.
  final TextStyle? linkStyle;
  
  /// The color of the expand/collapse button.
  final Color? linkColor;
  
  /// The callback when the text is expanded.
  final VoidCallback? onExpanded;
  
  /// The callback when the text is collapsed.
  final VoidCallback? onCollapsed;

  const ExpandableText(
    this.text, {
    super.key,
    this.maxLines = 3,
    this.style,
    this.textAlign,
    this.textDirection,
    this.overflow,
    this.textScaleFactor,
    this.expandText = 'Show more',
    this.collapseText = 'Show less',
    this.linkStyle,
    this.linkColor,
    this.onExpanded,
    this.onCollapsed,
  });

  @override
  State<ExpandableText> createState() => _ExpandableTextState();
}

class _ExpandableTextState extends State<ExpandableText> {
  bool _isExpanded = false;
  bool _isTextOverflowing = false;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final textPainter = TextPainter(
          text: TextSpan(
            text: widget.text,
            style: widget.style ?? Theme.of(context).textTheme.bodyMedium,
          ),
          textDirection: widget.textDirection ?? TextDirection.ltr,
          maxLines: widget.maxLines,
        );
        textPainter.layout(maxWidth: constraints.maxWidth);
        
        _isTextOverflowing = textPainter.didExceedMaxLines;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.text,
              style: widget.style,
              textAlign: widget.textAlign,
              textDirection: widget.textDirection,
              overflow: widget.overflow,
              textScaleFactor: widget.textScaleFactor,
              maxLines: _isExpanded ? null : widget.maxLines,
            ),
            if (_isTextOverflowing)
              GestureDetector(
                onTap: () {
                  setState(() {
                    _isExpanded = !_isExpanded;
                  });
                  if (_isExpanded) {
                    widget.onExpanded?.call();
                  } else {
                    widget.onCollapsed?.call();
                  }
                },
                child: Padding(
                  padding: const EdgeInsets.only(top: 4.0),
                  child: Text(
                    _isExpanded ? widget.collapseText : widget.expandText,
                    style: widget.linkStyle ??
                        TextStyle(
                          color: widget.linkColor ?? Theme.of(context).primaryColor,
                          fontWeight: FontWeight.w500,
                        ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
