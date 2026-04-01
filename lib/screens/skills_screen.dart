import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/constants.dart';
import '../providers/portfolio_provider.dart';
import '../widgets/skill_chip.dart';
import '../widgets/section_title.dart';

class SkillsScreen extends StatelessWidget {
  const SkillsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    /// Responsive grid columns
    final crossAxisCount = (size.width / 140).floor().clamp(2, 4);

    return Scaffold(
      appBar: AppBar(
        title: Text(AppStrings.navSkills),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: size.width * 0.05,
            vertical: 16,
          ),
          child: Consumer<PortfolioProvider>(
            builder: (context, provider, child) {
              final skills = provider.skills;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// TITLE
                  const SectionTitle(title: AppStrings.skillsTitle),

                  const SizedBox(height: 16),

                  /// GRID
                  Expanded(
                    child: GridView.builder(
                      itemCount: skills.length,
                      gridDelegate:
                      SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: crossAxisCount,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: 1,
                      ),
                      itemBuilder: (context, index) {
                        final skill = skills[index];

                        return SkillChip(skill: skill);
                      },
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}