import 'dart:async';
import 'package:flutter/material.dart';
import 'package:frovo/commons/components/button/app/views/solid_button_widget.dart';
import 'package:frovo/commons/constants/app_images.dart';
import 'package:go_router/go_router.dart';

class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  Timer? _autoScrollTimer;

  final List<OnboardingData> _onboardingPages = [
    OnboardingData(
      title: 'Fingertips',
      subtitle: 'Fast & Nearby',
      description:
          'Order from the nearest Zippy machine and grab your favorite treats in seconds.',
      image: AppImages.vendingProduct,
    ),
    OnboardingData(
      title: 'Delivers.',
      subtitle: 'Smart & Easy',
      description:
          'Cashless payments, instant pickup, and real-time availability—all in one app.',
      image: AppImages.vendingMachineOnWellcome,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _startAutoScroll();
  }

  void _startAutoScroll() {
    _autoScrollTimer = Timer.periodic(const Duration(seconds: 3), (timer) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    });
  }

  void _stopAutoScroll() {
    _autoScrollTimer?.cancel();
  }

  void _restartAutoScroll() {
    _stopAutoScroll();
    _startAutoScroll();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFE234),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index % _onboardingPages.length;
                  });
                  // Restart auto-scroll when user manually changes page
                  _restartAutoScroll();
                },
                itemBuilder: (context, index) {
                  return _buildOnboardingPage(
                      _onboardingPages[index % _onboardingPages.length]);
                },
              ),
            ),
            _buildBottomSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildOnboardingPage(OnboardingData data) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        children: [
          const Spacer(),

          // Box with title and image
          Container(
            height: 300,
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFFFE9934),
                  Color(0xFFFE9934),
                ],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Stack(
              children: [
                // Title positioned at top left of the box
                Positioned(
                  top: 24,
                  left: 24,
                  child: Text(
                    data.title,
                    style: const TextStyle(
                      fontFamily: 'Archivo Black',
                      fontSize: 38,
                      fontWeight: FontWeight.bold,
                      height: 50 / 38,
                      letterSpacing: 0,
                      color: Colors.white,
                    ),
                  ),
                ),
                // QR code or additional icon for second screen
                if (data.title == 'Delivers.')
                  const Positioned(
                    top: 24,
                    right: 24,
                    child: Icon(
                      Icons.qr_code,
                      size: 40,
                      color: Colors.white,
                    ),
                  ),
                // Image at bottom of the box
                Positioned(
                  bottom: -45,
                  left: 0,
                  right: 0,
                  child: ClipRRect(
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(20),
                      bottomRight: Radius.circular(20),
                    ),
                    child: Image.asset(
                      data.image,
                      height: 150,
                      width: double.infinity,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const Spacer(),

          // Bottom text section
          Text(
            data.subtitle,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),

          const SizedBox(height: 16),

          Text(
            data.description,
            style: const TextStyle(
              fontSize: 16,
              color: Colors.white,
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildBottomSection() {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        children: [
          // Page indicators
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              _onboardingPages.length,
              (index) => Container(
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: _currentPage == index ? 24 : 8,
                height: 8,
                decoration: BoxDecoration(
                  color: _currentPage == index
                      ? Colors.white
                      : Colors.white.withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
          ),

          const SizedBox(height: 32),

          // Get Started Button
          SizedBox(
            width: double.infinity,
            child: SolidButtonWidget(
              label: 'Get Started',
              onPressed: () {
                _stopAutoScroll(); // Stop auto-scroll when user interacts
                if (_currentPage < _onboardingPages.length - 1) {
                  _pageController.nextPage(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                } else {
                  context.go('/signup');
                }
              },
              backgroundColor: Colors.white,
              labelColor: const Color(0xFFFE9934),
            ),
          ),

          const SizedBox(height: 32),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _autoScrollTimer?.cancel();
    _pageController.dispose();
    super.dispose();
  }
}

class OnboardingData {
  final String title;
  final String subtitle;
  final String description;
  final String image;

  OnboardingData({
    required this.title,
    required this.subtitle,
    required this.description,
    required this.image,
  });
}
