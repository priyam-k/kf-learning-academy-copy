import 'package:json_annotation/json_annotation.dart';

part 'student.g.dart';

@JsonEnum(fieldRename: FieldRename.pascal)
enum FamilyRelation {
  father,
  mother,
  brother,
  sister,
  grandfather,
  grandmother,
  uncle,
  aunt,
  other
}

@JsonEnum(fieldRename: FieldRename.pascal)
enum Programs {
  nRich,
  mPower,
}

@JsonEnum(fieldRename: FieldRename.pascal)
enum SessionEnum {
  spring,
  summer,
  fall,
  winter,
  fullYear,
}

@JsonEnum(fieldRename: FieldRename.pascal)
enum Behavior {
  confidence,
  kindness,
  problemSolving,
  punctuality,
  grit,
  discipline,
  creativity,
  gratitude,
}

@JsonSerializable()
class Parent {
  final String parentId; // UUID
  final String primaryRelationLastName;
  final String primaryRelationFirstName;
  final String primaryFamilyRelation;

  final String? familyAddress;
  final String? primaryRelationPhone;
  final bool isPrimaryRelationSmartPhone;

  final String? backupFamilyRelation;
  final String? backupRelationFullName;
  final String? backupRelationPhone;

  Parent(
      {required this.parentId,
      required this.primaryRelationLastName,
      required this.primaryRelationFirstName,
      required this.primaryFamilyRelation,
      required this.familyAddress,
      required this.primaryRelationPhone,
      required this.isPrimaryRelationSmartPhone,
      this.backupFamilyRelation,
      this.backupRelationFullName,
      this.backupRelationPhone});

  factory Parent.fromJson(Map<String, Object?> json) => _$ParentFromJson(json);
  Map<String, Object?> toJson() => _$ParentToJson(this);
}

@JsonSerializable()
class Student {
  final String studentId; // UUID
  final String studentLastName;
  final String? studentMiddleName;
  final String studentFirstName;
  final DateTime studentDateOfBirth;
  final String studentGender;
  final String currentSessionId;
  final String studentProfilePicture;
  final String studentFormalSchoolName;
  final String studentParentId;
  final double totalDue;
  final double paid;
  final double remaining;

  Student(
      {required this.studentId,
      required this.studentLastName,
      this.studentMiddleName,
      required this.studentFirstName,
      required this.studentDateOfBirth,
      required this.studentGender,
      required this.currentSessionId,
      required this.studentProfilePicture,
      required this.studentFormalSchoolName,
      required this.studentParentId,
      required this.totalDue,
      required this.paid,
      required this.remaining});

  factory Student.fromJson(Map<String, Object?> json) =>
      _$StudentFromJson(json);
  Map<String, Object?> toJson() => _$StudentToJson(this);
}

@JsonSerializable()
class StudentPayment {
  final String paymentId; // UUID
  final String parentId;
  final double paymentAmount;
  final DateTime paymentDate;
  final String paymentType;

  StudentPayment(
      {required this.paymentId,
      required this.parentId,
      required this.paymentAmount,
      required this.paymentDate,
      required this.paymentType});

  factory StudentPayment.fromJson(Map<String, Object?> json) =>
      _$StudentPaymentFromJson(json);
  Map<String, Object?> toJson() => _$StudentPaymentToJson(this);
}

@JsonSerializable()
class Location {
  final String locationId; // UUID
  final String locationName;
  final String locationType; // Club, School, Community Center, etc.
  final String locationAddress;
  final String locationPrincipal;
  final String locationPrincipalPhone;
  final String locationAdmin;
  final String locationAdminPhone;

  Location(
      {required this.locationId,
      required this.locationName,
      required this.locationType,
      required this.locationAddress,
      required this.locationPrincipal,
      required this.locationPrincipalPhone,
      required this.locationAdmin,
      required this.locationAdminPhone});

  factory Location.fromJson(Map<String, Object?> json) =>
      _$LocationFromJson(json);
  Map<String, Object?> toJson() => _$LocationToJson(this);
}

