// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Parent _$ParentFromJson(Map<String, dynamic> json) => Parent(
      parentId: json['parentId'] as String,
      primaryRelationLastName: json['primaryRelationLastName'] as String,
      primaryRelationFirstName: json['primaryRelationFirstName'] as String,
      primaryFamilyRelation: json['primaryFamilyRelation'] as String,
      familyAddress: json['familyAddress'] as String?,
      primaryRelationPhone: json['primaryRelationPhone'] as String?,
      isPrimaryRelationSmartPhone: json['isPrimaryRelationSmartPhone'] as bool,
      backupFamilyRelation: json['backupFamilyRelation'] as String?,
      backupRelationFullName: json['backupRelationFullName'] as String?,
      backupRelationPhone: json['backupRelationPhone'] as String?,
    );

Map<String, dynamic> _$ParentToJson(Parent instance) => <String, dynamic>{
      'parentId': instance.parentId,
      'primaryRelationLastName': instance.primaryRelationLastName,
      'primaryRelationFirstName': instance.primaryRelationFirstName,
      'primaryFamilyRelation': instance.primaryFamilyRelation,
      'familyAddress': instance.familyAddress,
      'primaryRelationPhone': instance.primaryRelationPhone,
      'isPrimaryRelationSmartPhone': instance.isPrimaryRelationSmartPhone,
      'backupFamilyRelation': instance.backupFamilyRelation,
      'backupRelationFullName': instance.backupRelationFullName,
      'backupRelationPhone': instance.backupRelationPhone,
    };

Student _$StudentFromJson(Map<String, dynamic> json) => Student(
      studentId: json['studentId'] as String,
      studentLastName: json['studentLastName'] as String,
      studentMiddleName: json['studentMiddleName'] as String?,
      studentFirstName: json['studentFirstName'] as String,
      studentDateOfBirth: DateTime.parse(json['studentDateOfBirth'] as String),
      studentGender: json['studentGender'] as String,
      currentSessionId: json['currentSessionId'] as String,
      studentProfilePicture: json['studentProfilePicture'] as String,
      studentFormalSchoolName: json['studentFormalSchoolName'] as String,
      studentParentId: json['studentParentId'] as String,
      totalDue: (json['totalDue'] as num).toDouble(),
      paid: (json['paid'] as num).toDouble(),
      remaining: (json['remaining'] as num).toDouble(),
    );

Map<String, dynamic> _$StudentToJson(Student instance) => <String, dynamic>{
      'studentId': instance.studentId,
      'studentLastName': instance.studentLastName,
      'studentMiddleName': instance.studentMiddleName,
      'studentFirstName': instance.studentFirstName,
      'studentDateOfBirth': instance.studentDateOfBirth.toIso8601String(),
      'studentGender': instance.studentGender,
      'currentSessionId': instance.currentSessionId,
      'studentProfilePicture': instance.studentProfilePicture,
      'studentFormalSchoolName': instance.studentFormalSchoolName,
      'studentParentId': instance.studentParentId,
      'totalDue': instance.totalDue,
      'paid': instance.paid,
      'remaining': instance.remaining,
    };

StudentPayment _$StudentPaymentFromJson(Map<String, dynamic> json) =>
    StudentPayment(
      paymentId: json['paymentId'] as String,
      parentId: json['parentId'] as String,
      paymentAmount: (json['paymentAmount'] as num).toDouble(),
      paymentDate: DateTime.parse(json['paymentDate'] as String),
      paymentType: json['paymentType'] as String,
    );

Map<String, dynamic> _$StudentPaymentToJson(StudentPayment instance) =>
    <String, dynamic>{
      'paymentId': instance.paymentId,
      'parentId': instance.parentId,
      'paymentAmount': instance.paymentAmount,
      'paymentDate': instance.paymentDate.toIso8601String(),
      'paymentType': instance.paymentType,
    };

Location _$LocationFromJson(Map<String, dynamic> json) => Location(
      locationId: json['locationId'] as String,
      locationName: json['locationName'] as String,
      locationType: json['locationType'] as String,
      locationAddress: json['locationAddress'] as String,
      locationPrincipal: json['locationPrincipal'] as String,
      locationPrincipalPhone: json['locationPrincipalPhone'] as String,
      locationAdmin: json['locationAdmin'] as String,
      locationAdminPhone: json['locationAdminPhone'] as String,
    );

Map<String, dynamic> _$LocationToJson(Location instance) => <String, dynamic>{
      'locationId': instance.locationId,
      'locationName': instance.locationName,
      'locationType': instance.locationType,
      'locationAddress': instance.locationAddress,
      'locationPrincipal': instance.locationPrincipal,
      'locationPrincipalPhone': instance.locationPrincipalPhone,
      'locationAdmin': instance.locationAdmin,
      'locationAdminPhone': instance.locationAdminPhone,
    };

