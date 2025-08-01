/// ============================[BASICALLY DEFINES PATHS TO IMAGE FOLDER]
enum ImagePath { usual, svg, icon }

/// ============================[IMAGE COOKER]
String image(String imageName, {ImagePath imagePath = ImagePath.usual}) {
  /// ============================[DETERMINES PATH TO IMAGE FOLDER]
  String folderName = switch (imagePath) {
    ImagePath.svg => "svg",
    ImagePath.icon => "icons",
    _ => "images",
  };
  return 'assets/$folderName/$imageName.${folderName.contains("svg") ? "svg" : "png"}';
}

/// ============================[CLASS OF ALL IMAGES]
class AppImage {
  /// =====================================[App Logo]========================
  /// =====================================[App Logo]========================
  /// =====================================[App Logo]========================
  static String logo = image("logo");
  static String logoRound = image("logo_round");

  /// =====================================[In-App Icons]========================
  /// =====================================[In-App Icons]========================
  /// =====================================[In-App Icons]========================
  static String checkedIcon = image("checked", imagePath: ImagePath.icon);
  static String homeIcon = image("home", imagePath: ImagePath.icon);
  static String scanIcon = image("scan", imagePath: ImagePath.icon);
  static String profileIcon = image("profile", imagePath: ImagePath.icon);
  static String challengeIcon = image("challenge", imagePath: ImagePath.icon);
  static String googleIcon = image("google", imagePath: ImagePath.icon);
  static String appleIcon = image("apple", imagePath: ImagePath.icon);
  static String notificationIcon = image(
    "notification",
    imagePath: ImagePath.icon,
  );
  static String sendIcon = image("send", imagePath: ImagePath.icon);
  static String foodIcon = image("food", imagePath: ImagePath.icon);
  static String moonIcon = image("moon", imagePath: ImagePath.icon);
  static String shoeIcon = image("shoe", imagePath: ImagePath.icon);
  static String proteinIcon = image("protein", imagePath: ImagePath.icon);
  static String calorieIcon = image("calorie", imagePath: ImagePath.icon);
  static String waterIcon = image("water", imagePath: ImagePath.icon);
  static String emptyIcon = image("empty", imagePath: ImagePath.icon);
  static String emailIcon = image("email", imagePath: ImagePath.icon);
  static String membersIcon = image("members", imagePath: ImagePath.icon);

  //static String proteinIcon = image("protein", imagePath: ImagePath.icon);
  //static String calorieIcon = image("calorie", imagePath: ImagePath.icon);

  /// =====================================[In-App Images]========================
  /// =====================================[In-App Images]========================
  /// =====================================[In-App Images]========================
  static String weeklyTipsIcon = image("weekly_tips");
  static String scanImage = image("scan_image");

  /// =====================================[In-App SVGs]========================
  /// =====================================[In-App SVGs]========================
  /// =====================================[In-App SVGs]========================
  static String welcomeBeutyimages = image("welcome_beuty_images");
  static String healthyJourney = image("healthy_journey");

  /// =====================================[Nav Icons]========================
  /// =====================================[Nav Icons]========================
  /// =====================================[Nav Icons]========================

  /// =====================================[Sample Foods] =======================
  /// =====================================[Sample Foods] =======================
  /// =====================================[Sample Foods] =======================
  static String food = image("food");
  static String food1 = image("food1");
  static String food2 = image("food2");
  static String food3 = image("food3");

  static String d1 = image("d1");
  static String d2 = image("d2");
  static String d3 = image("d3");
  static String d4 = image("d4");
  static String d5 = image("d5");
  static String d6 = image("d6");
}
