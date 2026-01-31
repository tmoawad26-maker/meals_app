import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:meals_app/core/global/theme/app_colors/app_colors_light.dart';
import 'package:meals_app/core/global/theme/theme_provider.dart';
import 'package:meals_app/core/utils/custom_text_widget.dart';
import 'package:provider/provider.dart';
class UserHeader extends StatefulWidget {
  const UserHeader({super.key});

  @override
  State<UserHeader> createState() => _UserHeaderState();
}

class _UserHeaderState extends State<UserHeader> {
  var themeProvider = ThemeProvider();
  @override
  Widget build(BuildContext context) {
    return  Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
             CustomTextWidget(
              data: 'HUNGRY?',textSize: 60,
              fontWeight: FontWeight.w600,
              color: AppColorsLight.kPrimaryColor,
            ),
           const Spacer(),
            Padding(
              padding: const EdgeInsets.only(right: 10),
              child: Switch(
                value: Provider.of<ThemeProvider>(context).isDarkMode,
              onChanged: (value) {
                    Provider.of<ThemeProvider>(context,listen: false).
                    toggleTheme(value);
                  },
                ),
              ),
          ],
        ),
        const Padding(
          padding: EdgeInsets.only(left: 10),
          child: CustomTextWidget(
            data: 'Hello , Rich Sonic',
            textSize: 18,
            fontWeight: FontWeight.w500,
          ),
        ),
        const Gap(20),
      ],
    );
  }
}

