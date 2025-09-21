import 'package:flutter/material.dart';

/// A loading overlay widget that can be shown over any content.
class LoadingOverlay extends StatelessWidget {
  /// Whether the loading overlay is visible.
  final bool isLoading;
  
  /// The child widget to display behind the overlay.
  final Widget child;
  
  /// The loading indicator widget.
  final Widget? loadingIndicator;
  
  /// The background color of the overlay.
  final Color? backgroundColor;
  
  /// The opacity of the background overlay.
  final double opacity;
  
  /// The text to display below the loading indicator.
  final String? loadingText;
  
  /// The text style for the loading text.
  final TextStyle? loadingTextStyle;
  
  /// The color of the loading indicator.
  final Color? indicatorColor;
  
  /// The size of the loading indicator.
  final double indicatorSize;
  
  /// The stroke width of the loading indicator.
  final double strokeWidth;

  const LoadingOverlay({
    super.key,
    required this.isLoading,
    required this.child,
    this.loadingIndicator,
    this.backgroundColor,
    this.opacity = 0.7,
    this.loadingText,
    this.loadingTextStyle,
    this.indicatorColor,
    this.indicatorSize = 40.0,
    this.strokeWidth = 4.0,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        child,
        if (isLoading)
          Container(
            color: (backgroundColor ?? Colors.black).withOpacity(opacity),
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  loadingIndicator ??
                      SizedBox(
                        width: indicatorSize,
                        height: indicatorSize,
                        child: CircularProgressIndicator(
                          color: indicatorColor ?? Theme.of(context).primaryColor,
                          strokeWidth: strokeWidth,
                        ),
                      ),
                  if (loadingText != null) ...[
                    const SizedBox(height: 16),
                    Text(
                      loadingText!,
                      style: loadingTextStyle ??
                          Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: Colors.white,
                              ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ],
              ),
            ),
          ),
      ],
    );
  }
}

/// A specialized loading overlay for buttons.
class LoadingButton extends StatefulWidget {
  /// The text to display on the button.
  final String text;
  
  /// The callback function to execute when the button is pressed.
  final Future<void> Function()? onPressed;
  
  /// The background color of the button.
  final Color? backgroundColor;
  
  /// The text color of the button.
  final Color? textColor;
  
  /// The border radius of the button.
  final double borderRadius;
  
  /// The padding of the button.
  final EdgeInsets padding;
  
  /// Whether the button is enabled.
  final bool enabled;
  
  /// The loading text to display when the button is loading.
  final String? loadingText;
  
  /// The color of the loading indicator.
  final Color? loadingIndicatorColor;

  const LoadingButton({
    super.key,
    required this.text,
    this.onPressed,
    this.backgroundColor,
    this.textColor,
    this.borderRadius = 8.0,
    this.padding = const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
    this.enabled = true,
    this.loadingText,
    this.loadingIndicatorColor,
  });

  @override
  State<LoadingButton> createState() => _LoadingButtonState();
}

class _LoadingButtonState extends State<LoadingButton> {
  bool _isLoading = false;

  Future<void> _handlePress() async {
    if (widget.onPressed == null || _isLoading || !widget.enabled) return;

    setState(() {
      _isLoading = true;
    });

    try {
      await widget.onPressed!();
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: _isLoading || !widget.enabled ? null : _handlePress,
      style: ElevatedButton.styleFrom(
        backgroundColor: widget.backgroundColor ?? Theme.of(context).primaryColor,
        foregroundColor: widget.textColor ?? Colors.white,
        padding: widget.padding,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(widget.borderRadius),
        ),
      ),
      child: _isLoading
          ? Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(
                    color: widget.loadingIndicatorColor ?? widget.textColor ?? Colors.white,
                    strokeWidth: 2,
                  ),
                ),
                if (widget.loadingText != null) ...[
                  const SizedBox(width: 8),
                  Text(widget.loadingText!),
                ],
              ],
            )
          : Text(widget.text),
    );
  }
}
