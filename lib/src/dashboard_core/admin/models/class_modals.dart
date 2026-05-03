class ClassModel {
  final String id;
  final String name;
  final String section;

  ClassModel({
    required this.id,
    required this.name,
    required this.section,
  });

  factory ClassModel.fromMap(Map<String, dynamic> map, String id) {
    return ClassModel(
      id: id,
      name: map['name'] ?? '',
      section: map['section'] ?? '',
    );
  }
}