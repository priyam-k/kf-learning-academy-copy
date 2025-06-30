import 'package:stacked/stacked_annotations.dart';
import 'package:stacked_services/stacked_services.dart';

import '../ui/views/splash/splash_view.dart';
import '../ui/views/login/login_view.dart';
import '../ui/views/sms_login/sms_login_view.dart';
import '../ui/views/phone_login/phone_login_view.dart';

import '../services/firebase_service.dart';
import '../ui/bottom_sheets/notice/notice_sheet.dart';
import '../ui/dialogs/info_alert/info_alert_dialog.dart';
import 'package:kfla/ui/views/dashboard/dashboard_view.dart';
import 'package:kfla/ui/views/lesson_detail/lesson_detail_view.dart';
import 'package:kfla/ui/views/lesson_pdf/lesson_pdf_view.dart';
// @stacked-import

@StackedApp(
  routes: [
    MaterialRoute(page: SplashView),
    MaterialRoute(page: LoginView),
    MaterialRoute(page: SmsLoginView),
    MaterialRoute(page: PhoneLoginView),
    MaterialRoute(page: DashboardView),
    MaterialRoute(page: LessonDetailView),
    MaterialRoute(page: LessonPdfView),
// @stacked-route
  ],
  dependencies: [
    LazySingleton(classType: BottomSheetService),
    LazySingleton(classType: DialogService),
    LazySingleton(classType: NavigationService),
    LazySingleton(classType: FirebaseService),
// @stacked-service
  ],
  logger: StackedLogger(),
  bottomsheets: [
    StackedBottomsheet(classType: NoticeSheet),
    // @stacked-bottom-sheet
  ],
  dialogs: [
    StackedDialog(classType: InfoAlertDialog),
    // @stacked-dialog
  ],
)
class App {}
