import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:video_player/video_player.dart';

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
      appBar: AppBar(
        title: Text(viewModel.lesson.topicName),
        actions: [
          if (viewModel.hasWorksheet)
            IconButton(
              icon: const Icon(Icons.description_outlined),
              tooltip: 'Worksheet',
              onPressed: viewModel.openWorksheet,
            ),
          if (viewModel.canToggleLanguage)
            TextButton(
              onPressed: viewModel.isBusy ? null : viewModel.toggleLanguage,
              child: Text(
                viewModel.language == VideoLanguage.bangla ? 'বাংলা' : 'हिन्दी',
              ),
            ),
        ],
      ),
      body: _body(viewModel),
      floatingActionButton: viewModel.controller != null
          ? FloatingActionButton(
              onPressed: viewModel.togglePlayback,
              child: Icon(
                viewModel.isPlaying ? Icons.pause : Icons.play_arrow,
              ),
            )
          : null,
    );
  }

  Widget _body(LessonDetailViewModel viewModel) {
    if (viewModel.isBusy) {
      return const Center(child: CircularProgressIndicator());
    }

    if (viewModel.loadError != null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(viewModel.loadError!, textAlign: TextAlign.center),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: viewModel.init,
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    final controller = viewModel.controller;
    if (controller == null) {
      return const SizedBox.shrink();
    }

    return Center(
      child: AspectRatio(
        aspectRatio: controller.value.aspectRatio,
        child: VideoPlayer(controller),
      ),
    );
  }

  @override
  void onViewModelReady(LessonDetailViewModel viewModel) => viewModel.init();

  @override
  LessonDetailViewModel viewModelBuilder(
    BuildContext context,
  ) =>
      LessonDetailViewModel(lesson: lesson);
}
