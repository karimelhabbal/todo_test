import 'package:flutter/material.dart';

import '../../core/constant/app_color.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({super.key, required this.txt, required this.onPressed});

  final String txt;
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        minimumSize: Size(double.infinity, 55),
        backgroundColor: AppColor.main,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      child: Text(txt),
    );
  }
}
