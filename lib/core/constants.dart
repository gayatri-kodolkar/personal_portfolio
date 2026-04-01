/// ===============================
/// APP CONSTANTS (GLOBAL STRINGS)
/// ===============================

class AppStrings {
  // App
  static const String appName = "Portfolio";

  // Navigation Labels
  static const String navHome = "Home";
  static const String navSkills = "Skills";
  static const String navProjects = "Projects";
  static const String navContact = "Contact";

  // Buttons
  static const String viewProjects = "View Projects";
  static const String contactMe = "Contact Me";

  // Section Titles
  static const String skillsTitle = "My Skills";
  static const String projectsTitle = "My Projects";
  static const String contactTitle = "Contact Me";
}

/// ===============================
/// PERSONAL INFORMATION
/// ===============================

class AppData {
  static const String name = "Gayatri Kodolkar";
  static const String role = "Flutter Application Developer";

  static const String bio =
      "Aspiring Flutter developer with hands-on experience in cross-platform mobile development using Flutter, Dart, REST APIs, and Firebase. Passionate about building scalable and responsive applications.";
}

/// ===============================
/// CONTACT INFORMATION
/// ===============================

class ContactData {
  static const String email = "gayatrikodolkar@gmail.com";
  static const String phone = "9766345418";

  // ⚠️ Replace with your actual links
  static const String linkedin = "https://www.linkedin.com/in/gayatri-kodolkar/";
  static const String github = "https://github.com/gayatri-kodolkar";
}

/// ===============================
/// SKILLS DATA
/// ===============================

class SkillsData {
  static const List<Map<String, String>> skills = [
    {"name": "Flutter", "level": "Advanced"},
    {"name": "Dart", "level": "Advanced"},
    {"name": "Java", "level": "Intermediate"},
    {"name": "C++", "level": "Intermediate"},
    {"name": "React", "level": "Intermediate"},
    {"name": "Firebase", "level": "Advanced"},
    {"name": "REST APIs", "level": "Advanced"},
    {"name": "SQL", "level": "Intermediate"},
  ];
}

/// ===============================
/// PROJECTS DATA
/// ===============================

class ProjectsData {
  static const List<Map<String, dynamic>> projects = [
    {
      "name": "CivicEase",
      "description":
      "A Flutter app to report and track civic issues with real-time updates using Firebase and Google Maps.",
      "tech": ["Flutter", "Dart", "Firebase", "REST API"],
      "url": "https://github.com/gayatri-kodolkar/CivicEase"
    },
    {
      "name": "Child Vaccination System",
      "description":
      "This project is designed to manage and track child vaccination records. It helps parents and healthcare providers ensure that children receive vaccines on time.",
      "tech": ["Flutter", "REST API", "Firebase", "Firestore"],
      "url": "https://github.com/gayatri-kodolkar/child_vaccination.git"
    },
    {
      "name": "Amazon",
      "description":
      "E-commerce app with Firebase authentication, product listing, and cart management.",
      "tech": ["Flutter", "Firebase"],
      "url": "https://github.com/gayatri-kodolkar/Amazon_Clone"
    },
  ];
}