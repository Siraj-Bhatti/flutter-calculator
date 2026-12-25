import 'course.dart';

class ClassModel {
  Course course;
  String discipline;
  int semester;
  String section;

  ClassModel({
    required this.course,
    required this.discipline,
    required this.semester,
    required this.section,
  });

  // Class ka naam khud ban jayega, jaise: CS-3A
  String get className => '$discipline-$semester$section';
}