import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';

import '../../../app/app.locator.dart';
import '../../../app/app.router.dart';
import '../../../models/lesson.dart';
import '../../../services/firebase_service.dart';

class DashboardViewModel extends BaseViewModel {
  final _firebase = locator<FirebaseService>();
  final _navigationService = locator<NavigationService>();

  String? loadError;

  List<Lesson> get lessons => _firebase.lessons;

  Future<void> init() => _load();

  Future<void> onRefresh() => _load();

  Future<void> openLesson(Lesson lesson) =>
      _navigationService.navigateToLessonDetailView(lesson: lesson);

  Future<void> _load() async {
    loadError = null;
    try {
      await runBusyFuture(_firebase.refreshLessons());
    } catch (e) {
      loadError = 'Could not load lessons. Please try again.';
      notifyListeners();
    }
  }
}
