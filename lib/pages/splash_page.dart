
import 'dart:async';

import 'package:material_ui/material_ui.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  Timer? _timer;

  // go to onboarding after delay
  @override
  void initState() {
    super.initState();
    _timer = Timer(Duration(seconds: 3), () {
      if (!mounted) return;
      Navigator.pushReplacementNamed(context, '/onboarding');
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffF7F9FC),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // app icon / logo
                Container(
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.teal,
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Icon(
                    Icons.health_and_safety,
                    size: 64,
                    color: Colors.white,
                  ),
                ),

                SizedBox(height: 16),

                // app name
                Text(
                  'ElderCare',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Color(0xff102A27),
                  ),
                ),

                SizedBox(height: 8),

                // tagline
                Text(
                  'Care, reminders & family support in one place',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.blueGrey,
                  ),
                ),

                SizedBox(height: 28),

                CircularProgressIndicator(
                  color: Colors.teal,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
