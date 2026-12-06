import 'package:evently_app/core/config/app_config.dart';
import 'package:evently_app/core/l10n/app_localizations.dart';
import 'package:evently_app/ui/forget_password/forget_password.dart';
import 'package:evently_app/ui/signup/sign_up.dart';
import 'package:flutter/material.dart';
import 'package:icon_plus/icon_plus.dart';
import 'package:provider/provider.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  static const String routeName = "/login";

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<AppConfig>(context);
    var locale = AppLocalizations.of(context)!;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            spacing: 24,
            crossAxisAlignment: .start,
            children: [
              Center(
                child: Image.asset(
                  "assets/images/splashScreen-${provider.themeMode == ThemeMode.light ? "light" : "dark"}.png",
                  width: MediaQuery.sizeOf(context).width * .5,
                ),
              ),
              Text(
                locale.loginTitle,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              TextFormField(
                decoration: InputDecoration(
                  hint: Text(
                    locale.enterYourEmail,),
                  prefixIcon: Icon(EvaIcons.email_outline),
                ),
              ),
              Column(
                children: [
                  TextFormField(
                    decoration: InputDecoration(
                      hint: Text(
                        locale.enterYourPassword,

                      ),
                      suffixIcon: Icon(Iconsax.eye_slash_outline),
                      prefixIcon: Icon(Iconsax.lock_outline)
                    ),
                  ),
                  Row(
                    crossAxisAlignment: .start,
                    mainAxisAlignment: .end,
                    children: [
                      TextButton( onPressed: () {
                        Navigator.pushNamed(context, ForgetPassword.routeName);
                      }, child: Text(locale.forgetPasswordQuestion)),
                    ],
                  ),
                ],
              ),
              FilledButton(onPressed: (){}, child: Text(locale.login)),
              Row(
                mainAxisAlignment: .center,
                children: [
                  Text(locale.dontHaveAccount),
                  TextButton(onPressed: (){
                    Navigator.pushReplacementNamed(context, SignUp.routeName);
                  }, child: Text(locale.signUp)),
                ],
              ),
              Row(
                mainAxisAlignment: .spaceBetween,
                spacing: 8,
                children: [
                  Expanded(child: Divider()),
                  Text(locale.or, style: Theme.of(context).textTheme.titleLarge?.copyWith(color: Theme.of(context).colorScheme.primary),),
                  Expanded(child: Divider()),
                ],
              ),
              OutlinedButton(onPressed: (){}, child: Row(
                mainAxisAlignment: .center,
                spacing: 14,
                children: [
                  Image.asset("assets/images/google_logo.png") ,
                  Text(locale.loginWithGoogle, style: TextStyle(fontWeight: .bold),)
              ],))

            ],

          ),
        ),
      ),
    );
  }
}
