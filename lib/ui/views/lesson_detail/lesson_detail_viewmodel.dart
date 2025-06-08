import 'package:stacked/stacked.dart';
import 'package:video_player/video_player.dart';

import '../../../models/lesson.dart';

class LessonDetailViewModel extends BaseViewModel {
  LessonDetailViewModel({required this.lesson});

  final Lesson lesson;

  VideoPlayerController? _controller;
  String? loadError;

  VideoPlayerController? get controller => _controller;
  bool get isPlaying => _controller?.value.isPlaying ?? false;

  Future<void> init() async {
    final url = lesson.banglaVideoUrl.isNotEmpty
        ? lesson.banglaVideoUrl
        : lesson.hindiVideoUrl;

    if (url.isEmpty) {
      loadError = 'No video available for this lesson.';
      notifyListeners();
      return;
    }

    loadError = null;
    try {
      final controller = VideoPlayerController.networkUrl(Uri.parse(url));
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
