import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

import '../../../models/lesson.dart';
import 'dashboard_viewmodel.dart';

class DashboardView extends StackedView<DashboardViewModel> {
  const DashboardView({Key? key}) : super(key: key);

  @override
  Widget builder(
    BuildContext context,
    DashboardViewModel viewModel,
    Widget? child,
  ) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25.0),
          child: _body(context, viewModel),
        ),
      ),
    );
  }

  Widget _body(BuildContext context, DashboardViewModel viewModel) {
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
              onPressed: viewModel.onRefresh,
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    if (viewModel.lessons.isEmpty) {
      return const Center(child: Text('No lessons available yet'));
    }

    return RefreshIndicator(
      onRefresh: viewModel.onRefresh,
      child: ListView.builder(
        itemCount: viewModel.lessons.length,
        itemBuilder: (context, index) {
          final Lesson lesson = viewModel.lessons[index];
          return ListTile(
            title: Text(lesson.topicName),
            onTap: () => viewModel.openLesson(lesson),
          );
        },
      ),
    );
  }

  @override
  void onViewModelReady(DashboardViewModel viewModel) => viewModel.init();

  @override
  DashboardViewModel viewModelBuilder(
    BuildContext context,
  ) =>
      DashboardViewModel();
}
