import 'package:flutter/material.dart';
import 'login_screen.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Color mainRed = Colors.red.shade700;

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Icon header instead of image
              CircleAvatar(
                radius: 80,
                backgroundColor: mainRed,
                child: const Icon(
                  Icons.shopping_bag_rounded,
                  color: Colors.white,
                  size: 80,
                ),
              ),
              const SizedBox(height: 30),

              // Title
              FadeInUp(
                duration: const Duration(milliseconds: 500),
                child: Text(
                  'Welcome to EasyShop!',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: mainRed,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 12),

              // Subtitle
              FadeInUp(
                duration: const Duration(milliseconds: 700),
                child: Text(
                  'Discover products, browse categories, and enjoy smooth shopping experience.',
                  style: TextStyle(fontSize: 16, color: Colors.grey.shade700),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 40),

              // Start Button
              FadeInUp(
                duration: const Duration(milliseconds: 900),
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const LoginScreen()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: mainRed,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 50,
                      vertical: 16,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    elevation: 5,
                  ),
                  child: const Text(
                    'Get Started',
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
              ),
              const SizedBox(height: 30),

              // Extra option
              FadeInUp(
                duration: const Duration(milliseconds: 1100),
                child: TextButton.icon(
                  onPressed: () {
                    // مثلا هنا ممكن تحط زر لفتح صفحة Help أو FAQ
                  },
                  icon: const Icon(Icons.help_outline, color: Colors.red),
                  label: const Text(
                    'Need help?',
                    style: TextStyle(color: Colors.red),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class FadeInUp extends StatelessWidget {
  final Widget child;
  final Duration duration;

  const FadeInUp({super.key, required this.child, required this.duration});

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(opacity: 1.0, duration: duration, child: child);
  }
}
