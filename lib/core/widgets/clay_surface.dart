import 'package:material_ui/material_ui.dart';

import '../constants/app_colors.dart';

class ClaySurface extends StatelessWidget {
  const ClaySurface({
    required this.child,
    this.color = AppColors.surface,
    this.padding,
    this.margin,
    this.radius = 28,
    super.key,
  });

  final Widget child;
  final Color color;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin,
      padding: padding,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color.lerp(color, Colors.white, .45)!, color],
        ),
        border: Border.all(
          color: Colors.white.withValues(alpha: .9),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: Color.lerp(
              color,
              AppColors.text,
              .12,
            )!.withValues(alpha: .42),
            blurRadius: 22,
            offset: const Offset(0, 9),
          ),
          BoxShadow(
            color: Colors.white.withValues(alpha: .8),
            blurRadius: 8,
            offset: const Offset(-4, -4),
          ),
        ],
      ),
      child: child,
    );
  }
}

class ClayPressable extends StatefulWidget {
  const ClayPressable({
    required this.onPressed,
    required this.child,
    this.color = AppColors.surface,
    this.padding,
    this.radius = 28,
    super.key,
  });

  final VoidCallback? onPressed;
  final Widget child;
  final Color color;
  final EdgeInsetsGeometry? padding;
  final double radius;

  @override
  State<ClayPressable> createState() => _ClayPressableState();
}

class _ClayPressableState extends State<ClayPressable> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: widget.onPressed == null
          ? null
          : (_) => setState(() => _pressed = true),
      onTapUp: widget.onPressed == null
          ? null
          : (_) => setState(() => _pressed = false),
      onTapCancel: widget.onPressed == null
          ? null
          : () => setState(() => _pressed = false),
      onTap: widget.onPressed,
      child: AnimatedScale(
        scale: _pressed ? .965 : 1,
        duration: const Duration(milliseconds: 150),
        curve: Curves.easeOutBack,
        child: ClaySurface(
          color: widget.color,
          padding: widget.padding,
          radius: widget.radius,
          child: widget.child,
        ),
      ),
    );
  }
}
