import 'package:flutter/foundation.dart';
import '../models/portal_models.dart';

class PortalState extends ChangeNotifier {
  PortalUser? _currentUser;
  PortalUser? get currentUser => _currentUser;

  final List<PortalUser> _users = [
    PortalUser(
      id: 'AKP2024CS001',
      password: 'password123',
      role: UserRole.student,
      name: 'Ayesha Khan',
      department: 'Computer Engineering',
      batch: '2024',
      semester: 'Semester 3',
      rollNumber: 'AKP2024CS001',
      phone: '+91 98204 51120',
      guardianName: 'Imran Khan',
      email: 'akp2024cs001@alkabir.edu',
      isFirstLogin: false,
    ),
    PortalUser(
      id: 'AKP2024CS002',
      password: 'password123',
      role: UserRole.student,
      name: 'Zainab Ali',
      department: 'Computer Engineering',
      batch: '2024',
      semester: 'Semester 3',
      rollNumber: 'AKP2024CS002',
      phone: '+91 98204 51121',
      guardianName: 'Farhan Ali',
      email: 'akp2024cs002@alkabir.edu',
    ),
    PortalUser(
      id: 'AKP2024CS003',
      password: 'password123',
      role: UserRole.student,
      name: 'Hamza Tariq',
      department: 'Computer Engineering',
      batch: '2024',
      semester: 'Semester 3',
      rollNumber: 'AKP2024CS003',
      phone: '+91 98204 51122',
      guardianName: 'Tariq Jameel',
      email: 'akp2024cs003@alkabir.edu',
    ),
    PortalUser(
      id: 'AKP2024CS004',
      password: 'password123',
      role: UserRole.student,
      name: 'Bilal Ahmed',
      department: 'Computer Engineering',
      batch: '2024',
      semester: 'Semester 3',
      rollNumber: 'AKP2024CS004',
      phone: '+91 98204 51123',
      guardianName: 'Rashid Ahmed',
      email: 'akp2024cs004@alkabir.edu',
    ),
    PortalUser(
      id: 'AKP2024CS005',
      password: 'password123',
      role: UserRole.student,
      name: 'Mariam Siddiqui',
      department: 'Computer Engineering',
      batch: '2024',
      semester: 'Semester 3',
      rollNumber: 'AKP2024CS005',
      phone: '+91 98204 51124',
      guardianName: 'Salman Siddiqui',
      email: 'akp2024cs005@alkabir.edu',
    ),
    PortalUser(
      id: 'STAFF001',
      password: 'staff123',
      role: UserRole.staff,
      name: 'Prof. Tariq Mahmood',
      department: 'Computer Engineering',
      batch: 'Faculty',
      semester: 'Semester 3',
      rollNumber: 'STAFF001',
      phone: '+91 98200 10045',
      guardianName: 'Department Head',
      email: 'tariq.mahmood@alkabir.edu',
    ),
  ];

  final List<SubjectInfo> subjects = const [
    SubjectInfo(
      code: 'CS-301',
      name: 'Data Structures',
      teacherName: 'Prof. Tariq Mahmood',
      credits: 4,
      room: 'Room 204',
      todayTime: '10:00 AM',
    ),
    SubjectInfo(
      code: 'CS-303',
      name: 'Operating Systems',
      teacherName: 'Dr. Nadia Qureshi',
      credits: 4,
      room: 'Lab 3',
      todayTime: '12:30 PM',
      isUpcoming: true,
    ),
    SubjectInfo(
      code: 'CS-305',
      name: 'Database Systems',
      teacherName: 'Prof. Tariq Mahmood',
      credits: 4,
      room: 'Room 302',
      todayTime: '02:00 PM',
    ),
    SubjectInfo(
      code: 'CS-307',
      name: 'Computer Networks',
      teacherName: 'Dr. Kamran Aziz',
      credits: 3,
      room: 'Room 108',
      todayTime: '03:30 PM',
    ),
    SubjectInfo(
      code: 'MA-301',
      name: 'Discrete Mathematics',
      teacherName: 'Prof. Amina Raza',
      credits: 3,
      room: 'LH-101',
      todayTime: '09:00 AM',
    ),
  ];

