import 'package:flutter/material.dart';

// ═══════════════════════════════════════════════════════════════
// PrimaryButton
// Solid background — no gradient
// Low elevation — subtle shadow only
// Loading: auto (async) or manual (isLoading param)
// ═══════════════════════════════════════════════════════════════

class PrimaryButton extends StatefulWidget {
  final String label;
  final Future<void> Function()? onPressed;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final bool disabled;

  /// null    = black (default primary)
  /// red     = Colors.red (accent CTA)
  /// custom  = any color
  final Color? backgroundColor;
  final Color? foregroundColor;

  final double? width;
  final double height;
  final double borderRadius;
  final TextStyle? textStyle;
  final double iconGap;

  /// External loading control — wins over internal async state
  final bool? isLoading;

  const PrimaryButton({
    super.key,
    required this.label,
    this.onPressed,
    this.prefixIcon,
    this.suffixIcon,
    this.disabled = false,
    this.backgroundColor,
    this.foregroundColor,
    this.width,
    this.height = 52,
    this.borderRadius = 8,
    this.textStyle,
    this.iconGap = 8,
    this.isLoading,
  });

  /// Accent variant — red background
  const PrimaryButton.accent({
    super.key,
    required this.label,
    this.onPressed,
    this.prefixIcon,
    this.suffixIcon,
    this.disabled = false,
    this.width,
    this.height = 52,
    this.borderRadius = 8,
    this.textStyle,
    this.iconGap = 8,
    this.isLoading,
  }) : backgroundColor = Colors.black,
       foregroundColor = Colors.white;

  @override
  State<PrimaryButton> createState() => _PrimaryButtonState();
}

class _PrimaryButtonState extends State<PrimaryButton>
    with SingleTickerProviderStateMixin {
  bool _internalLoading = false;

  bool get _isLoading => widget.isLoading ?? _internalLoading;

  late final AnimationController _scaleCtrl;

  @override
  void initState() {
    super.initState();
    _scaleCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
      lowerBound: 0.97,
      upperBound: 1.0,
      value: 1.0,
    );
  }

  @override
  void dispose() {
    _scaleCtrl.dispose();
    super.dispose();
  }

  bool get _isInteractive =>
      !widget.disabled && !_isLoading && widget.onPressed != null;

  Future<void> _handleTap() async {
    if (!_isInteractive) return;
    await _scaleCtrl.reverse();
    if (widget.isLoading == null) {
      setState(() => _internalLoading = true);
    }
    try {
      await widget.onPressed!();
    } finally {
      if (mounted) {
        if (widget.isLoading == null) {
          setState(() => _internalLoading = false);
        }
        _scaleCtrl.forward();
      }
    }
  }

  void _onTapDown(TapDownDetails _) {
    if (_isInteractive) _scaleCtrl.reverse();
  }

  void _onTapCancel() {
    if (_isInteractive) _scaleCtrl.forward();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final bg = widget.backgroundColor;
    final fg = widget.foregroundColor;

    return AnimatedBuilder(
      animation: _scaleCtrl,
      builder: (_, child) =>
          Transform.scale(scale: _scaleCtrl.value, child: child),
      child: Opacity(
        opacity: widget.disabled ? 0.4 : 1.0,
        child: GestureDetector(
          onTap: _handleTap,
          onTapDown: _onTapDown,
          onTapCancel: _onTapCancel,
          child: SizedBox(
            width: widget.width ?? double.infinity,
            height: widget.height,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: bg,
                borderRadius: BorderRadius.circular(widget.borderRadius),
                border: Border.all(
                  color: Colors.black
                )
                // subtle shadow only — no elevation drama
                // boxShadow: widget.disabled
                //     ? null
                //     : [
                //         BoxShadow(
                //           color: bg ?? Colors.black.withOpacity(0.18),
                //           blurRadius: 8,
                //           offset: const Offset(0, 2),
                //         ),
                //       ],
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: _isLoading
                    ? Center(
                        child: SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.5,
                            color: fg,
                          ),
                        ),
                      )
                    : Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          if (widget.prefixIcon != null) ...[
                            IconTheme(
                              data: IconThemeData(color: fg, size: 20),
                              child: widget.prefixIcon!,
                            ),
                            SizedBox(width: widget.iconGap),
                          ],
                          Flexible(
                            child: Text(
                              widget.label,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.center,
                              // style: (widget.textStyle ??
                              //     Typography.button())
                              //     .copyWith(color: fg),
                            ),
                          ),
                          if (widget.suffixIcon != null) ...[
                            SizedBox(width: widget.iconGap),
                            IconTheme(
                              data: IconThemeData(color: fg, size: 20),
                              child: widget.suffixIcon!,
                            ),
                          ],
                        ],
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
