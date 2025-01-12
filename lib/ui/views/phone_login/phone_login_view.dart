import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:firebase_ui_auth/firebase_ui_auth.dart';
import 'phone_login_viewmodel.dart';
import '../../common/ui_helpers.dart';

class PhoneLoginView extends StackedView<PhoneLoginViewModel> {
  const PhoneLoginView({super.key});

  @override
  Widget builder(
    BuildContext context,
    PhoneLoginViewModel viewModel,
    Widget? child,
  ) {
    return PhoneInputScreen(
      actions: [
        SMSCodeRequestedAction((context, action, flowKey, phone) {
          viewModel.switchToSmsLogin(action, flowKey, phone);
        }),
      ],
      headerBuilder: headerIcon(Icons.phone),
      sideBuilder: sideIcon(Icons.phone),
    );
  }

  @override
  PhoneLoginViewModel viewModelBuilder(
    BuildContext context,
  ) =>
      PhoneLoginViewModel();
}