  final Map<String, List<SubjectAttendance>> _attendanceByStudent = {};
  final List<StudentMark> _marks = [];
  final List<AssignmentItem> _assignments = [];
  final List<StaffSubmissionItem> _staffSubmissions = [];
  final List<FeeItem> _fees = [
    const FeeItem(
      id: 'fee1',
      title: 'Tuition Fee',
      dateLabel: 'Paid Oct 12, 2026',
      amountDue: 25000,
      amountPaid: 25000,
      receiptNo: 'Receipt R-10234',
      status: FeeStatus.cleared,
    ),
    const FeeItem(
      id: 'fee2',
      title: 'Hostel Fee',
      dateLabel: 'Due Jan 10, 2027',
      amountDue: 6000,
      amountPaid: 3500,
      receiptNo: 'Receipt R-10418',
      status: FeeStatus.partial,
    ),
    const FeeItem(
      id: 'fee3',
      title: 'Exam Fee',
      dateLabel: 'Due Jan 10, 2027',
      amountDue: 2000,
      amountPaid: 0,
      receiptNo: 'Pay at Accounts Counter',
      status: FeeStatus.pending,
    ),
  ];

  final List<NoticeItem> _notices = [
    const NoticeItem(
      id: 'n1',
      scope: 'Semester 3',
      dateLabel: 'Dec 22 · 9:15 AM',
      title: 'CS-301 Lab Rescheduled to Lab 2',
      body:
          "Tomorrow's Data Structures practical session will be held in Computer Lab 2 instead of Room 204.",
    ),
    const NoticeItem(
      id: 'n2',
      scope: 'All',
      dateLabel: 'Dec 21 · 2:30 PM',
      title: 'Winter Break & Fee Clearance Deadline',
      body:
          'Campus offices close Dec 25–Jan 1. Semester 3 exam and hostel balances must be cleared by Jan 10, 2027.',
    ),
    const NoticeItem(
      id: 'n3',
      scope: 'Semester 3',
      dateLabel: 'Dec 19 · 4:00 PM',
      title: 'Sessional 1 Marks Published',
      body:
          'Marks for CS-301 Data Structures and CS-303 Operating Systems are now available under Marks.',
    ),
    const NoticeItem(
      id: 'n4',
      scope: 'All',
      dateLabel: 'Dec 17 · 10:00 AM',
      title: 'Library Extended Hours for Finals',
      body:
          'The central library will remain open until 10:00 PM Monday through Saturday through January.',
    ),
  ];

  PortalState() {
    _seedInitialData();
  }

