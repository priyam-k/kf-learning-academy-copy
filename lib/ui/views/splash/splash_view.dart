import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:flutter/scheduler.dart';

import 'splash_viewmodel.dart';
import '../../common/ui_helpers.dart';

class SplashView extends StackedView<SplashViewModel> {
  const SplashView({super.key});

  @override
  Widget builder(
    BuildContext context,
    SplashViewModel viewModel,
    Widget? child,
  ) {
    return Scaffold(
      body: Stack(
        children: [
          SafeArea(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Expanded(
                  child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          "assets/ss-app-splash-min.png",
                          width: MediaQuery.of(context).size.width * 1,
                        ),
                        verticalSpaceMedium,
                        const Text(
                          "Made with ❤️ by ",
                          style: TextStyle(
                            color: Colors.lightBlue,
                            fontSize: 14,
                          ),
                        ),
                        verticalSpaceSmall,
                        Container(
                          color: Colors.white,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Image.asset(
                              "assets/kf_logo.png",
                              width: MediaQuery.of(context).size.width * 0.4,
                            ),
                          ),
                        ),
                      ]),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  SplashViewModel viewModelBuilder(
    BuildContext context,
  ) =>
      SplashViewModel();

  @override
  void onViewModelReady(SplashViewModel viewModel) => SchedulerBinding.instance
      .addPostFrameCallback((timeStamp) => viewModel.runStartupLogic());
}
