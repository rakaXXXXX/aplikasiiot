import 'package:flutter/material.dart';

// Warna-warna yang digunakan
class AppColors {
  static const Color primaryBlue = Color(0xFF2E86C1);
  static const Color lightBlue = Color(0xFFB8D8F0);
  static const Color gradientStart = Color(0xFFE1F0FA);
  static const Color gradientEnd = Colors.white;
  static const Color darkText = Color(0xFF1E3C5C);
  
  // Warna untuk status box
  static const Color temperatureBlue = Color(0xFF5D9BEC);
  static const Color humidityBlue = Color(0xFF8AB9F1);
  static const Color comfortGreen = Color(0xFF81C784);
  
  // Warna untuk alert
  static const Color alertYellow = Color.fromARGB(255, 255, 237, 176);
  static const Color alertRed = Color(0xFFEF9A9A);
  static const Color alertOrangeIcon = Color(0xFFF57C00);
  static const Color alertDarkRed = Color(0xFFC62828);
  static const Color alertBlueText = Color(0xFF1976D2);
  static const Color alertDarkRedText = Color.fromARGB(255, 188, 39, 39);
  
  // Warna untuk button
  static const Color buttonGreen = Color(0xFF81C784);
  static const Color buttonRed = Color(0xFFE57373);
}

// Gradient latar belakang
class AppGradients {
  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [AppColors.gradientStart, AppColors.gradientEnd],
  );
}

// Ukuran dan spacing
class AppSizes {
  static const double headerIconSize = 28;
  static const double cardPadding = 20;
  static const double borderRadius = 25;
  static const double smallBorderRadius = 16;
  static const double defaultSpacing = 10;
  static const double largeSpacing = 20;
}

// Teks style
class AppTextStyles {
  static const TextStyle headerTitle = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: Colors.white,
  );
  
  static const TextStyle sectionTitle = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: AppColors.darkText,
  );
  
  static const TextStyle welcomeTitle = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w600,
    color: AppColors.darkText,
  );
  
  static const TextStyle welcomeSubtitle = TextStyle(
    fontSize: 14,
    color: Colors.blue,
  );
}