  void _seedInitialData() {
    // Seed attendance for Ayesha (AKP2024CS001) matching screenshot
    _attendanceByStudent['AKP2024CS001'] = [
      SubjectAttendance(subjectCode: 'CS-301', subjectName: 'Data Structures', attended: 33, total: 40),
      SubjectAttendance(subjectCode: 'CS-303', subjectName: 'Operating Systems', attended: 34, total: 38),
      SubjectAttendance(subjectCode: 'CS-305', subjectName: 'Database Systems', attended: 35, total: 40),
      SubjectAttendance(subjectCode: 'CS-307', subjectName: 'Computer Networks', attended: 26, total: 36),
      SubjectAttendance(subjectCode: 'MA-301', subjectName: 'Discrete Mathematics', attended: 30, total: 34),
    ];

    // Seed marks for Sem 3, Sem 2, Sem 1
    _marks.addAll([
      StudentMark(studentId: 'AKP2024CS001', subjectCode: 'CS-301', semester: 3, sessional1: 78, sessional2: 85, finalExam: 88),
      StudentMark(studentId: 'AKP2024CS001', subjectCode: 'CS-303', semester: 3, sessional1: 80, sessional2: 82, finalExam: 82),
      StudentMark(studentId: 'AKP2024CS001', subjectCode: 'CS-305', semester: 3, sessional1: 84, sessional2: 88, finalExam: 86),
      StudentMark(studentId: 'AKP2024CS001', subjectCode: 'CS-307', semester: 3, sessional1: 74, sessional2: 78, finalExam: 79),
      StudentMark(studentId: 'AKP2024CS001', subjectCode: 'MA-301', semester: 3, sessional1: 86, sessional2: 89, finalExam: 88),
      // Other students for CS-301 Sessional 1 matching enter_marks_staff
      StudentMark(studentId: 'AKP2024CS002', subjectCode: 'CS-301', semester: 3, sessional1: 84, sessional2: 86, finalExam: 85),
      StudentMark(studentId: 'AKP2024CS003', subjectCode: 'CS-301', semester: 3, sessional1: 71, sessional2: 74, finalExam: 73),
      StudentMark(studentId: 'AKP2024CS004', subjectCode: 'CS-301', semester: 3, sessional1: 90, sessional2: 91, finalExam: 92),
      StudentMark(studentId: 'AKP2024CS005', subjectCode: 'CS-301', semester: 3),
    ]);

    _assignments.addAll([
      AssignmentItem(
        id: 'asg_1',
        subjectCode: 'CS-301',
        subjectName: 'Data Structures',
        title: 'Linked List Implementation',
        teacherName: 'Prof. Tariq Mahmood',
        dueDateLabel: 'Due Dec 28, 2026 · 11:59 PM',
        dueTimeLabel: '11:59 PM',
        shortDueLabel: 'Due Dec 28',
        maxPoints: 100,
        weightLabel: '15% of term',
        formatLabel: 'PDF or ZIP',
        maxSizeLabel: 'Max 10 MB',
        maxAttempts: 2,
        instructions:
            'Implement singly and doubly linked lists with insert, delete, and reverse operations in C++. Submit source code and test outputs as a single PDF.',
        starterFileName: 'linked_list_starter.zip',
        starterFileSize: '128 KB',
        status: AssignmentStatus.pending,
      ),
      AssignmentItem(
        id: 'asg_2',
        subjectCode: 'CS-303',
        subjectName: 'Operating Systems',
        title: 'CPU Scheduling Simulation',
        teacherName: 'Dr. Nadia Qureshi',
        dueDateLabel: 'Due Dec 30, 2026 · 11:59 PM',
        dueTimeLabel: '11:59 PM',
        shortDueLabel: 'Due Sat, Dec 26',
        maxPoints: 100,
        weightLabel: '15% of term',
        formatLabel: 'ZIP archive',
        maxSizeLabel: 'Max 10 MB',
        maxAttempts: 2,
        instructions:
            'Implement FCFS, SJF, and Round Robin scheduling algorithms and compare average waiting and turnaround times.',
        starterFileName: 'cpu_sched_kit.zip',
        starterFileSize: '96 KB',
        status: AssignmentStatus.pending,
      ),
      AssignmentItem(
        id: 'asg_3',
        subjectCode: 'CS-305',
        subjectName: 'Database Systems',
        title: 'ER Diagram & Normalization',
        teacherName: 'Prof. Tariq Mahmood',
        dueDateLabel: 'Submitted Dec 20, 2026',
        dueTimeLabel: '11:59 PM',
        shortDueLabel: 'Submitted',
        maxPoints: 100,
        weightLabel: '10% of term',
        formatLabel: 'PDF report',
        maxSizeLabel: 'Max 10 MB',
        maxAttempts: 2,
        usedAttempts: 1,
        instructions: 'Design an ER diagram for a university library and normalize tables up to BCNF.',
        status: AssignmentStatus.submitted,
        submittedFileName: 'ayesha_er_lab.pdf',
        submittedDateLabel: 'Submitted Dec 20, 2026',
      ),
      AssignmentItem(
        id: 'asg_4',
        subjectCode: 'CS-307',
        subjectName: 'Computer Networks',
        title: 'Subnetting Lab Sheet',
        teacherName: 'Dr. Kamran Aziz',
        dueDateLabel: 'Submitted Dec 15, 2026',
        dueTimeLabel: '11:59 PM',
        shortDueLabel: 'Submitted',
        maxPoints: 50,
        weightLabel: '10% of term',
        formatLabel: 'PDF report',
        maxSizeLabel: 'Max 10 MB',
        maxAttempts: 2,
        usedAttempts: 1,
        instructions: 'Complete VLSM subnetting exercises for Class B and Class C networks.',
        status: AssignmentStatus.submitted,
        submittedFileName: 'ayesha_subnetting.pdf',
        submittedDateLabel: 'Submitted Dec 15, 2026',
      ),
      AssignmentItem(
        id: 'asg_5',
        subjectCode: 'CS-302',
        subjectName: 'Data Structures & Algorithms',
        title: 'AVL Tree Balancing Lab',
        teacherName: 'Prof. Tariq Mahmood',
        dueDateLabel: 'Thu, Dec 24',
        dueTimeLabel: '11:59 PM',
        shortDueLabel: 'Due Thu, Dec 24',
        maxPoints: 100,
        weightLabel: '15% of term',
        formatLabel: 'PDF report',
        maxSizeLabel: 'Max 10 MB',
        maxAttempts: 2,
        instructions:
            'Implement LL, RR, LR, and RL tree rotations in C++ or Python. Include time-complexity notes and test output screenshots in a single PDF.',
        starterFileName: 'avl_starter_kit.zip',
        starterFileSize: '142 KB',
        status: AssignmentStatus.pending,
      ),
    ]);

    _staffSubmissions.addAll([
      StaffSubmissionItem(
        studentId: 'AKP2024CS001',
        studentName: 'Ayesha Khan',
        assignmentId: 'asg_1',
        fileName: 'ayesha_linked_list.pdf',
        fileMeta: '1.4 MB · Dec 22, 11:20 AM',
        isSubmitted: true,
      ),
      StaffSubmissionItem(
        studentId: 'AKP2024CS002',
        studentName: 'Zainab Ali',
        assignmentId: 'asg_1',
        fileName: 'zainab_cs301_lab.pdf',
        fileMeta: '980 KB · Dec 22, 10:05 AM',
        isSubmitted: true,
      ),
      StaffSubmissionItem(
        studentId: 'AKP2024CS003',
        studentName: 'Hamza Tariq',
        assignmentId: 'asg_1',
        fileName: 'hamza_linked_list.pdf',
        fileMeta: '1.1 MB · Dec 22, 09:40 AM',
        isSubmitted: true,
      ),
      StaffSubmissionItem(
        studentId: 'AKP2024CS004',
        studentName: 'Bilal Ahmed',
        assignmentId: 'asg_1',
        isSubmitted: false,
      ),
      StaffSubmissionItem(
        studentId: 'AKP2024CS005',
        studentName: 'Mariam Siddiqui',
        assignmentId: 'asg_1',
        isSubmitted: false,
      ),
    ]);
  }

