import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/theme/app_colors.dart';

/// Kit "Slider": 10px rounded track, ringed handle and optional end labels.
/// A null [onChanged] shows the slider at [value] but keeps it fixed.
class AppSlider extends StatelessWidget {
  const AppSlider({
    required this.value,
    this.onChanged,
    this.startLabel,
    this.endLabel,
    this.startStyle,
    this.endStyle,
    this.semanticLabel,
    super.key,
  });

  /// 0 to 1.
  final double value;
  final ValueChanged<double>? onChanged;
  final String? startLabel;
  final String? endLabel;
  final TextStyle? startStyle;
  final TextStyle? endStyle;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final base = Theme.of(context).textTheme.bodyMedium!.copyWith(
      color: AppColors.neutral30,
      fontWeight: FontWeight.w600,
    );
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // The Slider insets its track by the handle radius; widen it so the
        // track reaches the edges like in the kit.
        LayoutBuilder(
          builder: (context, constraints) => SizedBox(
            height: 16,
            child: OverflowBox(
              maxWidth: constraints.maxWidth + 2 * _thumbRadius,
              child: SliderTheme(
                data: SliderThemeData(
                  trackHeight: 10,
                  activeTrackColor: AppColors.brand50,
                  inactiveTrackColor: AppColors.neutral10,
                  disabledActiveTrackColor: AppColors.brand50,
                  disabledInactiveTrackColor: AppColors.neutral10,
                  thumbShape: const RingSliderThumbShape(),
                  overlayShape: SliderComponentShape.noOverlay,
                  trackShape: const RoundedRectSliderTrackShape(),
                ),
                child: Slider(
                  value: value,
                  onChanged: onChanged,
                  semanticFormatterCallback: (v) => '${(v * 100).round()}%',
                  label: semanticLabel,
                ),
              ),
            ),
          ),
        ),
        if (startLabel != null || endLabel != null)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(startLabel ?? '', style: startStyle ?? base),
                Text(endLabel ?? '', style: endStyle ?? base),
              ],
            ),
          ),
      ],
    );
  }

  static const _thumbRadius = 8.0;
}

/// White 16px handle with a 3px brand ring and a soft shadow.
class RingSliderThumbShape extends SliderComponentShape {
  const RingSliderThumbShape();

  static const double _radius = 8;

  @override
  Size getPreferredSize(bool isEnabled, bool isDiscrete) =>
      const Size.fromRadius(_radius);

  @override
  void paint(
    PaintingContext context,
    Offset center, {
    required Animation<double> activationAnimation,
    required Animation<double> enableAnimation,
    required bool isDiscrete,
    required TextPainter labelPainter,
    required RenderBox parentBox,
    required SliderThemeData sliderTheme,
    required TextDirection textDirection,
    required double value,
    required double textScaleFactor,
    required Size sizeWithOverflow,
  }) {
    final canvas = context.canvas
      ..drawCircle(
        center.translate(0, 1),
        _radius,
        Paint()
          ..color = const Color(0x0D000000)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 1),
      )
      ..drawCircle(center, _radius, Paint()..color = AppColors.white);
    canvas.drawCircle(
      center,
      _radius - 1.5,
      Paint()
        ..color = AppColors.brand50
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3,
    );
  }
}
