import 'package:firebase_auth/firebase_auth.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';
import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:firebase_core/firebase_core.dart';
import '../../../firebase_options.dart';
import '../../../app/app.locator.dart';
import '../../../app/app.router.dart';

class SplashViewModel extends BaseViewModel {
  final NavigationService _navigationService = locator.get<NavigationService>();
  Future runStartupLogic() async {
    await Future.delayed(const Duration(seconds: 1));
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    await FirebaseAppCheck.instance.activate(
      androidProvider: AndroidProvider.debug,
    );

    if (FirebaseAuth.instance.currentUser == null) {
      _navigationService.replaceWithLoginView();
    } else {
      _navigationService.replaceWithDashboardView();
    }
  }
}
