class Student {
  const Student({
    required this.name,
    required this.studentId,
    required this.program,
    required this.semester,
    required this.email,
    required this.phone,
    required this.campus,
    required this.advisor,
    required this.gpa,
    required this.creditsCompleted,
    required this.attendance,
  });

  final String name;
  final String studentId;
  final String program;
  final String semester;
  final String email;
  final String phone;
  final String campus;
  final String advisor;
  final double gpa;
  final int creditsCompleted;
  final int attendance;
}

class ClassSession {
  const ClassSession({
    required this.day,
    required this.subject,
    required this.code,
    required this.time,
    required this.room,
    required this.instructor,
  });

  final String day;
  final String subject;
  final String code;
  final String time;
  final String room;
  final String instructor;
}

class SubjectResult {
  const SubjectResult({
    required this.code,
    required this.name,
    required this.semester,
    required this.marks,
    required this.creditHours,
  });

  final String code;
  final String name;
  final String semester;
  final int marks;
  final int creditHours;

  bool get passed => marks >= 50;

  String get grade {
    if (marks >= 85) return 'A';
    if (marks >= 75) return 'B';
    if (marks >= 65) return 'C';
    if (marks >= 50) return 'D';
    return 'F';
  }
}

class AttendanceRecord {
  const AttendanceRecord({
    required this.subject,
    required this.code,
    required this.present,
    required this.total,
  });

  final String subject;
  final String code;
  final int present;
  final int total;

  int get percent => total == 0 ? 0 : ((present / total) * 100).round();
}

class AssignmentItem {
  const AssignmentItem({
    required this.title,
    required this.subject,
    required this.dueLabel,
    required this.status,
    required this.detail,
  });

  final String title;
  final String subject;
  final String dueLabel;
  final String status;
  final String detail;
}

class NoticeItem {
  const NoticeItem({
    required this.title,
    required this.body,
    required this.date,
    required this.tag,
  });

  final String title;
  final String body;
  final String date;
  final String tag;
}

class FeeItem {
  const FeeItem({
    required this.title,
    required this.dueLabel,
    required this.amount,
    required this.paid,
  });

  final String title;
  final String dueLabel;
  final int amount;
  final bool paid;
}

const student = Student(
  name: 'Sara Ahmed',
  studentId: 'STU-2024-1042',
  program: 'BSc Computer Science',
  semester: '5th Semester',
  email: 'sara.ahmed@university.edu',
  phone: '+92 300 555 0142',
  campus: 'Main Campus',
  advisor: 'Dr. Hina Malik',
  gpa: 3.42,
  creditsCompleted: 78,
  attendance: 92,
);

const weeklySchedule = <ClassSession>[
  ClassSession(
    day: 'Monday',
    subject: 'Data Structures',
    code: 'CS-301',
    time: '09:00 – 10:30',
    room: 'Lab 2',
    instructor: 'Prof. Kamran Ali',
  ),
  ClassSession(
    day: 'Monday',
    subject: 'Database Systems',
    code: 'CS-310',
    time: '11:00 – 12:30',
    room: 'Room 204',
    instructor: 'Dr. Hina Malik',
  ),
  ClassSession(
    day: 'Tuesday',
    subject: 'Operating Systems',
    code: 'CS-320',
    time: '10:00 – 11:30',
    room: 'Room 118',
    instructor: 'Prof. Adeel Raza',
  ),
  ClassSession(
    day: 'Wednesday',
    subject: 'Software Engineering',
    code: 'CS-340',
    time: '09:00 – 10:30',
    room: 'Room 301',
    instructor: 'Ms. Farah Noor',
  ),
  ClassSession(
    day: 'Wednesday',
    subject: 'Database Systems Lab',
    code: 'CS-311',
    time: '13:00 – 15:00',
    room: 'Lab 4',
    instructor: 'Dr. Hina Malik',
  ),
  ClassSession(
    day: 'Thursday',
    subject: 'Computer Networks',
    code: 'CS-350',
    time: '11:00 – 12:30',
    room: 'Room 210',
    instructor: 'Prof. Usman Tariq',
  ),
  ClassSession(
    day: 'Friday',
    subject: 'Data Structures Lab',
    code: 'CS-302',
    time: '09:00 – 11:00',
    room: 'Lab 2',
    instructor: 'Prof. Kamran Ali',
  ),
];

