import 'package:evently_app/core/config/app_config.dart';
import 'package:evently_app/core/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ForgetPassword extends StatelessWidget {
  const ForgetPassword({super.key});
  static const String routeName = "/forget_password" ;


  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<AppConfig>(context);
    var locale = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(locale.forgetPasswordTitle),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          spacing: 16,
          children: [
            Image.asset("assets/images/forget_password-${provider.themeMode == ThemeMode.light ? "light" : "dark"}.png"),
            TextFormField(
              decoration: InputDecoration(
                hint: Text(
                  locale.enterYourEmail,),
                prefixIcon: Icon(Icons.email_outlined),
              ),
            ),
            FilledButton(onPressed: (){}, child: Text(locale.resetPassword )  ),

          ],
        ),
      ),
    );
  }
}
