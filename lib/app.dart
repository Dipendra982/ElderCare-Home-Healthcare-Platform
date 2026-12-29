import 'package:elderecare_app/pages/dashboard_page.dart';
import 'package:elderecare_app/pages/guardian_sign_in_page.dart';
import 'package:elderecare_app/pages/guardian_register_page.dart';
import 'package:elderecare_app/pages/onboarding_page.dart';
import 'package:elderecare_app/pages/register_page.dart';
import 'package:elderecare_app/pages/sign_in_page.dart';
import 'package:elderecare_app/pages/splash_page.dart';
import 'package:elderecare_app/theme/theme_data.dart';
import 'package:material_ui/material_ui.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'EldereCare',
      theme: AppTheme.lightTheme,
      home: const SplashPage(),
      routes: {
        '/SignIn': (context) => const SignInPage(),
        '/splash': (context) => const SplashPage(),
        '/onboarding': (context) => const OnboardingPage(),
        '/login': (context) => const SignInPage(),
        '/register': (context) => const RegisterPage(),
        '/dashboard': (context) => const DashboardPage(),
        '/guardian-register': (context) => const GuardianRegisterPage(),
        '/guardian-signin': (context) => const GuardianSignInPage(),
      },
    );
  }
}
