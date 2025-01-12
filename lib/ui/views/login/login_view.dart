import 'package:firebase_ui_auth/firebase_ui_auth.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

import '../../common/ui_helpers.dart';

import 'login_viewmodel.dart';

class LoginView extends StackedView<LoginViewModel> {
  const LoginView({super.key});

  @override
  Widget builder(
    BuildContext context,
    LoginViewModel viewModel,
    Widget? child,
  ) {
    return SignInScreen(
      headerBuilder: (context, constraints, shrinkOffset) {
        return Padding(
          padding: standardPadding,
          child: AspectRatio(
            aspectRatio: 1,
            child: Image.asset('assets/kf_logo.png'),
          ),
        );
      },
      subtitleBuilder: (context, action) {
        return const Padding(
            padding: standardPadding,
            child: Text('Welcome to Swastho Shongini, please sign in!'));
      },
      actions: [
        VerifyPhoneAction((context, _) {
          viewModel.switchToPhoneLoginView();
        }),
        AuthStateChangeAction<SignedIn>(
          (context, _) => viewModel.switchToDashboard(),
        )
      ],
    );
  }

  @override
  LoginViewModel viewModelBuilder(
    BuildContext context,
  ) =>
      LoginViewModel();
}
