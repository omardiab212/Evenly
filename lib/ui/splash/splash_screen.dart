import 'package:evently_app/core/config/app_config.dart';
import 'package:evently_app/ui/onBoarding/set_up.dart';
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
    Future.delayed(Duration(seconds: 3) , (){
          Navigator.pushReplacementNamed(context, SetUp.routeName) ;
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
