import 'package:go_router/go_router.dart';
import 'package:hello_flutter/pages/custom_bottom_sheet_page.dart';
import 'package:hello_flutter/pages/custom_email_sender_page.dart';
import 'package:hello_flutter/pages/custom_rscreen_page.dart';
import 'package:hello_flutter/pages/my_home_page.dart';

final routerConfig = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const MyHomePage()
    ),
    GoRoute(
      path: '/bottomSheet',
      builder: (_, __) => const CustomBottomSheetPage()
    ),
    GoRoute(
      path: '/emailSender',
      builder: (_, __) => const CustomEmailSenderPage()
    ),
    GoRoute(
        path: '/rsceen',
        builder: (_, __) => const CustomRscreenPage()
    )
  ]
);