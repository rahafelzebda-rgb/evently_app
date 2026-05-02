import 'package:evently_app/screens/auth/login.dart';
import 'package:flutter/material.dart';

import '../../common/gen/assets.gen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  static const String routeName = "/";

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  bool animate = false;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Future.delayed(Duration(seconds: 1)).then((value) {
      setState(() {
        animate = true;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              Spacer(),
              AnimatedContainer(
                duration: Duration(seconds: 5),
                curve: Curves.fastOutSlowIn,
                width: animate ? 300 : 0,
                onEnd: () {
                  Navigator.pushReplacementNamed(
                    context,
                    LoginScreen.routeName,
                  );
                },
                child: Image.asset(Assets.images.appLogo.path),
              ),
              Spacer(),
              Image.asset(Assets.images.routeLogo.path),
              SizedBox(height: 10),
              Text(
                "Supervised by Rahaf ElZebda",
                style: Theme.of(context).textTheme.labelSmall,
              ),
              SizedBox(height: 64),
            ],
          ),
        ),
      ),
    );
  }
}
