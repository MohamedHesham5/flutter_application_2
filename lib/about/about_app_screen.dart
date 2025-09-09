import 'package:flutter/material.dart';

class AboutAppScreen extends StatelessWidget {
  const AboutAppScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeColor = Colors.red.shade700; // اللون الرئيسي للتطبيق
    final cardBgColor = Colors.red.shade50; // لون خلفية الكروت
    final backgroundColor = Colors.grey.shade100; // لون خلفية الصفحة

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: const Text(
          'About App',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: themeColor,
        centerTitle: true,
        elevation: 2,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Header with Shopping Icon
          Center(
            child: Column(
              children: [
                CircleAvatar(
                  radius: 50,
                  backgroundColor: themeColor.withAlpha(180),
                  child: const Icon(
                    Icons.shopping_bag,
                    size: 50,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Welcome to EasyShop!',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: themeColor,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                const Text(
                  'Your one-stop app to explore products, categories, and best-selling items. '
                  'Powered by real-time API data for a seamless shopping experience.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, color: Colors.black87),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Features Section
          Text(
            'App Features',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: themeColor,
            ),
          ),
          const SizedBox(height: 12),

          _featureCard(
            icon: Icons.category,
            title: 'Explore Categories',
            description:
                'Browse multiple product categories and find what you need easily.',
            cardBgColor: cardBgColor,
            iconColor: themeColor,
            titleColor: themeColor,
          ),
          _featureCard(
            icon: Icons.star,
            title: 'Best Selling',
            description:
                'Check out top-selling products and trending items daily.',
            cardBgColor: cardBgColor,
            iconColor: themeColor,
            titleColor: themeColor,
          ),
          _featureCard(
            icon: Icons.search,
            title: 'Smart Search',
            description:
                'Search for products quickly with real-time suggestions.',
            cardBgColor: cardBgColor,
            iconColor: themeColor,
            titleColor: themeColor,
          ),
          _featureCard(
            icon: Icons.notifications,
            title: 'Notifications',
            description: 'Get notified about new arrivals and exclusive deals.',
            cardBgColor: cardBgColor,
            iconColor: themeColor,
            titleColor: themeColor,
          ),

          const SizedBox(height: 24),
          // Footer
          Center(
            child: Column(
              children: const [
                Text(
                  'EasyShop © 2025',
                  style: TextStyle(color: Colors.grey, fontSize: 14),
                ),
                SizedBox(height: 8),
                Text(
                  'Made with ❤️ by our amazing dev team',
                  style: TextStyle(color: Colors.grey, fontSize: 14),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Helper method for feature cards
  Widget _featureCard({
    required IconData icon,
    required String title,
    required String description,
    required Color cardBgColor,
    required Color iconColor,
    required Color titleColor,
  }) {
    return Card(
      color: cardBgColor,
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            CircleAvatar(
              radius: 28,
              backgroundColor: Colors.white,
              child: Icon(icon, color: iconColor, size: 28),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: titleColor,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    description,
                    style: const TextStyle(fontSize: 14, color: Colors.black87),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
