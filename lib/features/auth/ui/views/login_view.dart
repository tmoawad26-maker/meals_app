import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:meals_app/core/global/theme/app_colors/app_colors_light.dart';
import 'package:meals_app/features/auth/data/firebase/auth_database/login_auth.dart';
import 'package:meals_app/features/auth/data/firebase/helper/login_user.dart';
import 'package:meals_app/features/auth/ui/views/register_view.dart';
import 'package:meals_app/core/utils/custom_elevated_button.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import '../../../../core/utils/custom_text_widget.dart';
import '../../../../helper/show_snack_bar.dart';
import '../../../root/ui/views/root_view.dart';
import '../widgets/custom_text_button.dart';
import '../widgets/custom_text_form_field.dart';
class LoginView extends StatefulWidget {
  const LoginView({super.key});
    static String id = 'login screen';
  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  String ?email, password;
  final GlobalKey<FormState> formKey = GlobalKey();
    bool isLoading = false;
  @override
  Widget build(BuildContext context) {
    return    ModalProgressHUD(
      inAsyncCall: isLoading,
      child: Scaffold(
       backgroundColor: AppColorsLight.kPrimaryColor,
        body: Form(
          key: formKey,
          child: Column(
            children: [
              Container(
                width: double.infinity,
                height: 200,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Align(
                  alignment: Alignment.center,
                  child: CustomTextWidget(
                      data: 'HUNGRY?',
                      textSize: 60,
                      fontWeight: FontWeight.bold,
                      color: AppColorsLight.kPrimaryColor
                  ),
                ),
              ),
              const Gap(20),
              CustomTextFormField(
                onChanged: (data)
                {
                  email = data;
                },
                hintTextSize: 20,
                hintText: 'example@gamil.com',
                prefixIcon:  const Icon(Icons.email,
                  color: AppColorsLight.iconsAuth,
                ),
              ),
              const Gap(20),
              CustomTextFormField(
                hintTextSize: 20,
                isSecure: true,
                hintText: 'Password',
                  onChanged: (data)
                {
                  password = data;
                },
              prefixIcon:  const Icon(Icons.lock,
                color: AppColorsLight.iconsAuth,),
                suffixIcon:  const Icon(Icons.remove_red_eye,
                  color: AppColorsLight.iconsAuth,),
              ),
              const Gap(40),
             CustomElevatedButton(
                colorButton: Colors.white,
                height: 49,
                width: double.infinity,
                widget:   CustomTextWidget(
                  data: 'LOGIN',
                  textSize: 16,
                   color: AppColorsLight.kPrimaryColor,
                  fontWeight: FontWeight.w600,
                ),
             onPressed: () async
             {
               if(formKey.currentState!.validate())
                 {
                   isLoading = true;
                   setState(() {});
                   formKey.currentState!.save();
                   LoginAuth loginAuth = LoginAuth();
                    if(loginAuth != null)
                      {
                        try {
                          await loginAuth.loginWithEmailAndPassword(
                              email: email!, password: password!);
                          Navigator.push(context, MaterialPageRoute(
                            builder: (context) {
                              return const RootView();
                            },
                          )
                          );
                        } on FirebaseAuthException catch(e)
                        {
                          if (e.code == 'user-not-found') {
                            showSnackBar(context,
                                'No user found for that email.' );
                          } else if (e.code == 'wrong-password') {
                            showSnackBar(context, 'Wrong password provided for that user.');
                          }
                        }
                        isLoading = false;
                        setState(() {});
                      }

                 }
                  },
             ),
              const Gap(20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Gap(20),
                  const CustomTextWidget(data: 'You don\'t have an acccount?',
                  color: Colors.white,
                    textSize: 18,
                  ),
                  const Gap(5),
                  CustomTextButton(
                    onPressed: ()
                    {
                      Navigator.pushNamed(context, RegisterView.id);
                    },
                    text: 'Sign up',
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}






