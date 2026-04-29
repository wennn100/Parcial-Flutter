import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'screens/posts_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );
  runApp(const GossipGirlApp());
}

class GossipGirlApp extends StatelessWidget {
  const GossipGirlApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'XOXO — Gossip Girl',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFD4AF37),
          secondary: Color(0xFF8B1A1A),
          surface: Color(0xFF0A0A0F),
          onSurface: Color(0xFFF5ECD7),
        ),
        scaffoldBackgroundColor: const Color(0xFF0A0A0F),
        fontFamily: 'serif',
      ),
      home: const PostsScreen(),
    );
  }
}
