import 'package:stacked/stacked.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../app/app.logger.dart';
import '../models/lesson.dart';
import '../models/student.dart';

class FirebaseService with ListenableServiceMixin {
  final List<Lesson> _appLessons = [];

  final logger = getLogger('FirebaseService');

  List<Lesson> get lessons => _appLessons;
  get _appLessonsRef => FirebaseFirestore.instance.collection('lessons');

  FirebaseService() {
    listenToReactiveValues([
      _appLessons,
    ]);
  }

  Future<void> refreshLessons() async {
    try {
      final querySnapshot = await _appLessonsRef.get();
      _appLessons.clear();
      for (var docSnapshot in querySnapshot.docs) {
        _appLessons.add(Lesson.fromJson(docSnapshot.data()));
      }
      notifyListeners();
    } catch (e) {
      logger.e('Failed to refresh lessons: $e');
      rethrow;
    }
  }
}
