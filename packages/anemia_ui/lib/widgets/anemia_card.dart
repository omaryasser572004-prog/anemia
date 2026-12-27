part of '../anemia_ui.dart';

class AnemiaCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final VoidCallback? onTap;
  final Color? color;
  final Color? borderColor;
  final double borderRadius;
  final double elevation;

  const AnemiaCard({
    super.key,
    required this.child,
    this.padding,
    this.margin,
    this.onTap,
    this.color,
    this.borderColor,
    this.borderRadius = 16,
    this.elevation = 0,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final effectiveBg = color ?? colors.backgroundSurface;
    final effectiveBorder = borderColor ?? colors.borderDefault;
    final radius = BorderRadius.circular(borderRadius);

    Widget content = Container(
      padding: padding ?? const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: radius,
        border: Border.all(color: effectiveBorder, width: 1),
      ),
      child: child,
    );

    if (onTap != null) {
      content = InkWell(onTap: onTap, borderRadius: radius, child: content);
    }

    Widget current = Material(
      color: effectiveBg,
      borderRadius: radius,
      elevation: elevation,
      shadowColor: Colors.black.withValues(alpha: 0.04),
      child: content,
    );

    if (margin != null) {
      current = Padding(padding: margin!, child: current);
    }

    return current;
  }
}
