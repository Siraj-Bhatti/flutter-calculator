import 'package:flutter/material.dart';
import '../Lists/all_lists.dart';
import '../models/attendance.dart';

class MarkAttendanceScreen extends StatefulWidget {
  final String className;
  final String subjectName;
  final String classTime;

  const MarkAttendanceScreen({
    super.key,
    required this.className,
    required this.subjectName,
    this.classTime = '',
  });

  @override
  State<MarkAttendanceScreen> createState() => _MarkAttendanceScreenState();
}

class _MarkAttendanceScreenState extends State<MarkAttendanceScreen> {
  // Select ki hui date (shuru mein aaj ki)
  DateTime selectedDate = DateTime.now();

  // Add Student popup ke fields
  TextEditingController regController = TextEditingController();
  TextEditingController nameController = TextEditingController();

  // Neeche message dikhane ke liye
  void showMessage(String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  // Date ko likhna, jaise: Tue, 03 Oct 2026
  String formatDate(DateTime d) {
    List<String> days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    List<String> months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    String day = d.day.toString().padLeft(2, '0');
    return '${days[d.weekday - 1]}, $day ${months[d.month - 1]} ${d.year}';
  }

  // Din ka poora naam, jaise: Monday
  String getDayName(DateTime d) {
    List<String> days = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ];
    return days[d.weekday - 1];
  }