  List<PortalUser> get students =>
      _users.where((u) => u.role == UserRole.student).toList();

  List<SubjectAttendance> getAttendanceFor(String studentId) =>
      _attendanceByStudent[studentId] ?? [];

  double getOverallAttendanceRate(String studentId) {
    final list = getAttendanceFor(studentId);
    final total = list.fold<int>(0, (sum, item) => sum + item.total);
    final attended = list.fold<int>(0, (sum, item) => sum + item.attended);
    if (total == 0) return 0;
    return (attended / total) * 100;
  }

  int getTotalAttended(String studentId) =>
      getAttendanceFor(studentId).fold<int>(0, (s, e) => s + e.attended);

  int getTotalSessions(String studentId) =>
      getAttendanceFor(studentId).fold<int>(0, (s, e) => s + e.total);

  List<StudentMark> getMarksFor(String studentId, {int semester = 3}) =>
      _marks.where((m) => m.studentId == studentId && m.semester == semester).toList();

  double getAggregatePercentage(String studentId) {
    final list = getMarksFor(studentId);
    if (list.isEmpty) return 0;
    final sum = list.fold<int>(0, (s, m) => s + m.totalMarks);
    return sum / list.length;
  }

  List<AssignmentItem> get assignments => List.unmodifiable(_assignments);
  List<AssignmentItem> get dueThisWeek =>
      _assignments.where((a) => a.status == AssignmentStatus.pending).take(2).toList();

  List<FeeItem> get fees => List.unmodifiable(_fees);
  int get totalPaidFees => _fees.fold(0, (s, f) => s + f.amountPaid);
  int get totalBalanceDue => _fees.fold(0, (s, f) => s + f.remaining);

  List<NoticeItem> get notices => List.unmodifiable(_notices);
  List<StaffSubmissionItem> get staffSubmissions => List.unmodifiable(_staffSubmissions);

