class ProjectModel {
  final String name;
  final String description;
  final List<String> techStack;
  final String url;

  const ProjectModel({
    required this.name,
    required this.description,
    required this.techStack,
    required this.url,
  });

  /// ===============================
  /// FROM MAP (for constants / API)
  /// ===============================
  factory ProjectModel.fromMap(Map<String, dynamic> map) {
    return ProjectModel(
      name: map['name'] ?? '',
      description: map['description'] ?? '',
      techStack: List<String>.from(map['tech'] ?? []),
      url: map['url'] ?? '',
    );
  }

  /// ===============================
  /// TO MAP (future use)
  /// ===============================
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'description': description,
      'tech': techStack,
      'url': url,
    };
  }

  /// ===============================
  /// COPY WITH (immutability support)
  /// ===============================
  ProjectModel copyWith({
    String? name,
    String? description,
    List<String>? techStack,
    String? url,
  }) {
    return ProjectModel(
      name: name ?? this.name,
      description: description ?? this.description,
      techStack: techStack ?? this.techStack,
      url: url ?? this.url,
    );
  }

  /// ===============================
  /// EQUALITY (important for state mgmt)
  /// ===============================
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is ProjectModel &&
        other.name == name &&
        other.description == description &&
        _listEquals(other.techStack, techStack) &&
        other.url == url;
  }

  @override
  int get hashCode {
    return name.hashCode ^
    description.hashCode ^
    techStack.hashCode ^
    url.hashCode;
  }

  /// ===============================
  /// HELPER: LIST COMPARISON
  /// ===============================
  static bool _listEquals(List<String> a, List<String> b) {
    if (a.length != b.length) return false;
    for (int i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }

  @override
  String toString() {
    return 'ProjectModel(name: $name, techStack: $techStack)';
  }
}