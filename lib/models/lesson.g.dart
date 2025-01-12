// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lesson.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Lesson _$LessonFromJson(Map<String, dynamic> json) => Lesson(
      lessonId: json['lessonId'] as String,
      topicName: json['topicName'] as String,
      banglaVideoUrl: json['banglaVideoUrl'] as String,
      hindiVideoUrl: json['hindiVideoUrl'] as String,
      pdfUrl: json['pdfUrl'] as String,
    );

Map<String, dynamic> _$LessonToJson(Lesson instance) => <String, dynamic>{
      'lessonId': instance.lessonId,
      'topicName': instance.topicName,
      'banglaVideoUrl': instance.banglaVideoUrl,
      'hindiVideoUrl': instance.hindiVideoUrl,
      'pdfUrl': instance.pdfUrl,
    };

Quiz _$QuizFromJson(Map<String, dynamic> json) => Quiz(
      lessonId: json['lessonId'] as String,
      question: json['question'] as String,
      choices:
          (json['choices'] as List<dynamic>).map((e) => e as String).toList(),
      correctChoice: (json['correctChoice'] as num).toInt(),
    );

Map<String, dynamic> _$QuizToJson(Quiz instance) => <String, dynamic>{
      'lessonId': instance.lessonId,
      'question': instance.question,
      'choices': instance.choices,
      'correctChoice': instance.correctChoice,
    };