const pastResults = <SubjectResult>[
  SubjectResult(
    code: 'CS-101',
    name: 'Programming Fundamentals',
    semester: '1st Semester',
    marks: 88,
    creditHours: 4,
  ),
  SubjectResult(
    code: 'MTH-110',
    name: 'Calculus I',
    semester: '1st Semester',
    marks: 74,
    creditHours: 3,
  ),
  SubjectResult(
    code: 'CS-201',
    name: 'Object-Oriented Programming',
    semester: '2nd Semester',
    marks: 81,
    creditHours: 4,
  ),
  SubjectResult(
    code: 'ENG-120',
    name: 'Technical Writing',
    semester: '2nd Semester',
    marks: 69,
    creditHours: 2,
  ),
  SubjectResult(
    code: 'CS-220',
    name: 'Discrete Mathematics',
    semester: '3rd Semester',
    marks: 62,
    creditHours: 3,
  ),
  SubjectResult(
    code: 'CS-230',
    name: 'Digital Logic Design',
    semester: '3rd Semester',
    marks: 47,
    creditHours: 3,
  ),
  SubjectResult(
    code: 'CS-240',
    name: 'Web Technologies',
    semester: '4th Semester',
    marks: 91,
    creditHours: 3,
  ),
  SubjectResult(
    code: 'STAT-210',
    name: 'Probability and Statistics',
    semester: '4th Semester',
    marks: 55,
    creditHours: 3,
  ),
];

const attendanceRecords = <AttendanceRecord>[
  AttendanceRecord(
    subject: 'Data Structures',
    code: 'CS-301',
    present: 18,
    total: 20,
  ),
  AttendanceRecord(
    subject: 'Database Systems',
    code: 'CS-310',
    present: 19,
    total: 20,
  ),
  AttendanceRecord(
    subject: 'Operating Systems',
    code: 'CS-320',
    present: 17,
    total: 18,
  ),
  AttendanceRecord(
    subject: 'Software Engineering',
    code: 'CS-340',
    present: 16,
    total: 18,
  ),
  AttendanceRecord(
    subject: 'Computer Networks',
    code: 'CS-350',
    present: 14,
    total: 16,
  ),
];

const assignments = <AssignmentItem>[
  AssignmentItem(
    title: 'ER diagram for library system',
    subject: 'Database Systems',
    dueLabel: 'Due Fri, 20 Nov',
    status: 'Due',
    detail: 'Submit a PDF before 11:59 PM.',
  ),
  AssignmentItem(
    title: 'Process scheduling notes',
    subject: 'Operating Systems',
    dueLabel: 'Submitted Mon, 10 Nov',
    status: 'Submitted',
    detail: 'Waiting for the instructor to grade it.',
  ),
  AssignmentItem(
    title: 'Weekly network quiz',
    subject: 'Computer Networks',
    dueLabel: 'Graded Thu, 6 Nov',
    status: 'Graded',
    detail: 'Score 18 / 20.',
  ),
  AssignmentItem(
    title: 'Linked list lab report',
    subject: 'Data Structures',
    dueLabel: 'Due Wed, 25 Nov',
    status: 'Due',
    detail: 'Include test cases for insert and delete.',
  ),
];

const notices = <NoticeItem>[
  NoticeItem(
    title: 'Midterm seating plan is out',
    body:
        'Check your seat number on the department board and in the student portal before Monday.',
    date: '14 Nov',
    tag: 'Exams',
  ),
  NoticeItem(
    title: 'Lab fee payment reminder',
    body: 'The lab fee for this semester is still open. Pay it before 30 November.',
    date: '12 Nov',
    tag: 'Fees',
  ),
  NoticeItem(
    title: 'Library hours this week',
    body: 'The main library stays open until 9:00 PM on weekdays during exam preparation.',
    date: '10 Nov',
    tag: 'Campus',
  ),
];

const fees = <FeeItem>[
  FeeItem(
    title: 'Tuition, 5th semester',
    dueLabel: 'Paid 2 Sep',
    amount: 45000,
    paid: true,
  ),
  FeeItem(
    title: 'Lab fee',
    dueLabel: 'Due 30 Nov',
    amount: 6000,
    paid: false,
  ),
  FeeItem(
    title: 'Library card',
    dueLabel: 'Paid 5 Sep',
    amount: 1500,
    paid: true,
  ),
];

String todayName() {
  const names = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ];
  return names[DateTime.now().weekday - 1];
}

List<ClassSession> classesForDay(String day) {
  return weeklySchedule.where((session) => session.day == day).toList();
}
