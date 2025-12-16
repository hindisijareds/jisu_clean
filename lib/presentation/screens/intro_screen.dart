import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/app_constants.dart';
import 'app_shell.dart';

class IntroScreen extends StatefulWidget {
  static const routeName = '/intro';
  const IntroScreen({super.key});

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  final _controller = PageController();
  int _index = 0;

  final _pages = const [
    _IntroPageData(
      image: 'assets/images/onboarding_1.png',
      title: 'Shop Cleaning Essentials',
      subtitle: 'Find modern tools that make cleaning faster and easier.',
    ),
    _IntroPageData(
      image: 'assets/images/onboarding_2.png',
      title: 'Curated Categories',
      subtitle: 'Browse by category: mops, brushes, wipes, and more.',
    ),
    _IntroPageData(
      image: 'assets/images/onboarding_3.png',
      title: 'Simple Checkout',
      subtitle: 'Add to cart, checkout, and track orders—smooth & clean.',
    ),
  ];

  Future<void> _finish() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(AppConstants.onboardingSeenKey, true);
    if (!mounted) return;
    Navigator.pushReplacementNamed(context, AppShell.routeName);
  }

  void _next() {
    if (_index < _pages.length - 1) {
      _controller.nextPage(duration: const Duration(milliseconds: 280), curve: Curves.easeOut);
    } else {
      _finish();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // top bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Row(
                children: [
                  Image.asset('assets/images/logo.png', height: 28, errorBuilder: (_, __, ___) {
                    return Icon(Icons.cleaning_services_rounded, color: cs.primary);
                  }),
                  const Spacer(),
                  TextButton(
                    onPressed: _finish,
                    child: const Text('Skip'),
                  ),
                ],
              ),
            ),

            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: _pages.length,
                onPageChanged: (i) => setState(() => _index = i),
                itemBuilder: (_, i) => _IntroPage(data: _pages[i]),
              ),
            ),

            // indicators + buttons
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 18),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(_pages.length, (i) {
                      final active = i == _index;
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 220),
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        height: 8,
                        width: active ? 22 : 8,
                        decoration: BoxDecoration(
                          color: active ? cs.primary : cs.outlineVariant,
                          borderRadius: BorderRadius.circular(999),
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: FilledButton(
                      onPressed: _next,
                      child: Text(_index == _pages.length - 1 ? 'Get Started' : 'Next'),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Blue + clean UI. Local JSON products. Provider state.',
                    style: theme.textTheme.bodySmall?.copyWith(color: cs.outline),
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

class _IntroPageData {
  final String image;
  final String title;
  final String subtitle;
  const _IntroPageData({required this.image, required this.title, required this.subtitle});
}

class _IntroPage extends StatelessWidget {
  final _IntroPageData data;
  const _IntroPage({required this.data});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 10, 18, 0),
      child: Column(
        children: [
          const SizedBox(height: 10),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: Container(
                color: cs.surfaceContainerHighest.withOpacity(0.35),
                child: Image.asset(
                  data.image,
                  fit: BoxFit.cover,
                  width: double.infinity,
                  errorBuilder: (_, __, ___) => Center(
                    child: Icon(Icons.image_outlined, size: 48, color: cs.primary),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 18),
          Text(data.title, style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          Text(
            data.subtitle,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(color: cs.outline),
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }
}
