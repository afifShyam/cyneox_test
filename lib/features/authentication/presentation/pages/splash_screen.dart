import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:cyneox_test/core/config/route/route.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final PageController _controller = PageController();
  int _currentIndex = 0;

  static const int _numPages = 4;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onSkip() {
    _controller.animateToPage(
      _numPages - 1,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
  }

  void _onNext() {
    if (_currentIndex < _numPages - 1) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
    }
  }

  void _onGetStarted() {
    // 👇 Use your RouteInfo + GoRouter
    context.go(RouteInfo.login);
  }

  Widget _buildPage({
    required String title,
    required String subtitle,
    required IconData icon,
    required String coloredTitle,
    Color? background,
    bool isLastPage = false,
  }) {
    return Container(
      color: Color(0xFF141417),
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 40),
            Container(
              height: 240,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: .12),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 140, color: Colors.white),
            ),
            const SizedBox(height: 40),
            Text.rich(
              TextSpan(
                text: coloredTitle,
                children: [
                  TextSpan(
                    text: title,
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ],
                style: const TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.w700,
                  fontSize: 26,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white70,
                height: 1.4,
              ),
            ),
            if (isLastPage) ...[
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _onGetStarted,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 50,
                    vertical: 10,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  backgroundColor: Colors.red,
                ),
                child: const Text(
                  'Get Started!',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildDots() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(_numPages, (i) {
        final bool active = i == _currentIndex;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          margin: const EdgeInsets.symmetric(horizontal: 6),
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            color: active ? Colors.red : Colors.white54,
            borderRadius: BorderRadius.circular(20),
          ),
        );
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    final backgrounds = [
      Colors.indigo,
      Colors.deepPurple,
      Colors.teal,
      Colors.indigoAccent,
    ];

    return Scaffold(
      // backgroundColor: backgrounds[_currentIndex],
      body: SafeArea(
        child: Stack(
          children: [
            PageView(
              controller: _controller,
              onPageChanged: (index) => setState(() => _currentIndex = index),
              children: [
                _buildPage(
                  coloredTitle: 'Cyneox',
                  title: ' Test 4 You',
                  subtitle: 'Hello & Welcome to the test, good luck!',
                  icon: Icons.explore_rounded,
                  background: backgrounds[0],
                ),
                _buildPage(
                  coloredTitle: 'Hassle-Free ',
                  title: 'Application',
                  subtitle: 'Quick & easy application, lorem ipsum',
                  icon: Icons.lock_rounded,
                  background: backgrounds[1],
                ),
                _buildPage(
                  coloredTitle: 'Fanstatic',
                  title: ' Review',
                  subtitle:
                      '5-star customer rating, experience service like no other',
                  icon: Icons.group_rounded,
                  background: backgrounds[2],
                ),
                _buildPage(
                  coloredTitle: 'The Cyneox ',
                  title: 'Magic',
                  subtitle:
                      'We Transforms concepts into platforms which is vividly display your stories',
                  icon: Icons.rocket_launch_rounded,
                  background: backgrounds[3],
                  isLastPage: true,
                ),
              ],
            ),

            Positioned(
              left: 0,
              right: 0,
              bottom: 28,
              child: Center(child: _buildDots()),
            ),
          ],
        ),
      ),
    );
  }
}
