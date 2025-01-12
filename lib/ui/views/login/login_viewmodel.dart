import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';

import '../../../app/app.locator.dart';
import '../../../app/app.router.dart';

class LoginViewModel extends BaseViewModel {
  final NavigationService _navigationService = locator.get<NavigationService>();

  void switchToDashboard() {
    _navigationService.replaceWithDashboardView();
  }

  void switchToPhoneLoginView() {
    _navigationService.navigateToPhoneLoginView();
  }
}
