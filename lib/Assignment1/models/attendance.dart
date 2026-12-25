class AttendanceStudent {
  String className; 
  String regNo;
  String name;
  String status; 

  AttendanceStudent({
    required this.className,
    required this.regNo,
    required this.name,
    this.status = 'P',
  });
}