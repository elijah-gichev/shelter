import 'package:flutter/material.dart';

void showSnackBar({
  required String title,
  required BuildContext context,
  required Color backgroundColor,
}) {
  final snackBar = SnackBar(
    elevation: 0,
    content: Text(
      title,
      maxLines: 2,
      style: const TextStyle(
        fontSize: 12,
        color: Colors.black,
      ),
    ),
    width: 500,
    backgroundColor: backgroundColor,
    behavior: SnackBarBehavior.floating,
    duration: const Duration(seconds: 3),
    padding: const EdgeInsets.all(16),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
  );

  ScaffoldMessenger.of(context)
    ..removeCurrentSnackBar()
    ..showSnackBar(snackBar);
}
