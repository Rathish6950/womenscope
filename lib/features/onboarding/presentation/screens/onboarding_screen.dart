import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../app/router.dart';
import '../../../../core/localization/app_locale.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/ws_buttons.dart';
import '../../../../core/widgets/ws_card.dart';
import '../../../../core/widgets/ws_icon_badge.dart';
import '../../../../core/widgets/ws_responsive_container.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  static const String completedPrefKey = 'womenscope_onboarding_completed';

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _completeOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(OnboardingScreen.completedPrefKey, true);
    if (!mounted) return;
    context.go(AppRoutes.login);
  }

  void _onNext(int totalPages) {
    if (_currentPage < totalPages - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutCubic,
      );
    } else {
      _completeOnboarding();
    }
  }

  @override
  Widget build(BuildContext context) {
    final language = ref.watch(appLocaleProvider);
    final strings = AppStrings(language);
    final theme = Theme.of(context);

    final slides = [
      _OnboardingSlide(
        icon: Icons.balance_rounded,
        title: strings.rightsTitle,
        body: strings.rightsBody,
      ),
      _OnboardingSlide(
        icon: Icons.menu_book_rounded,
        title: strings.learnTitle,
        body: strings.learnBody,
      ),
      _OnboardingSlide(
        icon: Icons.support_agent_rounded,
        title: strings.supportTitle,
        body: strings.supportBody,
      ),
      _OnboardingSlide(
        icon: Icons.lock_outline_rounded,
        title: strings.privacyTitle,
        body: strings.privacyBody,
      ),
    ];

    final isLastPage = _currentPage == slides.length - 1;

    return Scaffold(
      body: SafeArea(
        child: WsResponsiveContainer(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: _LanguageToggle(
                      selected: language,
                      onChanged: (lang) =>
                          ref.read(appLocaleProvider.notifier).setLanguage(lang),
                    ),
                  ),
                  TextButton(
                    onPressed: _completeOnboarding,
                    child: Text(strings.skip),
                  ),
                ],
              ),
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: slides.length,
                  onPageChanged: (index) =>
                      setState(() => _currentPage = index),
                  itemBuilder: (context, index) {
                    final slide = slides[index];
                    return Center(
                      child: SingleChildScrollView(
                        child: WsCard(
                          gradient: AppColors.softLavenderGradient,
                          padding: const EdgeInsets.all(AppSpacing.xxl),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              WsIconBadge(
                                icon: slide.icon,
                                size: 76,
                                iconSize: 38,
                              ),
                              const SizedBox(height: AppSpacing.xl),
                              Text(
                                slide.title,
                                style: theme.textTheme.headlineMedium,
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: AppSpacing.sm),
                              Text(
                                slide.body,
                                style: theme.textTheme.bodyLarge?.copyWith(
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  slides.length,
                  (index) {
                    final isActive = index == _currentPage;
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 220),
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: isActive ? 24 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: isActive
                            ? AppColors.primary
                            : AppColors.lavenderSoft,
                        borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              WsPrimaryButton(
                label: isLastPage ? strings.getStarted : strings.next,
                icon: isLastPage
                    ? Icons.check_rounded
                    : Icons.arrow_forward_rounded,
                onPressed: () => _onNext(slides.length),
              ),
              const SizedBox(height: AppSpacing.sm),
            ],
          ),
        ),
      ),
    );
  }
}

class _LanguageToggle extends StatelessWidget {
  const _LanguageToggle({
    required this.selected,
    required this.onChanged,
  });

  final AppLanguage selected;
  final ValueChanged<AppLanguage> onChanged;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.xs,
      children: AppLanguage.values.map((language) {
        final isSelected = language == selected;
        return ChoiceChip(
          label: Text(language.nativeLabel),
          selected: isSelected,
          onSelected: (_) => onChanged(language),
          selectedColor: AppColors.lavenderSoft,
          labelStyle: TextStyle(
            color: isSelected
                ? AppColors.primaryDark
                : Theme.of(context).colorScheme.onSurfaceVariant,
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
          ),
        );
      }).toList(),
    );
  }
}

class _OnboardingSlide {
  const _OnboardingSlide({
    required this.icon,
    required this.title,
    required this.body,
  });

  final IconData icon;
  final String title;
  final String body;
}
