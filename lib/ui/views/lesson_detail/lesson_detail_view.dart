import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

import '../../../models/lesson.dart';
import 'lesson_detail_viewmodel.dart';

class LessonDetailView extends StackedView<LessonDetailViewModel> {
  const LessonDetailView({required this.lesson, Key? key}) : super(key: key);

  final Lesson lesson;

  @override
  Widget builder(
    BuildContext context,
    LessonDetailViewModel viewModel,
    Widget? child,
  ) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(title: Text(viewModel.lesson.topicName)),
      body: const Center(child: Text('Video coming soon')),
    );
  }

  @override
  LessonDetailViewModel viewModelBuilder(
    BuildContext context,
  ) =>
      LessonDetailViewModel(lesson: lesson);
}
