import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class UiUtils {
  static void showSnackbar({
    required String title,
    required String message,
    bool isError = false,
  }) {
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.white.withValues(alpha: 0.9),
      colorText: isError ? Get.theme.colorScheme.error : Get.theme.primaryColor,
      barBlur: 20,
      isDismissible: true,
      margin: EdgeInsets.all(16.w),
      borderRadius: 16.r,
      icon: Padding(
        padding: EdgeInsets.symmetric(horizontal: 6.0.w),
        child: FaIcon(
          isError
              ? FontAwesomeIcons.circleExclamation
              : FontAwesomeIcons.circleCheck,
          color: isError ? Get.theme.colorScheme.error : Get.theme.primaryColor,
          size: 24.sp,
        ),
      ),
      boxShadows: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.05),
          blurRadius: 20.r,
          offset: Offset(0, 5.h),
        ),
      ],
    );
  }
}
