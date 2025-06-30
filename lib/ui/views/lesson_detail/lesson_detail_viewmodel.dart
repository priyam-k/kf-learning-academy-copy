import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';
import 'package:video_player/video_player.dart';

import '../../../app/app.locator.dart';
import '../../../app/app.router.dart';
import '../../../models/lesson.dart';

enum VideoLanguage { bangla, hindi }

class LessonDetailViewModel extends BaseViewModel {
  LessonDetailViewModel({required this.lesson});

  final Lesson lesson;
  final _navigationService = locator<NavigationService>();

  bool get hasWorksheet => lesson.pdfUrl.isNotEmpty;

  Future<void> openWorksheet() => _navigationService.navigateToLessonPdfView(
        pdfUrl: lesson.pdfUrl,
        title: lesson.topicName,
      );

  VideoPlayerController? _controller;
  String? loadError;
  VideoLanguage _language = VideoLanguage.bangla;

  VideoPlayerController? get controller => _controller;
  bool get isPlaying => _controller?.value.isPlaying ?? false;
  VideoLanguage get language => _language;

  bool get canToggleLanguage =>
      lesson.banglaVideoUrl.isNotEmpty && lesson.hindiVideoUrl.isNotEmpty;

  Future<void> init() => _loadVideo();

  Future<void> toggleLanguage() {
    _language = _language == VideoLanguage.bangla
        ? VideoLanguage.hindi
        : VideoLanguage.bangla;
    return _loadVideo();
  }

  Future<void> _loadVideo() async {
    final url = _language == VideoLanguage.bangla
        ? lesson.banglaVideoUrl
        : lesson.hindiVideoUrl;

    final fallbackUrl = _language == VideoLanguage.bangla
        ? lesson.hindiVideoUrl
        : lesson.banglaVideoUrl;

    final resolvedUrl = url.isNotEmpty ? url : fallbackUrl;

    if (resolvedUrl.isEmpty) {
      loadError = 'No video available for this lesson.';
      notifyListeners();
      return;
    }

    loadError = null;
    _controller?.removeListener(notifyListeners);
    _controller?.dispose();
    _controller = null;

    try {
      final controller =
          VideoPlayerController.networkUrl(Uri.parse(resolvedUrl));
      await runBusyFuture(controller.initialize());
      controller.addListener(notifyListeners);
      _controller = controller;
      notifyListeners();
    } catch (e) {
      loadError = 'Could not load video. Please try again.';
      notifyListeners();
    }
  }

  void togglePlayback() {
    final controller = _controller;
    if (controller == null) return;
    if (controller.value.isPlaying) {
      controller.pause();
    } else {
      controller.play();
    }
  }

  @override
  void dispose() {
    _controller?.removeListener(notifyListeners);
    _controller?.dispose();
    super.dispose();
  }
}
