import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:firebase_ui_auth/firebase_ui_auth.dart';
import '../../common/ui_helpers.dart';
import 'sms_login_viewmodel.dart';

class SmsLoginView extends StackedView<SmsLoginViewModel> {
  final Object flowKey;
  final AuthAction? action;

  const SmsLoginView({super.key, required this.flowKey, required this.action});

  @override
  Widget builder(
    BuildContext context,
    SmsLoginViewModel viewModel,
    Widget? child,
  ) {
    return SMSCodeInputScreen(
      actions: [
        AuthStateChangeAction<SignedIn>((context, state) {
          viewModel.switchToDashboard();
        })
      ],
      flowKey: flowKey,
      headerBuilder: headerIcon(Icons.sms_outlined),
      sideBuilder: sideIcon(Icons.sms_outlined),
    );
  }

  @override
  SmsLoginViewModel viewModelBuilder(
    BuildContext context,
  ) =>
      SmsLoginViewModel();
}
