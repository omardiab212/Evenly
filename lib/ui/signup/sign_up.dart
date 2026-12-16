import 'package:evently_app/core/l10n/app_localizations.dart';
import 'package:evently_app/core/utils/validation.dart';
import 'package:evently_app/firebase/auth_service.dart';
import 'package:evently_app/ui/login/login.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:icon_plus/icon_plus.dart';
import 'package:provider/provider.dart';
import '../../core/config/app_config.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  static const String routeName = "/sign_up";

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {

  final TextEditingController _nameController = TextEditingController();

  final TextEditingController _emailController = TextEditingController();

  final TextEditingController _passwordController = TextEditingController();

  final TextEditingController _confirmPasswordController = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  AuthService authService = AuthService();

  bool isLoading = false ;

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<AppConfig>(context);
    var locale = AppLocalizations.of(context)!;
    var validator = Validators();
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: Column(
                spacing: 16,
                crossAxisAlignment: .start,
                children: [
                  Center(
                    child: Image.asset(
                      "assets/images/splashScreen-${provider.themeMode ==
                          ThemeMode.light ? "light" : "dark"}.png",
                      width: MediaQuery
                          .sizeOf(context)
                          .width * .5,
                    ),
                  ),
                  Text(
                    locale.createAccountTitle,
                    style: Theme
                        .of(context)
                        .textTheme
                        .titleLarge,
                  ),
                  TextFormField(
                    autovalidateMode: .onUserInteraction,
                    controller: _nameController,
                    validator: (input) =>
                        validator.nameValidation(input, locale),
                    decoration: InputDecoration(
                      hint: Text(
                        locale.enterYourName,),
                      prefixIcon: Icon(EvaIcons.person_outline),
                    ),),
                  TextFormField(
                    controller: _emailController,
                    autovalidateMode: .onUserInteraction,
                    validator: (input) =>
                        validator.emailValidation(input, locale),
                    decoration: InputDecoration(
                      hint: Text(
                        locale.enterYourEmail,),
                      prefixIcon: Icon(EvaIcons.email_outline),
                    ),
                  ),
                  TextFormField(
                    autovalidateMode: .onUserInteraction,
                    controller: _passwordController,
                    validator: (input) =>
                        validator.passwordValidation(input, locale),
                    decoration: InputDecoration(
                        hint: Text(locale.enterYourPassword,),
                        suffixIcon: Icon(Iconsax.eye_slash_outline),
                        prefixIcon: Icon(Iconsax.lock_outline)
                    ),
                  ),
                  Column(
                    children: [
                      TextFormField(
                        autovalidateMode: .onUserInteraction,
                        controller: _confirmPasswordController,
                        validator: (input) =>
                            validator.confirmPasswordValidation(
                                input, _passwordController.text, locale),
                        decoration: InputDecoration(
                            hint: Text(locale.confirmYourPassword,),
                            suffixIcon: Icon(Iconsax.eye_slash_outline),
                            prefixIcon: Icon(Iconsax.lock_outline)
                        ),
                      ),

                    ],
                  ),
                  FilledButton(onPressed: () async {
                    if (_formKey.currentState!.validate()) {
                      try {
                        setState(() {
                          isLoading = true ;
                        });
                      var user = await authService.createUserWithEmailAndPassword(
                            _emailController.text,
                            _passwordController.text,
                            _nameController.text) ;
                        // ignore: use_build_context_synchronously
                        ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("Account created successfully , ${user?.displayName} ")));
                        Navigator.pop(
                          // ignore: use_build_context_synchronously
                            context) ;
                      } on FirebaseAuthException catch (e) {
                        if (e.code == 'weak-password') {
                          // ignore: use_build_context_synchronously
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("he password provided is too weak.")));
                        } else if (e.code == 'email-already-in-use') {
                          // ignore: use_build_context_synchronously
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("The account already exists for that email.")));
                        }
                      } catch (e) {
                        // ignore: use_build_context_synchronously
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("e")));
                      }finally{
                        setState(() {
                          isLoading = false ;
                        });
                      }
                    }
                  }, child:isLoading
                 ? CircularProgressIndicator(color: Theme.of(context).colorScheme.surface,)
                 : Text(locale.signUp)),
                  Row(
                    mainAxisAlignment: .center,
                    children: [
                      Text(locale.alreadyHaveAccount),
                      TextButton(onPressed: () {
                        Navigator.pushReplacementNamed(context,
                            Login.routeName);
                      }, child: Text(locale.login)),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: .spaceBetween,
                    spacing: 8,
                    children: [
                      Expanded(child: Divider()),
                      Text(locale.or, style: Theme
                          .of(context)
                          .textTheme
                          .titleMedium
                          ?.copyWith(color: Theme
                          .of(context)
                          .colorScheme
                          .primary),),
                      Expanded(child: Divider()),
                    ],
                  ),
                  OutlinedButton(onPressed: () {}, child: Row(
                    mainAxisAlignment: .center,
                    spacing: 14,
                    children: [
                      Image.asset("assets/images/google_logo.png"),
                      Text(locale.signUpWithGoogle,
                        style: TextStyle(fontWeight: .bold, fontSize: 16),)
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
