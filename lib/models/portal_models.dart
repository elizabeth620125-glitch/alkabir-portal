enum UserRole { student, staff }

class PortalUser {
  final String id;
  String password;
  final UserRole role;
  final String name;
  final String department;
  final String batch;
  final String semester;
  final String rollNumber;
  final String phone;
  final String guardianName;
  final String email;
  bool isFirstLogin;
  final bool isActive;

  PortalUser({
    required this.id,
    required this.password,
    required this.role,
    required this.name,
    required this.department,
    required this.batch,
    required this.semester,
    required this.rollNumber,
    required this.phone,
    required this.guardianName,
    required this.email,
    this.isFirstLogin = false,
    this.isActive = true,
  });

  String get initials {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return name.isNotEmpty ? name[0].toUpperCase() : 'U';
  }

  String get firstName => name.trim().split(RegExp(r'\s+')).first;
}

class SubjectInfo {
  final String code;
  final String name;
  final String teacherName;
  final int credits;
  final String room;
  final String todayTime;
  final bool isUpcoming;

  const SubjectInfo({
    required this.code,
    required this.name,
    required this.teacherName,
    required this.credits,
    required this.room,
    required this.todayTime,
    this.isUpcoming = false,
  });
}

class SubjectAttendance {
  final String subjectCode;
  final String subjectName;
  int attended;
  int total;

  SubjectAttendance({
    required this.subjectCode,
    required this.subjectName,
    required this.attended,
    required this.total,
  });

  double get percentage => total == 0 ? 0 : (attended / total) * 100;
  bool get isEligible => percentage >= 75.0;
}

class StudentMark {
  final String studentId;
  final String subjectCode;
  final int semester;
  int? sessional1;
  int? sessional2;
  int? finalExam;

  StudentMark({
    required this.studentId,
    required this.subjectCode,
    required this.semester,
    this.sessional1,
    this.sessional2,
    this.finalExam,
  });

  int get totalMarks => finalExam ?? sessional1 ?? 0;
}

enum AssignmentStatus { pending, submitted }

class AssignmentItem {
  final String id;
  final String subjectCode;
  final String subjectName;
  final String title;
  final String teacherName;
  final String dueDateLabel;
  final String dueTimeLabel;
  final String shortDueLabel;
  final int maxPoints;
  final String weightLabel;
  final String formatLabel;
  final String maxSizeLabel;
  final int maxAttempts;
  int usedAttempts;
  final String instructions;
  final String? starterFileName;
  final String? starterFileSize;
  AssignmentStatus status;
  String? submittedFileName;
  String? submittedDateLabel;

  AssignmentItem({
    required this.id,
    required this.subjectCode,
    required this.subjectName,
    required this.title,
    required this.teacherName,
    required this.dueDateLabel,
    required this.dueTimeLabel,
    required this.shortDueLabel,
    required this.maxPoints,
    required this.weightLabel,
    required this.formatLabel,
    required this.maxSizeLabel,
    required this.maxAttempts,
    this.usedAttempts = 0,
    required this.instructions,
    this.starterFileName,
    this.starterFileSize,
    this.status = AssignmentStatus.pending,
    this.submittedFileName,
    this.submittedDateLabel,
  });
}

class StaffSubmissionItem {
  final String studentId;
  final String studentName;
  final String assignmentId;
  String? fileName;
  String? fileMeta;
  bool isSubmitted;

  StaffSubmissionItem({
    required this.studentId,
    required this.studentName,
    required this.assignmentId,
    this.fileName,
    this.fileMeta,
    this.isSubmitted = false,
  });
}

enum FeeStatus { cleared, partial, pending }

class FeeItem {
  final String id;
  final String title;
  final String dateLabel;
  final int amountDue;
  final int amountPaid;
  final String receiptNo;
  final FeeStatus status;

  const FeeItem({
    required this.id,
    required this.title,
    required this.dateLabel,
    required this.amountDue,
    required this.amountPaid,
    required this.receiptNo,
    required this.status,
  });

  int get remaining => amountDue - amountPaid;
}

class NoticeItem {
  final String id;
  final String scope; // 'All' or 'Semester 3'
  final String dateLabel;
  final String title;
  final String body;

  const NoticeItem({
    required this.id,
    required this.scope,
    required this.dateLabel,
    required this.title,
    required this.body,
  });
}
