import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class UrlLauncherService {
  UrlLauncherService._(); // Private constructor

  /// ===============================
  /// OPEN GENERIC URL
  /// ===============================
  static Future<void> openUrl(String url) async {
    final Uri uri = Uri.parse(url);

    if (!await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    )) {
      debugPrint("Could not launch $url");
    }
  }

  /// ===============================
  /// OPEN EMAIL
  /// ===============================
  static Future<void> openEmail(String email) async {
    final Uri uri = Uri(
      scheme: 'mailto',
      path: email,
    );

    if (!await launchUrl(uri)) {
      debugPrint("Could not open email: $email");
    }
  }

  /// ===============================
  /// OPEN PHONE DIALER
  /// ===============================
  static Future<void> openPhone(String phone) async {
    final Uri uri = Uri(
      scheme: 'tel',
      path: phone,
    );

    if (!await launchUrl(uri)) {
      debugPrint("Could not dial: $phone");
    }
  }
}