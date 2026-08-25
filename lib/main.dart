import 'package:evently2/l10n/app_localizations.dart';
import 'package:evently2/features/providers/auth_provider.dart';
import 'package:evently2/features/providers/events_provider.dart';
import 'package:evently2/features/providers/lang_provider.dart';
import 'package:evently2/features/providers/theme_provider.dart';
import 'package:evently2/features/ui/add_event/screens/add_event_screen.dart';
import 'package:evently2/features/ui/auth/screens/login_screen.dart';
import 'package:evently2/features/ui/auth/screens/register_screen.dart';
import 'package:evently2/features/ui/event_details/screens/event_details_screen.dart';
import 'package:evently2/features/ui/main_layout/main_layout_screen.dart';
import 'package:evently2/features/ui/onboarding/onboarding_screen.dart';
import 'package:evently2/features/ui/splash/splash_screen.dart';
import 'package:evently2/core/utils/app_routes.dart';
import 'package:evently2/core/utils/app_theme.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider<ThemeProvider>(create: (_) => ThemeProvider()),
        ChangeNotifierProvider<LangProvider>(create: (_) => LangProvider()),
        ChangeNotifierProvider<AuthProvider>(create: (_) => AuthProvider()),
        ChangeNotifierProxyProvider<AuthProvider, EventsProvider>(
          create: (_) => EventsProvider(),
          update: (_, auth, events) {
            final provider = events ?? EventsProvider();
            provider.syncWithUser(auth.currentUser?.id);
            return provider;
          },
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    final languageProvider = context.watch<LangProvider>();
    return MaterialApp(
      title: 'Evently',
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: languageProvider.locale,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeProvider.selectedThemeMode,
      initialRoute: AppRoutes.splash,
      routes: {
        AppRoutes.splash: (_) => const SplashScreen(),
        AppRoutes.onboarding: (_) => const OnboardingScreen(),
        AppRoutes.authGate: (_) => const AuthGate(),
        AppRoutes.mainLayout: (_) => const MainLayoutScreen(),
        AppRoutes.addEvent: (_) => const AddEventScreen(),
        AppRoutes.register: (_) => const RegisterScreen(),
        AppRoutes.login: (_) => const LoginScreen(),
        AppRoutes.eventDetails: (_) => const EventDetailsScreen(),
      },
    );
  }
}

class AuthGate extends StatefulWidget {
  const AuthGate({super.key});

  @override
  State<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<AuthGate> {
  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    if (auth.isResolvingSession) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (!auth.isLoggedIn) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        final navigator = Navigator.of(context);
        if (navigator.canPop()) navigator.popUntil((route) => route.isFirst);
      });
      return const LoginScreen();
    }

    return const MainLayoutScreen();
  }
}
