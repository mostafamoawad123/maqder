import 'package:material_ui/material_ui.dart';

import '../core/theme.dart';
import 'app_icon.dart';

/// A text field in the app's style: white, rounded, with a leading icon.
class AppTextField extends StatelessWidget {
  const AppTextField({
    super.key,
    required this.controller,
    required this.hint,
    required this.icon,
    this.obscure = false,
    this.keyboardType,
    this.textInputAction,
    this.onSubmitted,
  });

  final TextEditingController controller;
  final String hint;
  final AppIconName icon;
  final bool obscure;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onSubmitted;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: <Widget>[
        Container(
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.fieldBorder),
            boxShadow: const <BoxShadow>[
              BoxShadow(
                color: Color(0x0F1F3C7A),
                blurRadius: 10,
                offset: Offset(0, 4),
              ),
            ],
          ),
          padding: const EdgeInsets.only(right: 46, left: 16),
          child: TextField(
            controller: controller,
            obscureText: obscure,
            keyboardType: keyboardType,
            textInputAction: textInputAction,
            onSubmitted: onSubmitted,
            textAlign: TextAlign.right,
            cursorColor: AppColors.purpleLight,
            style: cairo(size: 15, weight: FontWeight.w700),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: cairo(
                size: 15,
                weight: FontWeight.w800,
                color: AppColors.ink,
              ),
              border: InputBorder.none,
              isDense: true,
              contentPadding: const EdgeInsets.symmetric(vertical: 15),
            ),
          ),
        ),
        Positioned(
          right: 14,
          top: 0,
          bottom: 0,
          child: Center(
            child: AppIcon(icon, height: 18, color: AppColors.fieldIcon),
          ),
        ),
      ],
    );
  }
}
