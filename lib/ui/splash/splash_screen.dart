import 'package:evently_app/core/config/app_config.dart';
import 'package:evently_app/ui/HomeScreen/home_screen.dart';
import 'package:evently_app/ui/setup/set_up.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  static const String routeName = "/splash" ;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    User ? user = FirebaseAuth.instance.currentUser ;
    Future.delayed(Duration(seconds: 3) , (){
          Navigator.pushReplacementNamed(
            // ignore: use_build_context_synchronously
            context,
              user==null ? SetUp.routeName : HomeScreen.routeName) ;
    });
  }
  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<AppConfig>(context);
    return Scaffold(
      body: SafeArea(child: Center(
        child: Image.asset("assets/images/splashScreen-${provider.themeMode == ThemeMode.light ? "light" : "dark"}.png" ,
        width: MediaQuery.sizeOf(context).width * .8,),
      )),
    );
  }
}
