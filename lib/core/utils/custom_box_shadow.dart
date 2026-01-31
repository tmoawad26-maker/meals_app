import 'package:flutter/material.dart';
class CustomBoxShadow extends StatelessWidget {
  const CustomBoxShadow({
    super.key,
    required this.widgetName
  });
  final Widget widgetName;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration:  BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            offset: const Offset(0, 0),
            blurRadius: 5,
            spreadRadius: 0
          )
        ]
      ),
      child: widgetName,
      // child: CustomElevatedButton(
      //   textButton: 'Add to Cart',
      //   onPressed: ()
      //   {
      //     Navigator.push(context, MaterialPageRoute
      //       (builder: (context) {
      //           return  const CheckOutView();
      //     },
      //     ),
      //     );
      //   },
      //   color: kPrimaryColor,
      //   width: 200,
      //   height: 70,
      //   textSize: 18,
      // ),
    );
  }
}