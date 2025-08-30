import 'package:astroyoni/views/history/history_screen.dart';
import 'package:astroyoni/views/home_screen.dart';
import 'package:astroyoni/views/intro_screen.dart';
import 'package:astroyoni/views/main/main_screen.dart';
import 'package:astroyoni/views/main/splash_screen.dart';
import 'package:astroyoni/views/mobile_input_screen.dart';
import 'package:astroyoni/views/otp_screen.dart';
import 'package:astroyoni/views/requested/request_screen.dart';
import 'package:get/get.dart';

final appRoutes = [
  GetPage(name: '/intro', page: () => const IntroScreen()),
  GetPage(name: '/splash', page: () => const SplashScreen()),
  GetPage(name: '/mobile', page: () => const MobileInputScreen()),
  GetPage(name: '/otp', page: () => OtpScreen()),
  GetPage(name: '/home', page: () => HomeScreen()),
  GetPage(name: '/main', page: () => MainScreen()),
  GetPage(name: '/requested', page: () => const RequestScreen()), 
  GetPage(name: '/history', page: ()=> const HistoryScreen())
];
