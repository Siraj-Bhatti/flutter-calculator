import 'package:flutter/material.dart';
import '../Lists/all_lists.dart';
import '../models/course.dart';
import '../models/class_model.dart';

class AddClassScreen extends StatefulWidget {
  const AddClassScreen({super.key});

  @override
  State<AddClassScreen> createState() => _AddClassScreenState();
}

class _AddClassScreenState extends State<AddClassScreen> {
  // Jo cheezain user select karega
  Course? selectedCourse;
  String selectedDiscipline = 'CS';
  int? selectedSemester;
  String? selectedSection;

  // Dropdowns ko khali karne ke liye controllers
  TextEditingController courseController = TextEditingController();
  TextEditingController semesterController = TextEditingController();
  TextEditingController sectionController = TextEditingController();

  // Dropdown ke options
  List<int> semesters = [1, 2, 3, 4, 5, 6, 7, 8];
  List<String> sections = ['A', 'B', 'C', 'D', 'E'];

  // Neeche message dikhane ke liye
  void showMessage(String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  // Save Class button dabane par ye chalega
  void saveClass() {
    // 1. Koi cheez select na ho to message
    if (selectedCourse == null ||
        selectedSemester == null ||
        selectedSection == null) {
      showMessage('Please select subject, semester and section');
      return;
    }

    // 2. Duplicate class check
    for (int i = 0; i < classList.length; i++) {
      if (classList[i].course.courseCode == selectedCourse!.courseCode &&
          classList[i].discipline == selectedDiscipline &&
          classList[i].semester == selectedSemester &&
          classList[i].section == selectedSection) {
        showMessage('This class already exists');
        return;
      }
    }

    // 3. Class banao aur list mein daalo
    ClassModel newClass = ClassModel(
      course: selectedCourse!,
      discipline: selectedDiscipline,
      semester: selectedSemester!,
      section: selectedSection!,
    );
    classList.add(newClass);

    // 4. Sab kuch reset karo
    courseController.clear();
    semesterController.clear();
    sectionController.clear();
    setState(() {
      selectedCourse = null;
      selectedDiscipline = 'CS';
      selectedSemester = null;
      selectedSection = null;
    });

    // 5. Confirmation message
    showMessage('Class saved successfully');
  }

  // Heading ka chhota text (jaise: Discipline *)
  Widget label(String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 16, bottom: 6),
      child: Text(text, style: const TextStyle(fontWeight: FontWeight.bold)),
    );
  }

  // Dropdown ka design (safed background aur gol kinare)
  InputDecorationTheme dropdownDesign() {
    return InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFD6E2F2)),
      ),
    );
  }

  // Discipline ka ek option (CS / AI / SE)
  Widget disciplineOption(String code, String fullName) {
    bool isSelected = selectedDiscipline == code;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedDiscipline = code;
          });
        },
        child: Container(
          margin: const EdgeInsets.only(right: 6),
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFFDCEBFA) : Colors.white,
            border: Border.all(
              color: isSelected ? const Color(0xFF1565D8) : Colors.grey,
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              Icon(
                isSelected
                    ? Icons.radio_button_checked
                    : Icons.radio_button_unchecked,
                size: 18,
                color: const Color(0xFF1565D8),
              ),
              const SizedBox(width: 4),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      code,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                    Text(
                      fullName,
                      style: const TextStyle(fontSize: 8, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Dropdown ki chaurai = screen ki chaurai minus side ki jagah
    double dropdownWidth = MediaQuery.of(context).size.width - 32;

    return Scaffold(
      backgroundColor: const Color(0xFFEAF4FF),

      // Upar blue bar
      appBar: AppBar(
        backgroundColor: const Color(0xFF0B4DA2),
        foregroundColor: Colors.white,
        title: const Text(
          'Add Class',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Heading wala card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Add Class',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0B2A6B),
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Create a new class and assign it to a\nsubject with class details.',
                    style: TextStyle(fontSize: 12, color: Colors.black54),
                  ),
                ],
              ),
            ),

            // ---------- Subject (Course) dropdown ----------
            label('Subject (Course) *'),
            DropdownMenu<Course>(
              controller: courseController,
              width: dropdownWidth,
              hintText: 'Select Subject',
              leadingIcon: const Icon(Icons.menu_book_outlined),
              menuHeight: 200,
              requestFocusOnTap: false,
              inputDecorationTheme: dropdownDesign(),
              dropdownMenuEntries: courseList.map((course) {
                return DropdownMenuEntry<Course>(
                  value: course,
                  label: '${course.courseTitle} (${course.courseCode})',
                );
              }).toList(),
              onSelected: (value) {
                selectedCourse = value;
              },
            ),

            // ---------- Discipline ----------
            label('Discipline *'),
            Row(
              children: [
                disciplineOption('CS', 'Computer Science'),
                disciplineOption('AI', 'Artificial Intelligence'),
                disciplineOption('SE', 'Software Engineering'),
              ],
            ),

            // ---------- Semester dropdown ----------
            label('Semester *'),
            DropdownMenu<int>(
              controller: semesterController,
              width: dropdownWidth,
              hintText: 'Select Semester (1 - 8)',
              leadingIcon: const Icon(Icons.school_outlined),
              menuHeight: 200,
              requestFocusOnTap: false,
              inputDecorationTheme: dropdownDesign(),
              dropdownMenuEntries: semesters.map((sem) {
                return DropdownMenuEntry<int>(
                  value: sem,
                  label: 'Semester $sem',
                );
              }).toList(),
              onSelected: (value) {
                selectedSemester = value;
              },
            ),

            // ---------- Section dropdown ----------
            label('Section *'),
            DropdownMenu<String>(
              controller: sectionController,
              width: dropdownWidth,
              hintText: 'Select Section (A - E)',
              leadingIcon: const Icon(Icons.groups_outlined),
              menuHeight: 200,
              requestFocusOnTap: false,
              inputDecorationTheme: dropdownDesign(),
              dropdownMenuEntries: sections.map((sec) {
                return DropdownMenuEntry<String>(
                  value: sec,
                  label: 'Section $sec',
                );
              }).toList(),
              onSelected: (value) {
                selectedSection = value;
              },
            ),
            const SizedBox(height: 24),

            // ---------- Save Class button ----------
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: saveClass,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1565D8),
                  foregroundColor: Colors.white,
                ),
                child: const Text(
                  'Save Class  →',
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