import 'package:stacked/stacked.dart';

import '../../../app/app.locator.dart';
import '../../../models/lesson.dart';
import '../../../services/firebase_service.dart';

class DashboardViewModel extends BaseViewModel {
  final _firebase = locator<FirebaseService>();

  String? error;

  List<Lesson> get lessons => _firebase.lessons;

  Future<void> init() => _load();

  Future<void> onRefresh() => _load();

  Future<void> _load() async {
    error = null;
    try {
      await runBusyFuture(_firebase.refreshLessons());
    } catch (e) {
      error = 'Could not load lessons. Please try again.';
      notifyListeners();
    }
  }
}
