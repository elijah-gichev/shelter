import 'package:belgorod_shelter/src/core/constants/app_colors.dart';
import 'package:belgorod_shelter/src/core/generated/asset_gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AddressFormField extends StatelessWidget {
  const AddressFormField({
    required this.textController,
    required this.hintText,
    this.onSuffixTap,
    super.key,
  });

  final TextEditingController textController;

  final String hintText;

  final VoidCallback? onSuffixTap;

  Widget _buildSuffixIcon() {
    return Padding(
      padding: const EdgeInsets.only(right: 20),
      child: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: onSuffixTap,
        child: AppAssets.png.addressGeoIcon.image(
          width: 25,
          height: 25,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: textController,
      cursorErrorColor: AppColors.lightBlueColor,
      decoration: InputDecoration(
        contentPadding: const EdgeInsets.only(top: 19, bottom: 19, left: 16),
        filled: true,
        hintText: hintText,
        hintStyle: TextStyle(
          color: AppColors.inactiveColor,
          fontSize: 20.sp,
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
        suffixIcon: onSuffixTap != null ? _buildSuffixIcon() : null,
      ),
      style: TextStyle(
        color: AppColors.lightBlueColor,
        fontSize: 20.sp,
      ),
    );
  }
}
