import 'package:flutter/material.dart';
import '../Lists/all_lists.dart';
import '../models/course.dart';

class AddCourseScreen extends StatefulWidget {
  const AddCourseScreen({super.key});

  @override
  State<AddCourseScreen> createState() => _AddCourseScreenState();
}

class _AddCourseScreenState extends State<AddCourseScreen> {
  // Text fields se data lene ke liye controllers
  TextEditingController titleController = TextEditingController();
  TextEditingController codeController = TextEditingController();

  // Neeche message dikhane ke liye
  void showMessage(String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  // Save Course button dabane par ye chalega
  void saveCourse() {
    String title = titleController.text.trim();
    String code = codeController.text.trim();

    // 1. Khali fields check
    if (title.isEmpty || code.isEmpty) {
      showMessage('Please enter course title and course code');
      return;
    }

    // 2. Duplicate code check
    for (int i = 0; i < courseList.length; i++) {
      if (courseList[i].courseCode.toLowerCase() == code.toLowerCase()) {
        showMessage('This course code already exists');
        return;
      }
    }

    // 3. Course banao aur list mein daalo
    Course newCourse = Course(courseTitle: title, courseCode: code);
    courseList.add(newCourse);

    // 4. Fields saaf karo aur message dikhao
    titleController.clear();
    codeController.clear();
    showMessage('Course saved successfully');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEAF4FF),

      // Upar blue bar
      appBar: AppBar(
        backgroundColor: const Color(0xFF0B4DA2),
        foregroundColor: Colors.white,
        title: const Text(
          'Add Course',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        actions: const [
          Icon(Icons.school, color: Colors.white),
          SizedBox(width: 6),
          Center(
            child: Text(
              'Attendance\nManagement',
              style: TextStyle(color: Colors.white, fontSize: 10),
            ),
          ),
          SizedBox(width: 12),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Heading wala card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Add Course',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF0B2A6B),
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          'Create a new course (subject)\nto use in your classes.',
                          style: TextStyle(fontSize: 12, color: Colors.black54),
                        ),
                      ],
                    ),
                  ),
                  Icon(Icons.school, size: 60, color: Color(0xFF0B4DA2)),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Course Title
            const Text(
              'Course Title *',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                hintText: 'Enter course title',
                prefixIcon: Icon(Icons.menu_book_outlined),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),

            // Course Code
            const Text(
              'Course Code *',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            TextField(
              controller: codeController,
              decoration: const InputDecoration(
                hintText: 'Enter course code',
                prefixIcon: Icon(Icons.sell_outlined),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'e.g. CS101, MATH201, PF102',
              style: TextStyle(fontSize: 11, color: Colors.grey),
            ),
            const SizedBox(height: 20),

            // Save Course button
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: saveCourse,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1565D8),
                  foregroundColor: Colors.white,
                ),
                child: const Text(
                  'Save Course  →',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}