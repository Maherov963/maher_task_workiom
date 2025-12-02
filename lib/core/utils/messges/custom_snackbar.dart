import 'package:flutter/material.dart';

class CustomSnackBar {
  static void showSuccessSnackbar(
    BuildContext context,
    String text,
  ) {
    _showCustomSnackbar(
      context,
      title: 'تمت العملية بنجاح!',
      message: text,
      icon: Icons.done,
      color: Colors.green,
    );
  }

  static void showErrorSnackbar(
    BuildContext context,
    String text,
  ) {
    _showCustomSnackbar(
      context,
      title: 'خطأ!',
      message: text,
      icon: Icons.close,
      color: Colors.red,
    );
  }

  static void showWarningSnackbar(
    BuildContext context,
    String text,
  ) {
    _showCustomSnackbar(
      context,
      title: 'تحذير!',
      message: text,
      icon: Icons.warning,
      color: Colors.orange,
    );
  }

  static void showInfoSnackbar(
    BuildContext context,
    String text,
  ) {
    _showCustomSnackbar(
      context,
      title: 'ملاحظة!',
      message: text,
      icon: Icons.info,
      color: Colors.blue,
    );
  }

  static void _showCustomSnackbar(
    BuildContext context, {
    required String title,
    required String message,
    required IconData icon,
    required Color color,
  }) {
    final brightness = Theme.of(context).brightness;
    final isDark = brightness == Brightness.dark;
    ScaffoldMessenger.of(context).clearSnackBars();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Colors.transparent,
        elevation: 0,

        behavior: SnackBarBehavior.floating,
        padding: EdgeInsets.zero,
        duration: const Duration(seconds: 3), // Auto-dismiss after 3 seconds
        content: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: color.withValues(alpha: isDark ? 0.5 : 0.5),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              // Outline for icon container
              color: color.withValues(alpha: 0.6),
              width: 1,
            ),
          ),
          child: Row(
            children: [
              Icon(
                icon,
                color: color,
                size: 24,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: isDark ? Colors.white : Colors.black,
                      ),
                    ),
                    Text(
                      message,
                      style: TextStyle(
                        fontSize: 12,
                        color: isDark ? Colors.white70 : Colors.black87,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
