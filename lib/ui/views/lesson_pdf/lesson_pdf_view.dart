import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:stacked/stacked.dart';

import 'lesson_pdf_viewmodel.dart';

class LessonPdfView extends StackedView<LessonPdfViewModel> {
  const LessonPdfView({required this.pdfUrl, required this.title, Key? key})
      : super(key: key);

  final String pdfUrl;
  final String title;

  @override
  Widget builder(
    BuildContext context,
    LessonPdfViewModel viewModel,
    Widget? child,
  ) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(title: Text(viewModel.title)),
      body: _body(viewModel),
    );
  }

  Widget _body(LessonPdfViewModel viewModel) {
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

    final bytes = viewModel.pdfBytes;
    if (bytes == null) return const SizedBox.shrink();

    return PDFView(pdfData: bytes);
  }

  @override
  void onViewModelReady(LessonPdfViewModel viewModel) => viewModel.init();

  @override
  LessonPdfViewModel viewModelBuilder(BuildContext context) =>
      LessonPdfViewModel(pdfUrl: pdfUrl, title: title);
}
