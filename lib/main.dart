import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import './app.dart';
import 'core/l10n/locale_override_service.dart';
import 'features/settings/services/notification_preference_service.dart';
import 'features/subscription/services/purchase_service.dart';

// Must be a top-level function, outside any class
@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  // Background/killed-state messages are displayed automatically by the OS
  // if the FCM payload contains a `notification` object.
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await FirebaseAnalytics.instance.setAnalyticsCollectionEnabled(true);

  // Cold-start : notification tappée quand l'app était tuée
  final initialMessage = await FirebaseMessaging.instance.getInitialMessage();
  if (initialMessage != null) {
    debugPrint('[FCM] cold-start from notification: ${initialMessage.notification?.title}');
  }

  // Register background handler before the app starts
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  // Request notification permission (Android 13+, iOS) — sauf si l'utilisateur les a désactivées
  if (await NotificationPreferenceService().isEnabled()) {
    await FirebaseMessaging.instance.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );
  }

  // Manual language choice from settings (null = follow the device language)
  await LocaleOverrideService.init();

  await PurchaseService.configure();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  MobileAds.instance.initialize();
  runApp(const AnecdoteApp());
}
