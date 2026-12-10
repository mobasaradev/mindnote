import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/theme/app_colors.dart';
import 'package:mindnote/core/theme/app_spacing.dart';
import 'package:mindnote/core/widgets/app_field_frame.dart';

/// Labeled text field from the kit: label, leading icon, optional trailing
/// icon. Masked text uses the kit's smaller dot style.
class AppTextField extends StatefulWidget {
  const AppTextField({
    required this.label,
    required this.hint,
    this.leadingAsset,
    this.trailingAsset,
    this.obscureText = false,
    this.keyboardType,
    this.textInputAction,
    this.inputFormatters,
    this.onChanged,
    super.key,
  });

  final String label;
  final String hint;
  final String? leadingAsset;
  final String? trailingAsset;
  final bool obscureText;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final List<TextInputFormatter>? inputFormatters;
  final ValueChanged<String>? onChanged;

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final inputStyle = widget.obscureText
        // Masked dots are 11px in the kit (Body 2xs).
        ? textTheme.bodyLarge!.copyWith(fontSize: 11, height: 16 / 11)
        : textTheme.bodyLarge!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label,
          style: textTheme.labelLarge!.copyWith(fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: AppSpacing.s8),
        Focus(
          onFocusChange: (focused) => setState(() => _focused = focused),
          child: AppFieldFrame(
            focused: _focused,
            child: Row(
              children: [
                if (widget.leadingAsset != null) ...[
                  SvgPicture.asset(widget.leadingAsset!, width: 24, height: 24),
                  const SizedBox(width: AppSpacing.s8),
                ],
                Expanded(
                  child: TextField(
                    obscureText: widget.obscureText,
                    obscuringCharacter: '●',
                    keyboardType: widget.keyboardType,
                    textInputAction: widget.textInputAction,
                    inputFormatters: widget.inputFormatters,
                    onChanged: widget.onChanged,
                    style: inputStyle,
                    cursorColor: AppColors.brand50,
                    decoration: InputDecoration(
                      isCollapsed: true,
                      border: InputBorder.none,
                      hintText: widget.hint,
                      hintStyle: textTheme.bodyLarge!.copyWith(
                        color: AppColors.neutral30,
                      ),
                    ),
                  ),
                ),
                if (widget.trailingAsset != null) ...[
                  const SizedBox(width: AppSpacing.s12),
                  SvgPicture.asset(
                    widget.trailingAsset!,
                    width: 24,
                    height: 24,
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
