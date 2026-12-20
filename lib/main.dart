import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'state/wallet_state.dart';
import 'theme/app_theme.dart';
import 'screens/login_screen.dart';

void main() {
  runApp(const SafiWalletDemoApp());
}

class SafiWalletDemoApp extends StatefulWidget {
  const SafiWalletDemoApp({super.key});

  @override
  State<SafiWalletDemoApp> createState() => _SafiWalletDemoAppState();
}

class _SafiWalletDemoAppState extends State<SafiWalletDemoApp> {
  final WalletController _controller = WalletController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return WalletScope(
      controller: _controller,
      child: MaterialApp(
        title: 'صافي — محفظة رقمية تجريبية',
        debugShowCheckedModeBanner: false,
        locale: const Locale('ar'),
        supportedLocales: const [Locale('ar'), Locale('en')],
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        theme: AppTheme.lightTheme.copyWith(
          textTheme: AppTheme.lightTheme.textTheme.apply(
            fontFamilyFallback: const ['Noto Sans Arabic', 'Tahoma', 'Arial'],
          ),
        ),
        builder: (context, child) => Directionality(
          textDirection: TextDirection.rtl,
          child: child ?? const SizedBox.shrink(),
        ),
        home: const LoginScreen(),
      ),
    );
  }
}
