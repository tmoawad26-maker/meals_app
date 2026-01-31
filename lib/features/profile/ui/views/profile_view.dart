import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:meals_app/core/global/theme/app_colors/app_colors_light.dart';
import 'package:meals_app/features/profile/ui/widgets/profile_data.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../auth/data/models/user_model.dart';
import '../../../checkout/ui/widgets/custom_payment_methods.dart';
import '../widgets/profile_actions.dart';
import '../widgets/profile_image.dart';
class ProfileView extends StatelessWidget {
  const ProfileView({super.key,required this.users});
  final List<UserModel> ?users;

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: AppColorsLight.kPrimaryColor,
      appBar: AppBar(
        backgroundColor: AppColorsLight.kPrimaryColor,
        iconTheme: const IconThemeData(
          color: Colors.white
        ),
        actions:  const [
         Padding(
           padding: EdgeInsets.only(right: 10),
           child:  Icon(Icons.settings , color: Colors.white,),
         )
        ],
      ),
      body: SingleChildScrollView(
        child: Skeletonizer(
          enabled: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const ProfileImage(),
              const Gap(15),
              const ProfileData(),
              const Gap(20),
              const Divider(
                indent: 40,
                endIndent: 40,
                thickness: 1,
                color: Colors.white,
              ),
              const Gap(20),
               CustomPaymentMethods(
                listTileColor:  AppColorsLight.kTextFormFieldColor,
                icon: Icon(
                  Icons.radio_button_checked,
                  color: AppColorsLight.kPrimaryColor,),
                title: 'Debit Card',
                subTitle: '3566 **** **** 0505',
                textTitleColor: const Color(0xff3C2F2F),
                image: 'assets/images/visa_image.png',
                textSubTitleColor: const Color(0xff808080),
                imageWidth: 83,
                imageHeight: 33.2,
              ),
              const Gap(25),
              const ProfileActions(),
            ],
          ),
        ),
      ),
    );
  }
}






