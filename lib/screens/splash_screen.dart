import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:meals_app/core/utils/custom_text_widget.dart';
import '../core/utils/constants.dart';
import '../features/auth/ui/views/login_view.dart';
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}
class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushNamed(context, LoginView.id);
    }
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Gap(100),
              const CustomTextWidget(data: 'HUNGRY?',
                textSize: 60,
                fontWeight: FontWeight.w400,
                color: Colors.white,),
              const Spacer(),
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Image.asset('assets/images/sandawitch.png',
              width: 440,
                height: 348,
              ),
            )
          ],
        ),
      ),
    );
  }
}
