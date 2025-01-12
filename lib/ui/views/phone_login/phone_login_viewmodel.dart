import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';

import '../../../app/app.locator.dart';
import '../../../app/app.router.dart';

class PhoneLoginViewModel extends BaseViewModel {
  final NavigationService _navigationService = locator.get<NavigationService>();

  void switchToSmsLogin(action, flowKey, phone) {
    _navigationService.replaceWithSmsLoginView(
        action: action, flowKey: flowKey);
  }
}
