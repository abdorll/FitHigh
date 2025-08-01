import 'dart:io';

import 'package:fithigh/screens/scan_nav/preview_scanned_meal.dart';
import 'package:fithigh/theme/colors.dart';
import 'package:fithigh/utils/extensions.dart';
import 'package:fithigh/utils/images.dart';
import 'package:fithigh/widgets/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:line_icons/line_icons.dart';
import 'package:image_picker/image_picker.dart';
import 'package:barcode_scan2/barcode_scan2.dart';
import 'package:camera/camera.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../widgets/app_text.dart';
import '../../widgets/app_icon.dart';

class ScanOptionsPage extends StatefulWidget {
  static const routeName = '/scan-options';

  const ScanOptionsPage({super.key});

  @override
  State<ScanOptionsPage> createState() => _ScanOptionsPageState();
}

class _ScanOptionsPageState extends State<ScanOptionsPage> {
  List<CameraDescription>? cameras;
  final bool _isLoading = false;
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _initializeCameras();
  }

  Future<void> _initializeCameras() async {
    try {
      cameras = await availableCameras();
    } catch (e) {
      debugPrint('Error initializing cameras: $e');
    }
  }

  Future<bool> _requestCameraPermission() async {
    try {
      final status = await Permission.camera.request();
      return status.isGranted;
    } catch (e) {
      debugPrint('Error requesting camera permission: $e');
      return false;
    }
  }

  Future<void> _scanFood(BuildContext context) async {
    if (!await _requestCameraPermission()) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Camera permission denied')),
        );
      }
      return;
    }

    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.camera,
        preferredCameraDevice: CameraDevice.rear,
      );

      if (image != null && mounted) {
        // TODO: Process the captured image for food recognition
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Image captured: ${image.path}')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Failed to capture image: $e')));
      }
    }
  }

  Future<void> _scanBarcode(BuildContext context) async {
    if (!await _requestCameraPermission()) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Camera permission denied')),
        );
      }
      return;
    }

    try {
      var result = await BarcodeScanner.scan();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Barcode: ${result.rawContent}')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Barcode scan failed: $e')));
      }
    }
  }

  Future<void> _scanFoodLabel(BuildContext context) async {
    if (!await _requestCameraPermission()) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Camera permission denied')),
        );
      }
      return;
    }

    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.camera,
        preferredCameraDevice: CameraDevice.rear,
      );

      if (image != null && mounted) {
        // TODO: Process the captured image for label text recognition
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Label image captured: ${image.path}')),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Failed to capture image: $e')));
      }
    }
  }

  Future<void> _pickFromLibrary(BuildContext context) async {
    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
      if (image != null && context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Picked image: ${image.path}')));
        context.pushNamed(
          PreviewScannedMealScreen.routeName,
          arguments: File(image.path),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Failed to pick image: $e')));
      }
    }
  }

  Widget _buildOption({
    required BuildContext context,
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    bool selected = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 0),
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
        decoration: BoxDecoration(
          color: selected ? Colors.green.shade50 : Colors.grey.shade100,
          borderRadius: BorderRadius.circular(16),
          border: selected ? Border.all(color: Colors.green.shade200) : null,
          boxShadow: [
            if (!selected)
              BoxShadow(
                color: Colors.grey.withOpacity(0.08),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
          ],
        ),
        child: Row(
          children: [
            AppIcon(icon, size: 28, color: Colors.black87),
            const XMargin(18),
            Expanded(
              child: AppText(
                label,
                18,
                5,
                align: TextAlign.left,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                scanHeader(),
                YMargin(10.sp),
                Row(children: [AppText("Scan your meal calories", 17.sp, 6)]),
                YMargin(5.sp),
                Row(
                  children: [
                    Expanded(
                      child: AppText(
                        "Eat the right amount of calories needed by just scanning your meal",
                        13.sp,
                        4,
                        align: TextAlign.left,
                      ),
                    ),
                  ],
                ),
                YMargin(10.sp),
                _buildOption(
                  context: context,
                  icon: LineIcons.utensils,
                  label: 'Scan Food',
                  onTap: () => _scanFood(context),
                  selected: false,
                ),
                _buildOption(
                  context: context,
                  icon: LineIcons.barcode,
                  label: 'Scan Barcode',
                  onTap: () => _scanBarcode(context),
                  selected: false,
                ),
                _buildOption(
                  context: context,
                  icon: LineIcons.fileAlt,
                  label: 'Scan Food Label',
                  onTap: () => _scanFoodLabel(context),
                  selected: false,
                ),
                _buildOption(
                  context: context,
                  icon: LineIcons.image,
                  label: 'Pick from Library',
                  onTap: () => _pickFromLibrary(context),
                  selected: false,
                ),
              ],
            ),
          ),
          if (_isLoading)
            Container(
              color: Colors.black.withOpacity(0.5),
              child: const Center(child: CircularProgressIndicator()),
            ),
        ],
      ),
    );
  }

  Container scanHeader() {
    return Container(
      padding: EdgeInsets.all(10.sp),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade400),
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Row(
        children: [
          Image.asset(AppImage.scanImage, height: 50.sp),
          XMargin(10.sp),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText('Calories scanner', 13.sp, 6, color: AppColors.black),
                YMargin(3.sp),
                AppText(
                  'Scan your meals to know the amount of calories present',
                  12.sp,
                  4,
                  color: AppColors.black,
                  align: TextAlign.left,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
