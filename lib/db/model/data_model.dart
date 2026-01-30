class StudentModel {
  int? id;
  final String name;
  final String age;

  StudentModel({required this.name, required this.age, this.id});

  static StudentModel fromMap(Map<String, Object?> map) {
    return StudentModel(
      id: map['id'] as int,
      name: map['name'] as String,
      age: map['age'] as String,
    );
  }
}
