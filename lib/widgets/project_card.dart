import 'package:flutter/material.dart';

import '../models/project_model.dart';
import '../services/url_launcher_service.dart';
import 'custom_button.dart';

class ProjectCard extends StatelessWidget {
  final ProjectModel project;

  const ProjectCard({
    super.key,
    required this.project,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// PROJECT NAME
            Text(
              project.name,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 8),

            /// DESCRIPTION
            Text(
              project.description,
              style: theme.textTheme.bodyMedium,
            ),

            const SizedBox(height: 12),

            /// TECH STACK
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: project.techStack.map((tech) {
                return Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color:
                    theme.colorScheme.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    tech,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.primary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 16),

            /// ACTION BUTTON
            CustomButton(
              text: "View Project",
              onPressed: () {
                UrlLauncherService.openUrl(project.url);
              },
            ),
          ],
        ),
      ),
    );
  }
}