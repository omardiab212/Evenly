import 'dart:ffi';

import 'package:evently_app/core/config/app_config.dart';
import 'package:evently_app/core/l10n/app_localizations.dart';
import 'package:evently_app/core/theme/app_colors.dart';
import 'package:evently_app/ui/onBoarding/on_boarding_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SetUp extends StatefulWidget {
  const SetUp({super.key});

  static const String routeName = "/SetUp";

  @override
  State<SetUp> createState() => _OnBoardingState();
}

class _OnBoardingState extends State<SetUp> {
  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<AppConfig>(context);
    var locale = AppLocalizations.of(context)!;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: .start,
            spacing: 16,
            children: [
              Center(
                child: Image.asset(
                  "assets/images/splashScreen-${provider.themeMode== ThemeMode.light ? "light" : "dark"}.png",
                  width: MediaQuery.sizeOf(context).width * .5,
                ),
              ),
              Expanded(
                child: Image.asset(
                  "assets/images/setup-${provider.themeMode == ThemeMode.light ? "light" : "dark"}.png",
                  fit: .cover,
                ),
              ),
              Text(
                locale.personalizeTitle,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              Text(
                locale.personalizeSubtitle,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              Row(
                spacing: 8,
                children: [
                  Text(
                    locale.language,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  Spacer(),
                  _buildOptionChild( provider.locale == "en",
                    () {
                    provider.changeLanguage("en");
                    },
                    Text(
                      locale.english,
                      style: Theme.of(context).textTheme.titleMedium
                          ?.copyWith(color: _getChipColor(provider.locale == "en")),
                    ),
                  ),
                  _buildOptionChild( provider.locale == "ar",
                    () {
                      provider.changeLanguage("ar");
                    },
                    Text(
                      locale.arabic,
                      style: Theme.of(context).textTheme.titleMedium
                          ?.copyWith(color: _getChipColor(provider.locale == "ar")),
                    ),
                  ),
                ],
              ),

              Row(
                spacing: 8,
                children: [
                  Text(
                    locale.theme,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  Spacer(),

                  _buildOptionChild(provider.themeMode ==ThemeMode.light, () {
                      provider.changeTheme(ThemeMode.light);
                    },
                    Icon(Icons.light_mode, color: _getChipColor(provider.themeMode ==ThemeMode.light)),
                  ),

                  _buildOptionChild(provider.themeMode ==ThemeMode.dark ,
                    () {
                      provider.changeTheme(ThemeMode.dark);
                    },
                    Icon(Icons.dark_mode, color: _getChipColor(provider.themeMode ==ThemeMode.dark)),
                  ),
                ],
              ),
              FilledButton(
                onPressed: () {
                  Navigator.pushNamed(context, OnBoardingScreen.routeName);
                },
                child: Text(locale.letsStart),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _getChipColor(bool isSelected) {
    var provider = Provider.of<AppConfig>(context);
    return provider.themeMode == ThemeMode.light
        ? isSelected
              ? LightAppColors().inputColor
              : LightAppColors().mainColor
        : DarkAppColors().mainTextColor;
  }

  Widget _buildOptionChild( bool isSelected,Function onPressed, Widget child) {
    return InkWell(
      onTap: ()=>onPressed(),
      child: Container(
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: isSelected? Theme.of(context).colorScheme.primary : null,
          border: .all(width: 1, color: Theme.of(context).colorScheme.primary),
          borderRadius: BorderRadiusGeometry.circular(8),
        ),
        child: child,
      ),
    );
  }
}
