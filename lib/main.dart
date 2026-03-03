import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) => const MaterialApp(home: PushPocPage());
}

class PushPocPage extends StatefulWidget {
  const PushPocPage({super.key});
  @override
  State<PushPocPage> createState() => _PushPocPageState();
}

class _PushPocPageState extends State<PushPocPage> {
  String status = 'Not requested';
  String token = '';

  Future<void> enablePush() async {
    if (!kIsWeb) {
      setState(() => status = 'This test is for Flutter Web.');
      return;
    }

    final settings = await FirebaseMessaging.instance.requestPermission();
    setState(() => status = 'Permission: ${settings.authorizationStatus}');

    const vapidKey =
        'BH9jQtWmWiZ4T8DD6c2HdFF82gPvnqT4obadK2gBaFw37cQhXQI6AaalJeAgLfimvIaREen1sFW5sAh_xVrSjiY'; // <-- энд VAPID key

    final t = await FirebaseMessaging.instance.getToken(vapidKey: vapidKey);
    setState(() => token = t ?? '(token is null)');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('iPhone PWA Push PoC')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ElevatedButton(
              onPressed: enablePush,
              child: const Text('Enable Notifications'),
            ),
            const SizedBox(height: 12),
            Text('Status: $status'),
            const SizedBox(height: 12),
            const Text('Token:'),
            SelectableText(token),
            const SizedBox(height: 12),
            const Text(
              'On iPhone: open as PWA (Add to Home Screen), then press the button.',
            ),
          ],
        ),
      ),
    );
  }
}
