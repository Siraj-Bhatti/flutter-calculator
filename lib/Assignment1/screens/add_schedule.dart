import 'package:flutter/material.dart';
import '../Lists/all_lists.dart';
import '../models/course.dart';
import '../models/schedule.dart';

class AddScheduleScreen extends StatefulWidget {
  const AddScheduleScreen({super.key});

  @override
  State<AddScheduleScreen> createState() => _AddScheduleScreenState();
}

class _AddScheduleScreenState extends State<AddScheduleScreen> {
  // Jo cheezain user select karega
  Course? selectedCourse;
  String? selectedDay;
  String? selectedSlot;

  // -1 matlab nayi entry add ho rahi hai
  // Agar edit kar rahe hon to us item ka number yahan aata hai
  int editIndex = -1;

  // Dropdowns ko khali karne ke liye controllers
  TextEditingController courseController = TextEditingController();
  TextEditingController dayController = TextEditingController();
  TextEditingController slotController = TextEditingController();

  // Din ki list
  List<String> days = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ];

  // 1 ghante ke slots (01:30 PM se 02:00 PM tak break hai)
  List<String> timeSlots = [
    '08:30 AM – 09:30 AM',
    '09:30 AM – 10:30 AM',
    '10:30 AM – 11:30 AM',
    '11:30 AM – 12:30 PM',
    '12:30 PM – 01:30 PM',
    '02:00 PM – 03:00 PM',
    '03:00 PM – 04:00 PM',
    '04:00 PM – 05:00 PM',
  ];

  // Neeche message dikhane ke liye
  void showMessage(String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  // Form saaf karna (Clear button)
  void clearForm() {
    courseController.clear();
    dayController.clear();
    slotController.clear();
    setState(() {
      selectedCourse = null;
      selectedDay = null;
      selectedSlot = null;
      editIndex = -1;
    });
  }

  // Add to List button (ya edit ke waqt Update button)
  void addToList() {
    // 1. Koi cheez select na ho to message
    if (selectedCourse == null ||
        selectedDay == null ||
        selectedSlot == null) {
      showMessage('Please select subject, day and time slot');
      return;
    }

    // 2. Same din aur same time par pehle se class to nahi
    for (int i = 0; i < scheduleList.length; i++) {
      // Edit karte waqt apne aap se compare na karo
      if (i == editIndex) {
        continue;
      }
      if (scheduleList[i].day == selectedDay &&
          scheduleList[i].timeSlot == selectedSlot) {
        showMessage('This time slot is already taken on $selectedDay');
        return;
      }
    }

    // 3. Nayi entry add karo ya purani update karo
    Schedule newSchedule = Schedule(
      course: selectedCourse!,
      day: selectedDay!,
      timeSlot: selectedSlot!,
    );

    if (editIndex == -1) {
      scheduleList.add(newSchedule);
      showMessage('Added to list');
    } else {
      scheduleList[editIndex] = newSchedule;
      showMessage('Schedule updated');
    }

    // 4. Form saaf karo
    clearForm();
  }

  // Edit icon dabane par item ki values upar form mein aa jati hain
  void editItem(int index) {
    Schedule item = scheduleList[index];

    courseController.text =
        '${item.course.courseTitle} (${item.course.courseCode})';
    dayController.text = item.day;
    slotController.text = item.timeSlot;

    setState(() {
      selectedCourse = item.course;
      selectedDay = item.day;
      selectedSlot = item.timeSlot;
      editIndex = index;
    });
  }

  // Delete icon dabane par item list se hat jata hai
  void deleteItem(int index) {
    setState(() {
      scheduleList.removeAt(index);
    });

    // Agar edit chal raha tha to form bhi saaf kar do
    if (editIndex != -1) {
      clearForm();
    }
    showMessage('Schedule deleted');
  }

  // Save Schedule button
  void saveSchedule() {
    if (scheduleList.isEmpty) {
      showMessage('Please add at least one schedule to the list');
      return;
    }
    showMessage('Schedule saved successfully');
    Navigator.pop(context);
  }

  // Heading ka chhota text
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

  // List ka ek card (Subject, Day, Time, Edit, Delete)
  Widget scheduleCard(int index) {
    Schedule item = scheduleList[index];

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 4),
        ],
      ),
      child: Row(
        children: [
          // Chhota gol icon
          const CircleAvatar(
            radius: 18,
            backgroundColor: Color(0xFFDCEBFA),
            child: Icon(Icons.menu_book, size: 18, color: Color(0xFF1565D8)),
          ),
          const SizedBox(width: 10),

          // Subject ka naam aur code
          Expanded(
            flex: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.course.courseTitle,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
                Text(
                  item.course.courseCode,
                  style: const TextStyle(fontSize: 11, color: Colors.grey),
                ),
              ],
            ),
          ),

          // Din aur time
          Expanded(
            flex: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.calendar_month, size: 14, color: Colors.blue),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(item.day, style: const TextStyle(fontSize: 11)),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.access_time, size: 14, color: Colors.blue),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        item.timeSlot,
                        style: const TextStyle(fontSize: 11),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Edit icon
          GestureDetector(
            onTap: () {
              editItem(index);
            },
            child: const Padding(
              padding: EdgeInsets.all(6),
              child: Icon(Icons.edit, size: 20, color: Colors.blue),
            ),
          ),

          // Delete icon
          GestureDetector(
            onTap: () {
              deleteItem(index);
            },
            child: const Padding(
              padding: EdgeInsets.all(6),
              child: Icon(Icons.delete, size: 20, color: Colors.red),
            ),
          ),
        ],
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
          'Add Class Schedule',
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
              child: const Row(
                children: [
                  Icon(Icons.event_note, size: 36, color: Color(0xFF1565D8)),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Add Class Schedule',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF0B2A6B),
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Select your subject, day and time to\ncreate a class schedule.',
                          style: TextStyle(fontSize: 12, color: Colors.black54),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // ---------- Subject dropdown ----------
            label('Subject *'),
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

            // ---------- Day dropdown ----------
            label('Day *'),
            DropdownMenu<String>(
              controller: dayController,
              width: dropdownWidth,
              hintText: 'Select Day',
              leadingIcon: const Icon(Icons.calendar_month_outlined),
              menuHeight: 200,
              requestFocusOnTap: false,
              inputDecorationTheme: dropdownDesign(),
              dropdownMenuEntries: days.map((d) {
                return DropdownMenuEntry<String>(value: d, label: d);
              }).toList(),
              onSelected: (value) {
                selectedDay = value;
              },
            ),

            // ---------- Time Slot dropdown ----------
            label('Time Slot *'),
            DropdownMenu<String>(
              controller: slotController,
              width: dropdownWidth,
              hintText: 'Select Time Slot',
              leadingIcon: const Icon(Icons.access_time),
              menuHeight: 200,
              requestFocusOnTap: false,
              inputDecorationTheme: dropdownDesign(),
              dropdownMenuEntries: timeSlots.map((slot) {
                return DropdownMenuEntry<String>(value: slot, label: slot);
              }).toList(),
              onSelected: (value) {
                selectedSlot = value;
              },
            ),
            const SizedBox(height: 20),

            // ---------- Clear aur Add to List buttons ----------
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 46,
                    child: OutlinedButton.icon(
                      onPressed: clearForm,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Clear'),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: SizedBox(
                    height: 46,
                    child: ElevatedButton.icon(
                      onPressed: addToList,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1565D8),
                        foregroundColor: Colors.white,
                      ),
                      icon: Icon(editIndex == -1 ? Icons.add : Icons.check),
                      label: Text(editIndex == -1 ? 'Add to List' : 'Update'),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // ---------- Scheduled Classes heading aur Total ----------
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Scheduled Classes',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFFD6E8FB),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'Total: ${scheduleList.length}',
                    style: const TextStyle(fontSize: 12),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),

            // ---------- ListView (ya khali message) ----------
            scheduleList.isEmpty
                ? const Text('No schedules added yet.')
                : ListView.builder(
                    // Ye 2 lines ListView ko page ke andar chalne deti hain
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: scheduleList.length,
                    itemBuilder: (context, index) {
                      return scheduleCard(index);
                    },
                  ),
            const SizedBox(height: 16),

            // ---------- Save Schedule button ----------
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: saveSchedule,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1565D8),
                  foregroundColor: Colors.white,
                ),
                icon: const Icon(Icons.save),
                label: const Text(
                  'Save Schedule',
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