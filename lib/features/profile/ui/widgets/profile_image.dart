import 'package:flutter/material.dart';
class ProfileImage extends StatelessWidget {
  const ProfileImage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 120,
      height: 120,
      decoration: BoxDecoration(
        shape: BoxShape.rectangle,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
            color: Colors.white
        ),
        image: const DecorationImage(
            image: NetworkImage(
                'https://www.lee-evans.co.uk/wp-content/uploads/2019/10/Headshot-Blank.jpg'
            ),
            fit: BoxFit.fill
        ),
      ),
    );
  }
}