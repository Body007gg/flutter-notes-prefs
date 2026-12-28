import 'package:flutter/material.dart';
import 'package:flutterhomework3notes/data/data.local/pref.dart';
import 'package:flutterhomework3notes/router/auto_router.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final pref = Pref();
  await pref.init();
  runApp(MyApp(appRouter: AppRouter(onboardingSeen: pref.getOnboarding())));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.appRouter});

  final AppRouter appRouter;

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: appRouter.config(),
    );
  }
}
