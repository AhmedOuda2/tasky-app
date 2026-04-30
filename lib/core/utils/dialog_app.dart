import 'package:flutter/material.dart';
import 'package:tasky_app/core/utils/app_colors.dart';

void showLoadingUi({required BuildContext context}) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      backgroundColor: AppColors.secondaryColor,
      content: SizedBox(
        height: 40,
        width: 40,
        child: Center(
          child: Row(
            spacing: 30,
            mainAxisAlignment: .center,
            children: [
              CircularProgressIndicator(color: AppColors.primaryColor),
              Text(
                "Loading...",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: .w400,
                  color: AppColors.textColor,
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

void showErorrUi({required BuildContext context, required String error}) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      backgroundColor: AppColors.secondaryColor,
      title: Text(
        "Error",
        style: TextStyle(
          fontSize: 18,
          fontWeight: .w500,
          color: AppColors.textColor,
        ),
      ),
      content: Text(
        error,
        style: TextStyle(
          fontSize: 16,
          fontWeight: .w400,
          color: AppColors.textColor,
        ),
      ),
    ),
  );
}
