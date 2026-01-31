import 'package:flutter/material.dart';
import 'package:meals_app/features/auth/data/firebase/auth_database/sign_out.dart';
import '../../../../core/global/theme/app_colors/app_colors_light.dart';
import '../../../../core/utils/custom_elevated_button.dart';
class ProfileActions extends StatelessWidget {
  const ProfileActions({
    super.key,
  });
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CustomElevatedButton(
          onPressed: (){},
          width: 195,
          height: 70,
          colorButton: AppColorsLight.profileButtonColor,
          widget: Image.asset(
            'assets/images/edit_profile_image.png',
            width: 120,
            height: 28,
          ),
        ),
        Container(
          decoration: BoxDecoration(
              border: Border.all(
                  color: Colors.white,
                  width: 3
              ),
              borderRadius: BorderRadius.circular(20)
          ),
          child: CustomElevatedButton(
            onPressed: () async
            {
              await SignOut.signOut();
              Navigator.pop(context);
            },
            width: 200,
            height: 70,
            colorButton: AppColorsLight.kPrimaryColor,
            widget: Image.asset(
              'assets/images/log_out_img.png',
              width: 101,
              height: 28,
            ),
          ),
        ),
      ],
    );
  }
}