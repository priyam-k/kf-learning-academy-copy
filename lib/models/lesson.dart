import 'package:json_annotation/json_annotation.dart';

part 'lesson.g.dart';

@JsonEnum(fieldRename: FieldRename.pascal)
enum Topic {
  english,
  math,
  health,
  careerGuidance,
  financialLiteracy,
  digitalLiteracy,
  genderRights
}

@JsonEnum(fieldRename: FieldRename.kebab)
enum Source {
  kolkataFoundation,
  abhaFoundation,
  turnTheBus,
  helpUsHelpThem,
  nanritamEFA,
  samaritanHelpMission
}

@JsonSerializable()
class Lesson {
  final String lessonId; // UUID
  final String topicName; // English, Bangla
  final String banglaVideoUrl;
  final String hindiVideoUrl;
  final String pdfUrl;

  Lesson(
      {required this.lessonId,
      required this.topicName,
      required this.banglaVideoUrl,
      required this.hindiVideoUrl,
      required this.pdfUrl});

  factory Lesson.fromJson(Map<String, Object?> json) => _$LessonFromJson(json);
  Map<String, Object?> toJson() => _$LessonToJson(this);
}

@JsonSerializable()
class Quiz {
  final String lessonId; // UUID
  final String question;
  final List<String> choices;
  final int correctChoice;

  Quiz(
      {required this.lessonId,
      required this.question,
      required this.choices,
      required this.correctChoice});

  factory Quiz.fromJson(Map<String, Object?> json) => _$QuizFromJson(json);
  Map<String, Object?> toJson() => _$QuizToJson(this);
}
