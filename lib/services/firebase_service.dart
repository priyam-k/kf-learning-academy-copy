import 'package:stacked/stacked.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../app/app.logger.dart';
import '../models/lesson.dart';
import '../models/student.dart';

class FirebaseService with ListenableServiceMixin {
  final List<Lesson> _appLessons = [];

  final logger = getLogger('FirebaseService');

  get lessons => _appLessons;
  get _appLessonsRef => FirebaseFirestore.instance.collection('lessons');

  FirebaseService() {
    listenToReactiveValues([
      _appLessons,
    ]);
  }

  refreshLessons() async {
    _appLessons.clear();
    await _appLessonsRef.get().then((querySnapshot) {
      for (var docSnapshot in querySnapshot.docs) {
        Lesson lesson = Lesson.fromJson(docSnapshot.data());
        _appLessons.add(lesson);
      }
    });
  }
}