  // Date picker kholna
  Future<void> pickDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2035),
    );

    if (picked != null) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  // Global list mein se sirf is class ke students nikalna
  List<AttendanceStudent> getClassStudents() {
    List<AttendanceStudent> result = [];
    for (int i = 0; i < studentList.length; i++) {
      if (studentList[i].className == widget.className) {
        result.add(studentList[i]);
      }
    }
    return result;
  }

  // Present ya Absent kitne hain ginna
  int countStatus(String status) {
    int count = 0;
    List<AttendanceStudent> students = getClassStudents();
    for (int i = 0; i < students.length; i++) {
      if (students[i].status == status) {
        count++;
      }
    }
    return count;
  }

  // P dabane par A, A dabane par P
  void toggleStatus(AttendanceStudent student) {
    setState(() {
      if (student.status == 'P') {
        student.status = 'A';
      } else {
        student.status = 'P';
      }
    });
  }

  // Add Student popup band karna aur fields saaf karna
  void closePopup(BuildContext dialogContext) {
    regController.clear();
    nameController.clear();
    Navigator.pop(dialogContext);
  }

  // Add Student popup kholna
  void showAddStudentPopup() {
    regController.clear();
    nameController.clear();
    String errorText = '';

    showDialog(
      context: context,
      builder: (dialogContext) {
        // StatefulBuilder se popup ke andar error text badal sakta hai
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              backgroundColor: Colors.white,
              // Upar heading aur close (x) button
              title: Row(
                children: [
                  const CircleAvatar(
                    radius: 18,
                    backgroundColor: Color(0xFFDCEBFA),
                    child: Icon(Icons.person_add, size: 18, color: Color(0xFF1565D8)),
                  ),
                  const SizedBox(width: 10),
                  const Expanded(
                    child: Text('Add Student', style: TextStyle(fontSize: 18)),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () {
                      closePopup(dialogContext);
                    },
                  ),
                ],
              ),

              // Beech mein 2 fields
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Registration Number *',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 6),
                    TextField(
                      controller: regController,
                      decoration: const InputDecoration(
                        hintText: 'Enter registration number',
                        prefixIcon: Icon(Icons.badge_outlined),
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'e.g. 2024-CS-0001',
                      style: TextStyle(fontSize: 11, color: Colors.grey),
                    ),
                    const SizedBox(height: 14),
                    const Text(
                      'Student Name *',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 6),
                    TextField(
                      controller: nameController,
                      decoration: const InputDecoration(
                        hintText: 'Enter student name',
                        prefixIcon: Icon(Icons.person_outline),
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'e.g. Ali Raza',
                      style: TextStyle(fontSize: 11, color: Colors.grey),
                    ),

                    // Error message (agar ho)
                    if (errorText != '')
                      Padding(
                        padding: const EdgeInsets.only(top: 10),
                        child: Text(
                          errorText,
                          style: const TextStyle(color: Colors.red, fontSize: 12),
                        ),
                      ),
                  ],
                ),
              ),

              // Neeche Cancel aur Add Student buttons
              actions: [
                OutlinedButton(
                  onPressed: () {
                    closePopup(dialogContext);
                  },
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed: () {
                    String reg = regController.text.trim();
                    String name = nameController.text.trim();

                    // 1. Khali fields check
                    if (reg.isEmpty || name.isEmpty) {
                      setDialogState(() {
                        errorText = 'Please enter registration number and student name';
                      });
                      return;
                    }

                    // 2. Is class mein same registration number to nahi
                    List<AttendanceStudent> students = getClassStudents();
                    for (int i = 0; i < students.length; i++) {
                      if (students[i].regNo.toLowerCase() == reg.toLowerCase()) {
                        setDialogState(() {
                          errorText = 'This registration number already exists in this class';
                        });
                        return;
                      }
                    }

                    // 3. Student banao (status P) aur global list mein daalo
                    AttendanceStudent newStudent = AttendanceStudent(
                      className: widget.className,
                      regNo: reg,
                      name: name,
                    );
                    studentList.add(newStudent);

                    // 4. Popup band, fields saaf, list refresh
                    closePopup(dialogContext);
                    setState(() {});
                    showMessage('Student added successfully');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1565D8),
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Add Student'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  // Chhota gol dabba jisme Present / Absent ka number hota hai
  Widget counterBox(String text, Color color) {
    return Container(
      margin: const EdgeInsets.only(left: 6),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        text,
        style: const TextStyle(color: Colors.white, fontSize: 11),
      ),
    );
  }

  // Ek student ki row
  Widget studentRow(int index, AttendanceStudent student) {
    bool isPresent = student.status == 'P';

    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          // Number
          SizedBox(
            width: 28,
            child: Text('${index + 1}', style: const TextStyle(fontSize: 12)),
          ),
          // Registration number
          Expanded(
            flex: 3,
            child: Text(student.regNo, style: const TextStyle(fontSize: 12)),
          ),
          // Student name
          Expanded(
            flex: 3,
            child: Text(
              student.name,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            ),
          ),
          // Status dabba (P ya A)
          GestureDetector(
            onTap: () {
              toggleStatus(student);
            },
            child: Container(
              width: 34,
              height: 34,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: isPresent ? Colors.green : Colors.red,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                student.status,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    List<AttendanceStudent> students = getClassStudents();

    return Scaffold(
      backgroundColor: const Color(0xFFEAF4FF),

      // Upar blue bar
      appBar: AppBar(
        backgroundColor: const Color(0xFF0B4DA2),
        foregroundColor: Colors.white,
        title: const Text(
          'Mark Attendance',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),

      // Neeche right mein + button
      floatingActionButton: FloatingActionButton(
        onPressed: showAddStudentPopup,
        backgroundColor: const Color(0xFF1565D8),
        foregroundColor: Colors.white,
        child: const Icon(Icons.add),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // ---------- Subject aur class ka card ----------
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: [
                  const Icon(Icons.menu_book, size: 34, color: Color(0xFF1565D8)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.subjectName,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF0B2A6B),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          widget.className,
                          style: const TextStyle(fontSize: 12, color: Colors.black54),
                        ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        getDayName(selectedDate),
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                      ),
                      Text(
                        widget.classTime,
                        style: const TextStyle(fontSize: 11, color: Colors.black54),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // ---------- Date (dabane par date picker khulta hai) ----------
            GestureDetector(
              onTap: pickDate,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: const Color(0xFFD6E2F2)),
                ),
                child: Row(
                  children: [
                    const Text('Date', style: TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(width: 20),
                    const Icon(Icons.calendar_month, size: 18, color: Colors.blue),
                    const SizedBox(width: 6),
                    Expanded(child: Text(formatDate(selectedDate))),
                    const Icon(Icons.keyboard_arrow_down),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),

            // ---------- Students heading aur Present / Absent counters ----------
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Students (${students.length})',
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
                counterBox('Present: ${countStatus('P')}', Colors.green),
                counterBox('Absent: ${countStatus('A')}', Colors.red),
              ],
            ),
            const SizedBox(height: 10),

            // ---------- Table ki heading ----------
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              decoration: BoxDecoration(
                color: const Color(0xFFD6E8FB),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Row(
                children: [
                  SizedBox(
                    width: 28,
                    child: Text('#', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                  ),
                  Expanded(
                    flex: 3,
                    child: Text('Reg. No', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                  ),
                  Expanded(
                    flex: 3,
                    child: Text('Student Name', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                  ),
                  SizedBox(
                    width: 34,
                    child: Text('Status', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),

            // ---------- Students ki ListView (ya khali message) ----------
            Expanded(
              child: students.isEmpty
                  ? const Center(
                      child: Text(
                        'No students yet.\nPress + to add a student.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.black54),
                      ),
                    )
                  : ListView.builder(
                      // Neeche 80 ki jagah, taake + button last row na dhanke
                      padding: const EdgeInsets.only(bottom: 80),
                      itemCount: students.length,
                      itemBuilder: (context, index) {
                        return studentRow(index, students[index]);
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}