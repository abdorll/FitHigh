import 'package:fithigh/screens/auth_screens/signin_screen.dart';
import 'package:fithigh/utils/app_exception.dart';
import 'package:fithigh/utils/extensions.dart';
import 'package:fithigh/widgets/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:line_icons/line_icons.dart';
import 'package:open_mail_app/open_mail_app.dart';
import 'package:fithigh/widgets/app_text.dart';
import 'package:fithigh/widgets/app_icon.dart';

class CheckYourMailScreen extends StatelessWidget {
  static const String routeName = "/checkYourMailScreen";
  const CheckYourMailScreen({super.key});

  void _launchEmailApp(BuildContext context) async {
    var result = await OpenMailApp.openMailApp();

    if (!result.didOpen && !result.canOpen) {
      if (context.mounted) {
        context.showError(
          AppException(message: 'No mail apps installed'),
          context,
        );
      }
    } else if (!result.didOpen && result.canOpen) {
      if (context.mounted) {
        showDialog(
          context: context,
          builder: (_) {
            return MailAppPickerDialog(mailApps: result.options);
          },
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AppIcon(
              LineIcons.paperPlane,
              size: 80,
              color: Colors.blue,
            ), // Use appropriate color
            YMargin(30),
            AppText("Check your email", 24.sp, 8),
            YMargin(10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40.0),
              child: AppText(
                "To confirm your email address, tap the button in the email we sent to you.",
                16,
                5,
                align: TextAlign.center,
                color: Colors.grey,
              ),
            ),
            YMargin(30),
            ElevatedButton(
              onPressed: () {
                _launchEmailApp(context);
              },
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
                // Use appropriate primary color
                // primary: Colors.blue,
              ),
              child: AppText("OPcvsdvEN EMAIL APP", 18, 8, color: Colors.white),
            ),
            YMargin(80), // Adjust spacing
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AppText(
                  "Already have an account? ",
                  14.sp,
                  5,
                  color: Colors.grey,
                ),
                GestureDetector(
                  onTap: () {
                    context.pushNamedAndRemoveUntil(SigninScreen.routeName);
                  },
                  child: AppText(
                    "Login",
                    14.sp,
                    6,
                    color: Colors.blue,
                  ), // Use appropriate color
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
