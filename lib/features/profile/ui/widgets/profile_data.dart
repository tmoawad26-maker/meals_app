import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:meals_app/features/home/ui/widgets/custom_text_field.dart';

import '../../../../core/global/theme/app_colors/app_colors_light.dart';
class ProfileData extends StatefulWidget {
  const ProfileData({super.key});

  @override
  State<ProfileData> createState() => _ProfileDataState();
}

class _ProfileDataState extends State<ProfileData> {
    late List<Widget> listFields;
     TextEditingController
    userNameController = TextEditingController()
    , passwordController = TextEditingController() ,
        emailController = TextEditingController() ,
            addressController = TextEditingController();
    @override
  void initState() {
    // TODO: implement initState
    super.initState();
    userNameController.text = 'Tarek';
    passwordController.text = '12345';
    emailController.text = 'tmoawad26@gamil.com';
    addressController.text = 'Mozora110383';
    listFields = [
      CustomTextField(
          hintText: 'Name',labelName: 'Name',
          controller: userNameController,
        textInputType: TextInputType.text,
        textFieldColor: AppColorsLight.kPrimaryColor,
        labelColor: Colors.white,
        hintTextColor: AppColorsLight.kPrimaryColor
      ),
      const Gap(10),
      CustomTextField(
          hintText: 'Email',
          controller: passwordController,
          textInputType: TextInputType.emailAddress,
          labelColor: Colors.white,
          textFieldColor: AppColorsLight.kPrimaryColor,
          labelName: 'Email'
      ),
      const Gap(10),
      CustomTextField(
        hintText: 'Address',
        controller: addressController,
        textInputType: TextInputType.streetAddress,
        labelColor: Colors.white,
        textFieldColor: AppColorsLight.kPrimaryColor,
        labelName: 'Address',
      ),
    ];
  }
    @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    addressController.dispose();
    userNameController.dispose();
    passwordController.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(listFields.length,
            (index) => listFields[index], ),
    );
  }
}