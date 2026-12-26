import 'package:flutter/material.dart';
import '../../../core/widgets/marabu_bridge_logo.dart';
import '../domain/onboarding_page_data.dart';
import 'onboarding_illustration.dart';

/// Four-screen cultural onboarding flow with smooth parallax,
/// color-morphing background, and custom page transitions.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({
    super.key,
    required this.onFinished,
  });

  final VoidCallback onFinished;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late final PageController _pageController;
  int _currentIndex = 0;
  double _currentPage = 0.0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController()
      ..addListener(() {
        if (!mounted) return;
        setState(() {
          _currentPage = _pageController.page ?? _currentIndex.toDouble();
        });
      });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _goToNext() {
    if (_currentIndex < kOnboardingPages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeOutCubic,
      );
    } else {
      widget.onFinished();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final activePage = kOnboardingPages[_currentIndex];
    final isLast = _currentIndex == kOnboardingPages.length - 1;

    return Scaffold(
      body: AnimatedContainer(
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeOutCubic,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              activePage.primaryColor.withValues(alpha: 0.10),
              theme.scaffoldBackgroundColor,
              theme.scaffoldBackgroundColor,
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Top bar with cultural logo + Skip action
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 14, 12, 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Hero(
                      tag: 'marabubridge-logo',
                      child: Material(
                        color: Colors.transparent,
                        child: MarabuBridgeLogo(size: 38),
                      ),
                    ),
                    AnimatedOpacity(
                      opacity: isLast ? 0.0 : 1.0,
                      duration: const Duration(milliseconds: 220),
                      child: TextButton(
                        onPressed: isLast ? null : widget.onFinished,
                        child: const Text('Skip'),
                      ),
                    ),
                  ],
                ),
              ),

              // Swipeable 4-page cultural onboarding carousel
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  physics: const BouncingScrollPhysics(),
                  itemCount: kOnboardingPages.length,
                  onPageChanged: (index) {
                    setState(() => _currentIndex = index);
                  },
                  itemBuilder: (context, index) {
                    final page = kOnboardingPages[index];
                    final offset = index - _currentPage;
                    return _OnboardingSlide(
                      data: page,
                      pageOffset: offset,
                    );
                  },
                ),
              ),

              // Bottom indicator + animated CTA button
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 8, 24, 28),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: List.generate(
                        kOnboardingPages.length,
                        (index) => _PageDot(
                          isActive: index == _currentIndex,
                          activeColor: activePage.primaryColor,
                        ),
                      ),
                    ),
                    FilledButton.icon(
                      onPressed: _goToNext,
                      style: FilledButton.styleFrom(
                        backgroundColor: activePage.primaryColor,
                        foregroundColor: Colors.white,
                      ),
                      icon: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 250),
                        child: Icon(
                          isLast
                              ? Icons.explore_rounded
                              : Icons.arrow_forward_rounded,
                          key: ValueKey<bool>(isLast),
                          size: 20,
                        ),
                      ),
                      label: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 250),
                        transitionBuilder: (child, animation) => FadeTransition(
                          opacity: animation,
                          child: SlideTransition(
                            position: Tween<Offset>(
                              begin: const Offset(0, 0.25),
                              end: Offset.zero,
                            ).animate(animation),
                            child: child,
                          ),
                        ),
                        child: Text(
                          isLast ? 'Begin Journey' : 'Next',
                          key: ValueKey<bool>(isLast),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OnboardingSlide extends StatelessWidget {
  const _OnboardingSlide({
    required this.data,
    required this.pageOffset,
  });

  final OnboardingPageData data;
  final double pageOffset;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 520),
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
          OnboardingIllustration(
            data: data,
            pageOffset: pageOffset,
          ),
          const SizedBox(height: 28),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: data.primaryColor.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: data.primaryColor.withValues(alpha: 0.25),
              ),
            ),
            child: Text(
              data.badge,
              style: theme.textTheme.labelSmall?.copyWith(
                color: data.primaryColor,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.0,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            data.title,
            textAlign: TextAlign.center,
            style: theme.textTheme.headlineMedium,
          ),
          const SizedBox(height: 14),
          Text(
            data.description,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyLarge,
          ),
          const SizedBox(height: 20),
          Text(
            data.craftHighlight,
            textAlign: TextAlign.center,
            style: theme.textTheme.labelMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.4,
            ),
          ),
        ],
      ),
        ),
      ),
    );
  }
}

class _PageDot extends StatelessWidget {
  const _PageDot({
    required this.isActive,
    required this.activeColor,
  });

  final bool isActive;
  final Color activeColor;

  @override
  Widget build(BuildContext context) {
    final inactiveColor = Theme.of(context).colorScheme.outline;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOutCubic,
      margin: const EdgeInsets.only(right: 8),
      height: 8,
      width: isActive ? 28 : 8,
      decoration: BoxDecoration(
        color: isActive ? activeColor : inactiveColor.withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(999),
      ),
    );
  }
}
