// import 'package:flutter/material.dart';
// import 'package:flutter_gap/flutter_gap.dart';
// import 'package:meals_app/core/utils/custom_text_widget.dart';
// class CustomProfileButton extends StatelessWidget {
//   const CustomProfileButton({super.key ,
//     required this.textButton,
//     this.textColor,
//     this.onPressed,
//     this.textSize,
//     this.icon,
//     this.buttonColor,
//     this.buttonWidth,
//     this.buttonHeight
//   });
//    final Function()?onPressed;
//    final String textButton;
//    final Color?textColor;
//    final double?textSize , buttonWidth , buttonHeight;
//    final Icon? icon;
//    final Color?buttonColor;
//   @override
//   Widget build(BuildContext context) {
//     return ElevatedButton(
//         onPressed: onPressed,
//         style: ElevatedButton.styleFrom(
//           backgroundColor: buttonColor,
//           minimumSize: Size(buttonWidth!,buttonHeight!),
//           shape:  RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(20)
//           )
//         ),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             CustomTextWidget(
//               data: textButton,
//               color: textColor,
//               textSize: textSize,
//               fontWeight: FontWeight.w600,
//             ),
//             const Gap(20),
//             icon!
//           ],
//         )
//     );
//   }
// }