  String? login(String userId, String password) {
    final normalized = userId.trim().toUpperCase();
    final idx = _users.indexWhere(
      (u) => u.id.toUpperCase() == normalized && u.password == password,
    );
    if (idx == -1) {
      return 'Invalid User ID or Password.';
    }
    _currentUser = _users[idx];
    notifyListeners();
    return null;
  }

  void logout() {
    _currentUser = null;
    notifyListeners();
  }

  String? changePassword(String currentPass, String newPass) {
    if (_currentUser == null) return 'Not signed in.';
    if (_currentUser!.password != currentPass) {
      return 'Current/temporary password is incorrect.';
    }
    _currentUser!.password = newPass;
    _currentUser!.isFirstLogin = false;
    notifyListeners();
    return null;
  }

  void submitAssignment(String assignmentId, String fileName) {
    final idx = _assignments.indexWhere((a) => a.id == assignmentId);
    if (idx == -1) return;
    final item = _assignments[idx];
    item.status = AssignmentStatus.submitted;
    item.submittedFileName = fileName;
    item.submittedDateLabel = 'Submitted today';
    item.usedAttempts = (item.usedAttempts + 1).clamp(1, item.maxAttempts);
    notifyListeners();
  }

  void submitRollCallAttendance(String subjectCode, Map<String, bool> presentMap) {
    for (final entry in presentMap.entries) {
      final list = _attendanceByStudent[entry.key];
      if (list == null) continue;
      final subIdx = list.indexWhere((a) => a.subjectCode == subjectCode);
      if (subIdx != -1) {
        list[subIdx].total += 1;
        if (entry.value) {
          list[subIdx].attended += 1;
        }
      }
    }
    notifyListeners();
  }

  int? getMarkScore(String studentId, String subjectCode, String examType) {
    final idx = _marks.indexWhere(
      (m) => m.studentId == studentId && m.subjectCode == subjectCode && m.semester == 3,
    );
    if (idx == -1) return null;
    final m = _marks[idx];
    switch (examType) {
      case 'Sessional 1':
        return m.sessional1;
      case 'Sessional 2':
        return m.sessional2;
      case 'Final':
        return m.finalExam;
      default:
        return m.sessional1;
    }
  }

  void saveMarks(String subjectCode, String examType, Map<String, int?> scores) {
    for (final entry in scores.entries) {
      final idx = _marks.indexWhere(
        (m) => m.studentId == entry.key && m.subjectCode == subjectCode && m.semester == 3,
      );
      final StudentMark record;
      if (idx == -1) {
        record = StudentMark(studentId: entry.key, subjectCode: subjectCode, semester: 3);
        _marks.add(record);
      } else {
        record = _marks[idx];
      }
      if (examType == 'Sessional 1') record.sessional1 = entry.value;
      if (examType == 'Sessional 2') record.sessional2 = entry.value;
      if (examType == 'Final') record.finalExam = entry.value;
    }
    notifyListeners();
  }

  void publishAssignment({
    required String subjectCode,
    required String subjectName,
    required String title,
    required String instructions,
    required String dueDateLabel,
    required String dueTimeLabel,
    String? starterFileName,
  }) {
    _assignments.insert(
      0,
      AssignmentItem(
        id: 'asg_${DateTime.now().millisecondsSinceEpoch}',
        subjectCode: subjectCode,
        subjectName: subjectName,
        title: title,
        teacherName: _currentUser?.name ?? 'Prof. Tariq Mahmood',
        dueDateLabel: 'Due $dueDateLabel · $dueTimeLabel',
        dueTimeLabel: dueTimeLabel,
        shortDueLabel: 'Due $dueDateLabel',
        maxPoints: 100,
        weightLabel: '15% of term',
        formatLabel: 'PDF or ZIP',
        maxSizeLabel: 'Max 10 MB',
        maxAttempts: 2,
        instructions: instructions,
        starterFileName: starterFileName,
        starterFileSize: starterFileName != null ? '120 KB' : null,
      ),
    );
    notifyListeners();
  }

  void postNotice({
    required String scope,
    required String title,
    required String body,
  }) {
    _notices.insert(
      0,
      NoticeItem(
        id: 'n_${DateTime.now().millisecondsSinceEpoch}',
        scope: scope,
        dateLabel: 'Just now',
        title: title,
        body: body,
      ),
    );
    notifyListeners();
  }
}
