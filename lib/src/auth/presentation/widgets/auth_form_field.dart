import 'package:belgorod_shelter/src/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AuthFormField extends StatelessWidget {
  const AuthFormField({
    required this.textController,
    required this.hintText,
    required this.inputFormatters,
    required this.onReset,
    required this.hasSuffixIcon,
    this.errorText,
    this.keyboardType,
    super.key,
  });

  final TextEditingController textController;

  final String hintText;

  final String? errorText;

  final List<TextInputFormatter> inputFormatters;

  final bool hasSuffixIcon;

  final VoidCallback onReset;

  final TextInputType? keyboardType;

  Widget _buildSuffixIcon() {
    return Padding(
      padding: const EdgeInsets.only(right: 20),
      child: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: onReset,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: AppColors.lightBlueColor,
          ),
          padding: const EdgeInsets.all(5),
          child: const Icon(
            Icons.close,
            color: AppColors.whiteColor,
            size: 15,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      //onChanged: onChangedPhoneOrEmail,
      // enabled: !loginState.isProcessing,
      keyboardType: keyboardType,
      controller: textController,
      cursorErrorColor: AppColors.lightBlueColor,

      decoration: InputDecoration(
        filled: true,
        hintText: hintText,
        errorText: errorText,
        hintStyle: TextStyle(
          color: AppColors.inactiveColor,
          letterSpacing: 1,
          fontSize: 30.sp,
        ),
        fillColor: AppColors.greyColor,
        focusedBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.transparent),
          borderRadius: BorderRadius.all(Radius.circular(10)),
        ),
        enabledBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.transparent),
          borderRadius: BorderRadius.all(Radius.circular(10)),
        ),
        border: const UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.transparent),
          borderRadius: BorderRadius.all(Radius.circular(10)),
        ),
        suffixIcon: hasSuffixIcon ? _buildSuffixIcon() : null,
        suffixIconConstraints: const BoxConstraints(maxWidth: 45, maxHeight: 25),
      ),
      style: TextStyle(
        color: AppColors.lightBlueColor,
        fontSize: 30.sp,
      ),
      inputFormatters: inputFormatters,
    );
  }
}
