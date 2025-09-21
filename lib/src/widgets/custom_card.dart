import 'package:flutter/material.dart';

/// A customizable card widget with various styling options.
class CustomCard extends StatelessWidget {
  /// The child widget to display inside the card.
  final Widget child;
  
  /// The background color of the card.
  final Color? backgroundColor;
  
  /// The border radius of the card.
  final double borderRadius;
  
  /// The elevation of the card.
  final double elevation;
  
  /// The padding inside the card.
  final EdgeInsets padding;
  
  /// The margin around the card.
  final EdgeInsets margin;
  
  /// The border of the card.
  final Border? border;
  
  /// The gradient background of the card.
  final Gradient? gradient;
  
  /// Whether the card should have a shadow.
  final bool hasShadow;
  
  /// The shadow color.
  final Color? shadowColor;
  
  /// The blur radius of the shadow.
  final double shadowBlurRadius;
  
  /// The offset of the shadow.
  final Offset shadowOffset;

  const CustomCard({
    super.key,
    required this.child,
    this.backgroundColor,
    this.borderRadius = 12.0,
    this.elevation = 2.0,
    this.padding = const EdgeInsets.all(16.0),
    this.margin = EdgeInsets.zero,
    this.border,
    this.gradient,
    this.hasShadow = true,
    this.shadowColor,
    this.shadowBlurRadius = 8.0,
    this.shadowOffset = const Offset(0, 2),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin,
      decoration: BoxDecoration(
        color: gradient == null ? (backgroundColor ?? Theme.of(context).cardColor) : null,
        gradient: gradient,
        borderRadius: BorderRadius.circular(borderRadius),
        border: border,
        boxShadow: hasShadow ? [
          BoxShadow(
            color: shadowColor ?? Colors.black.withOpacity(0.1),
            blurRadius: shadowBlurRadius,
            offset: shadowOffset,
          ),
        ] : null,
      ),
      child: Material(
        color: Colors.transparent,
        elevation: elevation,
        borderRadius: BorderRadius.circular(borderRadius),
        child: Padding(
          padding: padding,
          child: child,
        ),
      ),
    );
  }
}

/// A specialized card for displaying content with a header.
class CustomCardWithHeader extends StatelessWidget {
  /// The header widget.
  final Widget header;
  
  /// The content widget.
  final Widget content;
  
  /// The background color of the card.
  final Color? backgroundColor;
  
  /// The border radius of the card.
  final double borderRadius;
  
  /// The elevation of the card.
  final double elevation;
  
  /// The padding inside the card.
  final EdgeInsets padding;
  
  /// The margin around the card.
  final EdgeInsets margin;
  
  /// The border of the card.
  final Border? border;
  
  /// The gradient background of the card.
  final Gradient? gradient;
  
  /// Whether the card should have a shadow.
  final bool hasShadow;
  
  /// The shadow color.
  final Color? shadowColor;
  
  /// The blur radius of the shadow.
  final double shadowBlurRadius;
  
  /// The offset of the shadow.
  final Offset shadowOffset;

  const CustomCardWithHeader({
    super.key,
    required this.header,
    required this.content,
    this.backgroundColor,
    this.borderRadius = 12.0,
    this.elevation = 2.0,
    this.padding = const EdgeInsets.all(16.0),
    this.margin = EdgeInsets.zero,
    this.border,
    this.gradient,
    this.hasShadow = true,
    this.shadowColor,
    this.shadowBlurRadius = 8.0,
    this.shadowOffset = const Offset(0, 2),
  });

  @override
  Widget build(BuildContext context) {
    return CustomCard(
      backgroundColor: backgroundColor,
      borderRadius: borderRadius,
      elevation: elevation,
      padding: padding,
      margin: margin,
      border: border,
      gradient: gradient,
      hasShadow: hasShadow,
      shadowColor: shadowColor,
      shadowBlurRadius: shadowBlurRadius,
      shadowOffset: shadowOffset,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          header,
          const SizedBox(height: 12),
          content,
        ],
      ),
    );
  }
}
