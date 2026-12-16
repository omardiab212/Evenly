import 'package:evently_app/core/config/app_config.dart';
import 'package:evently_app/core/l10n/app_localizations.dart';
import 'package:evently_app/ui/login/login.dart';
import 'package:evently_app/ui/onBoarding/on_boarding_model.dart';
import 'package:evently_app/ui/splash/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  static const String routeName = "/onBoarding";

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  final PageController _controller = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onNextPressed() {
    _controller.nextPage(
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeOutCubic,
    );
  }

  void _onSkipPressed() {
    Navigator.pushReplacementNamed(context, Login.routeName);
  }

  void _onBackPressed() {
    _controller.previousPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.fastEaseInToSlowEaseOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<AppConfig>(context);
    var locale = AppLocalizations.of(context)!;
    final String themeSuffix = provider.themeMode == ThemeMode.light
        ? "light"
        : "dark";

    final List<OnBoardingModel> pages = [
      OnBoardingModel(
        "assets/images/onBoarding1-$themeSuffix.png",
        locale.onBoardingTitle1,
        locale.onBoardingSub1,
        locale.next,
      ),
      OnBoardingModel(
        "assets/images/onBoarding2-$themeSuffix.png",
        locale.onBoardingTitle2,
        locale.onBoardingSub2,
        locale.next,
      ),
      OnBoardingModel(
        "assets/images/onBoarding3-$themeSuffix.png",
        locale.onBoardingTitle3,
        locale.onBoardingSub3,
        locale.getStarted,
      ),
    ];

    final bool isFirstPage = _currentPage == 0;
    final bool isLastPage = _currentPage == pages.length - 1;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            spacing: 16,
            children: [
              Row(
                children: [
                  isFirstPage
                      ? SizedBox(
                          width: MediaQuery.sizeOf(context).width * 0.08,
                          height: MediaQuery.sizeOf(context).width * 0.08,
                        )
                      : Container(
                          width: MediaQuery.sizeOf(context).width * 0.08,
                          height: MediaQuery.sizeOf(context).width * 0.08,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadiusGeometry.circular(12),
                            border: Border.all(
                              width: 2,
                              color: Theme.of(context).colorScheme.surface,
                            ),
                            color: Theme.of(context).colorScheme.onSecondary,
                          ),
                          child: InkWell(
                            onTap: _onBackPressed,
                            child: Icon(
                              Icons.arrow_back_ios_new_rounded,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                          ),
                        ),
                  const Spacer(flex: 2),
                  Center(
                    child: Image.asset(
                      "assets/images/splashScreen-$themeSuffix.png",
                      width: MediaQuery.sizeOf(context).width * .36,
                    ),
                  ),
                  const Spacer(flex: 1),
                  isLastPage
                      ? SizedBox(
                          width: MediaQuery.sizeOf(context).width * 0.18,
                          height: MediaQuery.sizeOf(context).width * 0.08,
                        )
                      : Container(
                          width: MediaQuery.sizeOf(context).width * 0.18,
                          height: MediaQuery.sizeOf(context).width * 0.08,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadiusGeometry.circular(8),
                            border: Border.all(
                              width: 2,
                              color: Theme.of(context).colorScheme.surface,
                            ),
                            color: Theme.of(context).colorScheme.onSecondary,
                          ),
                          child: InkWell(
                            onTap: _onSkipPressed,
                            child: Center(
                              child: Text(
                                locale.skip,
                                style: Theme.of(context).textTheme.labelLarge,
                              ),
                            ),
                          ),
                        ),
                ],
              ),
              Expanded(
                child: PageView.builder(
                  controller: _controller,
                  itemCount: pages.length,
                  onPageChanged: (index) {
                    setState(() {
                      _currentPage = index;
                    });
                  },
                  itemBuilder: (context, index) {
                    return Column(
                      spacing: 8,
                      crossAxisAlignment: .start,
                      children: [
                        Expanded(
                          child: Image.asset(
                            pages[index].imagePath,
                            fit: .cover,
                          ),
                        ),
                        Center(
                          child: SmoothPageIndicator(
                            controller: _controller,
                            count: pages.length,
                            effect: const ExpandingDotsEffect(
                              dotHeight: 8,
                              dotWidth: 8,
                            ),
                            onDotClicked: (index) {},
                          ),
                        ),
                        Text(
                          pages[index].mainText,
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        Text(
                          pages[index].subText,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        FilledButton(
                          onPressed: () {
                            if (_currentPage < pages.length - 1) {
                              _onNextPressed();
                            } else {
                              _onSkipPressed();
                            }
                          },
                          child: Text(pages[index].button),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
