import 'package:flutter/material.dart';

import '../core/constants.dart';
import '../models/project_model.dart';
import '../models/skill_model.dart';

class PortfolioProvider extends ChangeNotifier {
  /// ===============================
  /// PRIVATE STATE
  /// ===============================

  final List<ProjectModel> _projects = [];
  final List<SkillModel> _skills = [];

  bool _isInitialized = false;

  /// ===============================
  /// PUBLIC GETTERS
  /// ===============================

  List<ProjectModel> get projects => List.unmodifiable(_projects);
  List<SkillModel> get skills => List.unmodifiable(_skills);

  bool get isInitialized => _isInitialized;

  /// ===============================
  /// INITIALIZE DATA
  /// ===============================

  void initialize() {
    if (_isInitialized) return;

    _loadProjects();
    _loadSkills();

    _isInitialized = true;
    notifyListeners();
  }

  /// ===============================
  /// LOAD PROJECTS
  /// ===============================

  void _loadProjects() {
    _projects.clear();

    for (final item in ProjectsData.projects) {
      _projects.add(ProjectModel.fromMap(item));
    }
  }

  /// ===============================
  /// LOAD SKILLS
  /// ===============================

  void _loadSkills() {
    _skills.clear();

    for (final item in SkillsData.skills) {
      _skills.add(
        SkillModel.fromMap({
          ...item,
          "icon": _mapSkillToIcon(item['name']??''),
          "color": _mapSkillToColor(item['name']??''),
        }),
      );
    }
  }

  /// ===============================
  /// ICON MAPPING (UI LOGIC CENTRALIZED)
  /// ===============================

  IconData _mapSkillToIcon(String skillName) {
    switch (skillName.toLowerCase()) {
      case 'flutter':
        return Icons.flutter_dash;
      case 'dart':
        return Icons.code;
      case 'java':
        return Icons.coffee;
      case 'c++':
        return Icons.memory;
      case 'react':
        return Icons.web;
      case 'firebase':
        return Icons.local_fire_department;
      case 'rest apis':
        return Icons.api;
      case 'sql':
        return Icons.storage;
      default:
        return Icons.code;
    }
  }

  /// ===============================
  /// COLOR MAPPING
  /// ===============================

  Color _mapSkillToColor(String skillName) {
    switch (skillName.toLowerCase()) {
      case 'flutter':
        return Colors.blue;
      case 'dart':
        return Colors.cyan;
      case 'java':
        return Colors.orange;
      case 'c++':
        return Colors.indigo;
      case 'react':
        return Colors.lightBlue;
      case 'firebase':
        return Colors.amber;
      case 'rest apis':
        return Colors.green;
      case 'sql':
        return Colors.deepPurple;
      default:
        return Colors.grey;
    }
  }
}