import 'package:flutter/material.dart';
import '../Lists/all_lists.dart';
import 'add_course.dart';
import 'add_class.dart';
import 'add_schedule.dart';
import 'mark_attendance.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  // Aaj ki date likhna, jaise: Thu, 3 Oct 2026
  String getTodayDate() {
    List<String> days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    List<String> months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    DateTime now = DateTime.now();
    return '${days[now.weekday - 1]}, ${now.day} ${months[now.month - 1]} ${now.year}';
  }

  // Aaj ke din ka poora naam, jaise: Monday
  String getTodayDayName() {
    List<String> days = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ];
    return days[DateTime.now().weekday - 1];
  }

  // Schedule ke subject ki class ka naam dhoondna (jaise: CS-3A)
  // Agar class na mile to course code dikha do
  String findClassName(int index) {
    String code = scheduleList[index].course.courseCode;
    for (int i = 0; i < classList.length; i++) {
      if (classList[i].course.courseCode == code) {
        return classList[i].className;
      }
    }
    return code;
  }

  // Nayi screen kholna, wapas aane par dashboard refresh hoga
  Future<void> openScreen(Widget screen) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => screen),
    );
    setState(() {});
  }

  // Upar wale 3 quick cards ka design
  Widget quickCard(String title, String subtitle, IconData icon,
      Color bgColor, Color mainColor, Widget screen) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          openScreen(screen);
        },
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
          height: 190,
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 36, color: mainColor),
              const SizedBox(height: 6),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 10, color: Colors.black54),
              ),
              const SizedBox(height: 8),
              CircleAvatar(
                radius: 12,
                backgroundColor: mainColor,
                child: const Icon(
                  Icons.chevron_right,
                  size: 16,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Aaj ki class ka ek card
  Widget classCard(String className, String subjectName, String classTime) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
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
          // Class name
          Expanded(
            flex: 3,
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 16,
                  backgroundColor: Color(0xFFE8E4FA),
                  child: Icon(Icons.groups, size: 18, color: Colors.deepPurple),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        className,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                      const Text(
                        'Class',
                        style: TextStyle(fontSize: 10, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Subject name
          Expanded(
            flex: 4,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.menu_book, size: 14, color: Colors.green),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        subjectName,
                        style: const TextStyle(fontSize: 12),
                      ),
                    ),
                  ],
                ),
                const Text(
                  'Subject',
                  style: TextStyle(fontSize: 10, color: Colors.grey),
                ),
              ],
            ),
          ),

          // Time
          Expanded(
            flex: 4,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.access_time, size: 14, color: Colors.black54),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        classTime,
                        style: const TextStyle(fontSize: 12),
                      ),
                    ),
                  ],
                ),
                const Text(
                  'Time',
                  style: TextStyle(fontSize: 10, color: Colors.grey),
                ),
              ],
            ),
          ),

          // Mark Attendance button
          ElevatedButton(
            onPressed: () {
              openScreen(
                MarkAttendanceScreen(
                  className: className,
                  subjectName: subjectName,
                  classTime: classTime,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF1565D8),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
            ),
            child: const Text(
              'Mark\nAttendance',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 11),
            ),
          ),
        ],
      ),
    );
  }

  // scheduleList mein se sirf AAJ ke din ki classes ke cards banana
  List<Widget> buildClassCards() {
    List<Widget> cards = [];
    String today = getTodayDayName();

    for (int i = 0; i < scheduleList.length; i++) {
      if (scheduleList[i].day == today) {
        cards.add(
          classCard(
            findClassName(i),
            scheduleList[i].course.courseTitle,
            scheduleList[i].timeSlot,
          ),
        );
      }
    }
    return cards;
  }

  @override
  Widget build(BuildContext context) {
    // Aaj ki classes ke cards pehle hi bana lo
    List<Widget> todayCards = buildClassCards();

    return Scaffold(
      backgroundColor: const Color(0xFFEAF4FF),
      body: SafeArea(
        child: Column(
          children: [
            // ---------- Upar blue header ----------
            Container(
              color: const Color(0xFF0B4DA2),
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  const Icon(Icons.school, color: Colors.white, size: 40),
                  const SizedBox(width: 10),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Attendance\nManagement',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        Text(
                          'Track  •  Manage  •  Grow',
                          style: TextStyle(color: Colors.white70, fontSize: 10),
                        ),
                      ],
                    ),
                  ),
                  const CircleAvatar(
                    radius: 16,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.person, color: Color(0xFF0B4DA2)),
                  ),
                  const SizedBox(width: 8),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Umar Farooq',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                      Text(
                        'Teacher',
                        style: TextStyle(color: Colors.white70, fontSize: 10),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // ---------- Neeche scroll hone wala hissa ----------
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Welcome card
                    Container(
                      margin: const EdgeInsets.all(16),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: const Color(0xFFDCEBFA),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Welcome Back!',
                                  style: TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF0B2A6B),
                                  ),
                                ),
                                SizedBox(height: 6),
                                Text(
                                  'Manage your courses, classes\nand attendance efficiently.',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.black54,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Icon(
                            Icons.apartment,
                            size: 60,
                            color: Color(0xFF0B4DA2),
                          ),
                        ],
                      ),
                    ),

                    // 3 quick cards
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Row(
                        children: [
                          quickCard(
                            'Add Course',
                            'Create a new course\n(subject)',
                            Icons.menu_book,
                            const Color(0xFFDFF3E4),
                            Colors.green,
                            const AddCourseScreen(),
                          ),
                          quickCard(
                            'Add Class',
                            'Create a class for\na course',
                            Icons.groups,
                            const Color(0xFFE0EEFB),
                            Colors.blue,
                            const AddClassScreen(),
                          ),
                          quickCard(
                            'Add Schedule',
                            'Set class timing and\nassign subject',
                            Icons.event_note,
                            const Color(0xFFFDE5CF),
                            Colors.orange,
                            const AddScheduleScreen(),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Today's Classes heading + date
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "Today's Classes",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Row(
                            children: [
                              const Icon(
                                Icons.calendar_month,
                                size: 18,
                                color: Colors.blue,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                getTodayDate(),
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.blue,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),

                    // Class cards (ya khali message)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: todayCards.isEmpty
                          ? const Text('No classes scheduled for today.')
                          : Column(children: todayCards),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}