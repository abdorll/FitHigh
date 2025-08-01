import 'package:fithigh/theme/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class LoadingOverlay {
  static final LoadingOverlay _instance = LoadingOverlay._internal();

  factory LoadingOverlay() => _instance;

  LoadingOverlay._internal();

  static OverlayEntry? _overlayEntry;
  static bool _isShown = false;

  static bool get isActive => LoadingOverlay._isShown;

  static show(BuildContext context) {
    LoadingOverlay.hide();
    if (_isShown) return;
    _overlayEntry = OverlayEntry(
      builder:
          (_) => PopScope(
            canPop: false,
            child: Stack(
              children: [
                ModalBarrier(
                  dismissible: false,
                  color: Colors.black.withValues(alpha: 0.5),
                ),
                Center(
                  child: SpinKitFadingCircle(
                    size: 150.sp,
                    duration: const Duration(milliseconds: 1000),
                    color: AppColors.primaryColor,
                  ),
                ),
              ],
            ),
          ),
    );

    Overlay.of(context, rootOverlay: true).insert(_overlayEntry!);
    _isShown = true;
  }

  static hide() {
    if (!_isShown) return;

    _overlayEntry?.remove();
    _overlayEntry = null;
    _isShown = false;
  }
}
