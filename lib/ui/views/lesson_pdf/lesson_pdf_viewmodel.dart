import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:stacked/stacked.dart';

class LessonPdfViewModel extends BaseViewModel {
  LessonPdfViewModel({required this.pdfUrl, required this.title});

  final String pdfUrl;
  final String title;

  Uint8List? pdfBytes;
  String? loadError;

  Future<void> init() async {
    loadError = null;
    try {
      await runBusyFuture(_fetchBytes());
    } catch (e) {
      loadError = 'Could not load worksheet. Please try again.';
      notifyListeners();
    }
  }

  Future<void> _fetchBytes() async {
    final client = HttpClient();
    try {
      final request = await client.getUrl(Uri.parse(pdfUrl));
      final response = await request.close();
      pdfBytes = await consolidateHttpClientResponseBytes(response);
    } finally {
      client.close();
    }
  }
}
