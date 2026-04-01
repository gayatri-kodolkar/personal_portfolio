import 'package:flutter/material.dart';

import '../core/constants.dart';
import '../services/url_launcher_service.dart';
import '../widgets/contact_tile.dart';
import '../widgets/section_title.dart';
class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        title: Text(AppStrings.navContact),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: size.width * 0.05,
            vertical: 16,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// TITLE
              const SectionTitle(title: AppStrings.contactTitle),

              const SizedBox(height: 20),

              /// CONTACT LIST
              ContactTile(
                icon: Icons.email_outlined,
                title: ContactData.email,
                onTap: () {
                  UrlLauncherService.openEmail(ContactData.email);
                },
              ),

              const SizedBox(height: 12),

              ContactTile(
                icon: Icons.phone_outlined,
                title: ContactData.phone,
                onTap: () {
                  UrlLauncherService.openPhone(ContactData.phone);
                },
              ),

              const SizedBox(height: 12),

              ContactTile(
                icon: Icons.linked_camera_outlined,
                title: "LinkedIn",
                onTap: () {
                  UrlLauncherService.openUrl(ContactData.linkedin);
                },
              ),

              const SizedBox(height: 12),

              ContactTile(
                icon: Icons.code_outlined,
                title: "GitHub",
                onTap: () {
                  UrlLauncherService.openUrl(ContactData.github);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}