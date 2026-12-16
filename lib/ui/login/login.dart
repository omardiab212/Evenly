import 'package:evently_app/core/config/app_config.dart';
import 'package:evently_app/core/l10n/app_localizations.dart';
import 'package:evently_app/core/utils/validation.dart';
import 'package:evently_app/ui/HomeScreen/home_screen.dart';
import 'package:evently_app/ui/forget_password/forget_password.dart';
import 'package:evently_app/ui/signup/sign_up.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:icon_plus/icon_plus.dart';
import 'package:provider/provider.dart';

import '../../firebase/auth_service.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  static const String routeName = "/login";

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {

  final TextEditingController _emailController = TextEditingController();

  final TextEditingController _passwordController = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  AuthService authService = AuthService();

  bool isLoading = false ;

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<AppConfig>(context);
    var locale = AppLocalizations.of(context)!;
    var validator = Validators();
    return Scaffold(
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: SafeArea(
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
                    autovalidateMode: .onUserInteraction,
                    controller: _emailController,
                    validator: (input) =>
                        validator.emailValidation(input, locale),
                    decoration: InputDecoration(
                      hint: Text(
                        locale.enterYourEmail,),
                      prefixIcon: Icon(EvaIcons.email_outline),
                    ),
                  ),
                  Column(
                    children: [
                      TextFormField(
                        autovalidateMode: .onUserInteraction,
                        controller: _passwordController,
                        validator: (input) =>
                            validator.passwordValidation(input, locale),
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
                  FilledButton(onPressed: ()async {
                    if (_formKey.currentState!.validate()) {
                      try {
                        setState(() {
                          isLoading = true ;
                        });
                        var user = await authService.loginAccountWithEmailAndPassword(
                            _emailController.text,
                            _passwordController.text);
                        // ignore: use_build_context_synchronously
                        Navigator.pushReplacementNamed(context,HomeScreen.routeName) ;
                      } on FirebaseAuthException catch (e) {
                        if (e.code == 'user-not-found') {
                          // ignore: use_build_context_synchronously
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("No user found for that email.")));
                        } else if (e.code == 'email-already-in-use') {
                          // ignore: use_build_context_synchronously
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("The account already exists for that email.")));
                        }
                      } catch (e) {
                        // ignore: use_build_context_synchronously
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Wrong password provided for that user.")));
                      }finally{
                        setState(() {
                          isLoading = false ;
                        });
                      }
                    }
                  },
                      child: isLoading
                      ? CircularProgressIndicator(color: Theme.of(context).colorScheme.surface,)
                : Text(locale.login)),
                  Row(
                    mainAxisAlignment: .center,
                    children: [
                      Text(locale.dontHaveAccount),
                      TextButton(onPressed: (){
                        Navigator.pushNamed(context, SignUp.routeName);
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
        ),
      ),
    );
  }
}
