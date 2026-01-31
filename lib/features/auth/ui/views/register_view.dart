import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:meals_app/core/global/theme/app_colors/app_colors_light.dart';
import 'package:meals_app/features/auth/data/firebase/auth_database/login_auth.dart';
import 'package:meals_app/features/auth/data/firebase/auth_database/register_auth.dart';
import '../../../../core/utils/custom_elevated_button.dart';
import '../../../../core/utils/custom_text_widget.dart';
import '../../../../helper/show_snack_bar.dart';
import '../widgets/custom_text_button.dart';
import '../widgets/custom_text_form_field.dart';
class RegisterView extends StatefulWidget {
  const RegisterView({super.key});
    static String id = 'register screen';

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
     GlobalKey<FormState> formKey = GlobalKey();
    String ?email , password , phone;

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
        backgroundColor: AppColorsLight.kPrimaryColor,
        body: Center(
          child: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.zero,
                    child: Container(
                      width: double.infinity,
                      height: 200,
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8)
                      ),
                      child:  Align(
                        alignment: Alignment.center,
                        child: CustomTextWidget(
                          data: 'HUNGRY?',
                          textSize: 60,
                          color: AppColorsLight.kPrimaryColor,
                        ),
                      ),
                    ),
                  ),
                  const Gap(20),
                  CustomTextFormField(
                    hintTextSize: 20,
                    hintText: 'example@gamil.com',
                    onChanged: (data)
                    {
                      email = data;
                    },
                    prefixIcon: const Icon(
                      Icons.email,
                      color: AppColorsLight.iconsAuth,
                      ),
                  ),
                  const Gap(20),
                   CustomTextFormField(
                    hintTextSize: 20,
                    hintText: 'Password',
                    onChanged: (data)
                     {
                       password = data;
                     },
                    isSecure: true,
                    prefixIcon: const Icon(
                      Icons.lock,
                          color: AppColorsLight.iconsAuth,
                      ),
                    suffixIcon: const Icon(
                      Icons.remove_red_eye,
                            color: AppColorsLight.iconsAuth,
                    ),
                  ),
                  const Gap(20),
                   CustomTextFormField(
                    hintTextSize: 20,
                    hintText: '+00 000-0000-000',
                    onChanged: (data)
                    {
                     phone = data;
                    },
                    prefixIcon:  const Icon(
                      Icons.phone,
                        color: AppColorsLight.iconsAuth),
                  ),
                  const Gap(20),
                  CustomTextFormField(
                      hintText: 'Confirm Password',
                      onChanged: (data)
                    {
                      password = data;
                    },
                    suffixIcon: const
                    Icon(Icons.remove_red_eye,color: AppColorsLight.iconsAuth,),
                    isSecure: true,
                  ),
                  const Gap(30),
                  CustomElevatedButton(
                    colorButton: Colors.white,
                    width: double.infinity,
                    height: 49,
                    widget:  CustomTextWidget(
                        data: 'REGISTER',
                        textSize: 16,
                        fontWeight: FontWeight.w600,
                       color: AppColorsLight.kPrimaryColor,
                    ),
                    onPressed: () async
                    {
                      if(formKey.currentState!.validate()
                      )
                        {
                         try {
                         await RegisterAuth.registerWithEmailAndPassword(
                              email: email!,
                              password: password!
                          );
                         Navigator.pop(context);
                         } on FirebaseAuthException catch(e)
                      {
                        if (e.code == 'weak-password') {
                          showSnackBar(context,
                              'The password provided is too weak.:${e.code}' );
                        } else if (e.code == 'email-already-in-use') {
                          showSnackBar(context,
                              'The account already exists for that email.');
                        }
                      }

                        }

                    },
                  ),
                  const Gap(20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Gap(20),
                      const CustomTextWidget(
                        data: 'have already account',
                        color: Colors.white,
                        textSize: 18,
                      ),
                      const Gap(5),
                      CustomTextButton(
                        onPressed: ()
                        {
                         Navigator.pop(context);
                        },
                        text: 'Sign in'
                      )
                    ],
                  )
                ],
              ),
            ),
          ),
        ),
      );
  }
}