@JsonSerializable()
class ProgramSession {
  final String sessionId; // UUID
  final String sessionLocation; // UUID of location
  final String sessionEnum; // Fall, Winter, Spring, full-year, Summmer
  final String sessionDays; // e.g., MW, TTh, etc.
  final String sessionTime;
  final String sessionProgram; // NRich, MPower, ...
  final String
      derivedSessionName; // NRich.Bankra.Spring.MonWed, MPower.Patharpratima.Summer.Sat

  ProgramSession({
    required this.sessionId,
    required this.sessionLocation,
    required this.sessionEnum,
    required this.sessionDays,
    required this.sessionTime,
    required this.sessionProgram,
    required this.derivedSessionName,
  });

  factory ProgramSession.fromJson(Map<String, Object?> json) =>
      _$ProgramSessionFromJson(json);
  Map<String, Object?> toJson() => _$ProgramSessionToJson(this);
}

//  Teacher details:  name, age, gender, qualifications, profile picture, email, phone
@JsonSerializable()
class Teacher {
  final String teacherId; // UUID
  final String lastName;
  final String firstName;
  final int age;
  final String gender;
  final String qualifications;
  final String profilePicture;
  final String email;
  final String phone;

  Teacher(
      {required this.teacherId,
      required this.lastName,
      required this.firstName,
      required this.age,
      required this.gender,
      required this.qualifications,
      required this.profilePicture,
      required this.email,
      required this.phone});

  factory Teacher.fromJson(Map<String, Object?> json) =>
      _$TeacherFromJson(json);
  Map<String, Object?> toJson() => _$TeacherToJson(this);
}

@JsonSerializable()
class ProgramClass {
  final String programClassId;
  final String programSessionId;
  final String teacherId;
  final String daysOfWeek;
  final String timeOfClass;

  ProgramClass(
      {required this.programClassId,
      required this.programSessionId,
      required this.teacherId,
      required this.daysOfWeek,
      required this.timeOfClass});

  factory ProgramClass.fromJson(Map<String, Object?> json) =>
      _$ProgramClassFromJson(json);
  Map<String, Object?> toJson() => _$ProgramClassToJson(this);
}

@JsonSerializable()
class AttendanceCheckin {
  final String checkinId;
  final String programClassId;
  final String attendancePicture;
  final DateTime dateTime;
  final int attendanceCount;

  AttendanceCheckin(
      {required this.checkinId,
      required this.programClassId,
      required this.attendancePicture,
      required this.dateTime,
      required this.attendanceCount});

  factory AttendanceCheckin.fromJson(Map<String, Object?> json) =>
      _$AttendanceCheckinFromJson(json);
  Map<String, Object?> toJson() => _$AttendanceCheckinToJson(this);
}

@JsonSerializable()
class ClassTest {
  final String testId;
  final String programClassId;
  final String testPdfUrl;
  final DateTime testDate;
  final int maxScore; // typically 100

  ClassTest({
    required this.testId,
    required this.programClassId,
    required this.testPdfUrl,
    required this.testDate,
    required this.maxScore,
  });
  factory ClassTest.fromJson(Map<String, Object?> json) =>
      _$ClassTestFromJson(json);
  Map<String, Object?> toJson() => _$ClassTestToJson(this);
}

@JsonSerializable()
class TestResult {
  final String testId; // UUID
  final String studentId;
  final int testScore;

  TestResult(
      {required this.testId, required this.studentId, required this.testScore});

  factory TestResult.fromJson(Map<String, Object?> json) =>
      _$TestResultFromJson(json);
  Map<String, Object?> toJson() => _$TestResultToJson(this);
}

@JsonSerializable()
class BehavioralScores {
  final String studentId;
  final String behavior;
  final String score; // A+, B-, ...
  final DateTime scoreDate;
  final String behaviorExhibited;

  BehavioralScores({
    required this.studentId,
    required this.behavior,
    required this.score,
    required this.scoreDate,
    required this.behaviorExhibited,
  });

  factory BehavioralScores.fromJson(Map<String, Object?> json) =>
      _$BehavioralScoresFromJson(json);
  Map<String, Object?> toJson() => _$BehavioralScoresToJson(this);
}

// TODO: per-student attendance log
