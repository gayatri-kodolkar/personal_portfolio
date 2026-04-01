import 'package:flutter/material.dart';

import '../core/constants.dart';
import '../widgets/custom_button.dart';
import 'projects_screen.dart';
import 'contact_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isSmallDevice = size.width < 360;

    return Scaffold(
      appBar: AppBar(
        title: Text(AppStrings.navHome),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: size.width * 0.06,
            vertical: 20,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              /// PROFILE AVATAR
              Container(
                width: isSmallDevice ? 100 : 120,
                height: isSmallDevice ? 100 : 135,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                ),
                alignment: Alignment.center,
                child: ClipOval(
          child: Image.asset('assets/profileimage.jpg',
            fit: BoxFit.cover,
            width: isSmallDevice ? 100 : 120,
            height: isSmallDevice ? 100 : 135,
          ),
        ),
              ),

              const SizedBox(height: 20),

              /// NAME
              Text(
                AppData.name,
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                  fontSize: isSmallDevice ? 22 : 26,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 8),

              /// ROLE
              Text(
                AppData.role,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: Theme.of(context).colorScheme.primary,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 16),

              /// BIO
              Text(
                AppData.bio,
                style: Theme.of(context).textTheme.bodyLarge,
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 30),

              /// BUTTONS
              Row(
                children: [
                  Expanded(
                    child: CustomButton(
                      text: AppStrings.viewProjects,
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const ProjectsScreen(),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: CustomButton(
                      text: AppStrings.contactMe,
                      isOutlined: true,
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const ContactScreen(),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}