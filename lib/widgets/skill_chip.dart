import 'package:flutter/material.dart';

import '../models/skill_model.dart';

class SkillChip extends StatelessWidget {
  final SkillModel skill;

  const SkillChip({
    super.key,
    required this.skill,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            /// ICON
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: skill.color.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                skill.icon,
                color: skill.color,
                size: 28,
              ),
            ),

            const SizedBox(height: 12),

            /// SKILL NAME
            Text(
              skill.name,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 6),

            /// LEVEL
            Text(
              skill.level,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.primary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}