ProgramSession _$ProgramSessionFromJson(Map<String, dynamic> json) =>
    ProgramSession(
      sessionId: json['sessionId'] as String,
      sessionLocation: json['sessionLocation'] as String,
      sessionEnum: json['sessionEnum'] as String,
      sessionDays: json['sessionDays'] as String,
      sessionTime: json['sessionTime'] as String,
      sessionProgram: json['sessionProgram'] as String,
      derivedSessionName: json['derivedSessionName'] as String,
    );

Map<String, dynamic> _$ProgramSessionToJson(ProgramSession instance) =>
    <String, dynamic>{
      'sessionId': instance.sessionId,
      'sessionLocation': instance.sessionLocation,
      'sessionEnum': instance.sessionEnum,
      'sessionDays': instance.sessionDays,
      'sessionTime': instance.sessionTime,
      'sessionProgram': instance.sessionProgram,
      'derivedSessionName': instance.derivedSessionName,
    };

Teacher _$TeacherFromJson(Map<String, dynamic> json) => Teacher(
      teacherId: json['teacherId'] as String,
      lastName: json['lastName'] as String,
      firstName: json['firstName'] as String,
      age: (json['age'] as num).toInt(),
      gender: json['gender'] as String,
      qualifications: json['qualifications'] as String,
      profilePicture: json['profilePicture'] as String,
      email: json['email'] as String,
      phone: json['phone'] as String,
    );

Map<String, dynamic> _$TeacherToJson(Teacher instance) => <String, dynamic>{
      'teacherId': instance.teacherId,
      'lastName': instance.lastName,
      'firstName': instance.firstName,
      'age': instance.age,
      'gender': instance.gender,
      'qualifications': instance.qualifications,
      'profilePicture': instance.profilePicture,
      'email': instance.email,
      'phone': instance.phone,
    };

ProgramClass _$ProgramClassFromJson(Map<String, dynamic> json) => ProgramClass(
      programClassId: json['programClassId'] as String,
      programSessionId: json['programSessionId'] as String,
      teacherId: json['teacherId'] as String,
      daysOfWeek: json['daysOfWeek'] as String,
      timeOfClass: json['timeOfClass'] as String,
    );

Map<String, dynamic> _$ProgramClassToJson(ProgramClass instance) =>
    <String, dynamic>{
      'programClassId': instance.programClassId,
      'programSessionId': instance.programSessionId,
      'teacherId': instance.teacherId,
      'daysOfWeek': instance.daysOfWeek,
      'timeOfClass': instance.timeOfClass,
    };

AttendanceCheckin _$AttendanceCheckinFromJson(Map<String, dynamic> json) =>
    AttendanceCheckin(
      checkinId: json['checkinId'] as String,
      programClassId: json['programClassId'] as String,
      attendancePicture: json['attendancePicture'] as String,
      dateTime: DateTime.parse(json['dateTime'] as String),
      attendanceCount: (json['attendanceCount'] as num).toInt(),
    );

Map<String, dynamic> _$AttendanceCheckinToJson(AttendanceCheckin instance) =>
    <String, dynamic>{
      'checkinId': instance.checkinId,
      'programClassId': instance.programClassId,
      'attendancePicture': instance.attendancePicture,
      'dateTime': instance.dateTime.toIso8601String(),
      'attendanceCount': instance.attendanceCount,
    };

ClassTest _$ClassTestFromJson(Map<String, dynamic> json) => ClassTest(
      testId: json['testId'] as String,
      programClassId: json['programClassId'] as String,
      testPdfUrl: json['testPdfUrl'] as String,
      testDate: DateTime.parse(json['testDate'] as String),
      maxScore: (json['maxScore'] as num).toInt(),
    );

Map<String, dynamic> _$ClassTestToJson(ClassTest instance) => <String, dynamic>{
      'testId': instance.testId,
      'programClassId': instance.programClassId,
      'testPdfUrl': instance.testPdfUrl,
      'testDate': instance.testDate.toIso8601String(),
      'maxScore': instance.maxScore,
    };

TestResult _$TestResultFromJson(Map<String, dynamic> json) => TestResult(
      testId: json['testId'] as String,
      studentId: json['studentId'] as String,
      testScore: (json['testScore'] as num).toInt(),
    );

Map<String, dynamic> _$TestResultToJson(TestResult instance) =>
    <String, dynamic>{
      'testId': instance.testId,
      'studentId': instance.studentId,
      'testScore': instance.testScore,
    };

BehavioralScores _$BehavioralScoresFromJson(Map<String, dynamic> json) =>
    BehavioralScores(
      studentId: json['studentId'] as String,
      behavior: json['behavior'] as String,
      score: json['score'] as String,
      scoreDate: DateTime.parse(json['scoreDate'] as String),
      behaviorExhibited: json['behaviorExhibited'] as String,
    );

Map<String, dynamic> _$BehavioralScoresToJson(BehavioralScores instance) =>
    <String, dynamic>{
      'studentId': instance.studentId,
      'behavior': instance.behavior,
      'score': instance.score,
      'scoreDate': instance.scoreDate.toIso8601String(),
      'behaviorExhibited': instance.behaviorExhibited,
    };
