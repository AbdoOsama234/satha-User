import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:satha_user/features/home/views/user_home_view.dart';

import 'features/onbording/view/onbording_view.dart';
import 'firebase_options.dart';

/// AUTH
import 'features/auth/logic/auth_cubit.dart';
import 'features/auth/logic/auth_state.dart';
import 'features/auth/repository/auth_repository.dart';
import 'features/auth/views/login_view.dart';
import 'features/auth/views/otp_view.dart';

/// EMERGENCY
import 'features/emergency/logic/emergency_cubit.dart';
import 'features/emergency/repository/emergency_repository.dart';

/// ORDERS
import 'features/orders/logic/orders_cubit.dart';

/// ROOT
import 'root/logic/root_cubit.dart';
import 'root/view/root.dart';

void main() async {

  WidgetsFlutterBinding.ensureInitialized();

  await EasyLocalization.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(
    EasyLocalization(
      supportedLocales: const [
        Locale('ar'),
        Locale('en'),
      ],
      path: 'assets/translations',
      fallbackLocale: const Locale('en'),
      startLocale: const Locale('en'),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        /// ROOT
        BlocProvider(
          create: (_) => RootCubit(),
        ),

        /// ORDERS
        BlocProvider(
          create: (_) => OrdersCubit(),
        ),

        /// AUTH
        BlocProvider(
          create: (_) => AuthCubit(AuthRepository())..checkCurrentUser(),
        ),

        /// EMERGENCY
        BlocProvider(
          create: (_) => EmergencyCubit(EmergencyRepository()),
        ),
      ],
      child: MaterialApp(
        title: 'خدمة السطحة',
        debugShowCheckedModeBanner: false,

        /// 🌍 EasyLocalization
        locale: context.locale,
        supportedLocales: context.supportedLocales,
        localizationsDelegates: context.localizationDelegates,

        /// 🎨 Theme
        theme: ThemeData(
          fontFamily: 'Cairo',
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.red.shade900,
            brightness: Brightness.dark,
          ),
          scaffoldBackgroundColor: Colors.black,
        ),

        /// 🧭 Routes
        routes: {
          "/login": (_) => LoginView(),
          "/otp": (_) => OtpView(),
          "/home": (_) => const RootView(),
        },

        /// 🏁 البداية
        home:  AuthGate(),
      ),
    );
  }
}

/// ================= AUTH GATE =================

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, state) {
        if (state is AuthSuccess) {
          return const OnboardingView();
        }

        if (state is AuthLoading) {
          return  Scaffold(
            backgroundColor: Colors.black,
            body: Center(
              child: CircularProgressIndicator(
                color: Colors.redAccent,
              ),
            ),
          );
        }

        return OnboardingView();
      },
    );
  }
}
