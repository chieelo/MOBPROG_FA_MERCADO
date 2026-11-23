import 'package:flutter/material.dart';
import 'home_screen.dart';

class OpeningScreen extends StatelessWidget {
  const OpeningScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: isDark
                ? const [
                    Color(0xFF25243A),
                    Color(0xFF40365F),
                    Color(0xFF171729),
                  ]
                : const [
                    Color(0xFFF0EEFF),
                    Color(0xFFDCD5FF),
                    Color(0xFFB9A9F5),
                  ],
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),

              Image.asset(
                isDark
                    ? 'assets/charot_logoDark.png'
                    : 'assets/charot_logoLight.png',
                width: 170,
                height: 170,
                fit: BoxFit.contain,
              ),

              const SizedBox(height: 20),

              Text(
                'CHAROT',
                style: TextStyle(
                  color: colors.onSurface,
                  fontSize: 38,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 5,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                'Look into your fate a little brighter.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: colors.onSurface.withValues(alpha: 0.7),
                  fontSize: 14,
                ),
              ),

              const Spacer(),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 35),
                child: SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const HomeScreen(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: colors.primary,
                      foregroundColor: colors.onPrimary,
                      elevation: 5,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: const Text(
                      'Open Sesame',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 55),
            ],
          ),
        ),
      ),
    );
  }
}
