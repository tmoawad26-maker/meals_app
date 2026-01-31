import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:meals_app/features/home/ui/widgets/user_header.dart';
import 'custom_text_field.dart';
class CustomAppBar extends StatelessWidget {
  const CustomAppBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      elevation: 0,
      floating: false,
      pinned: true,
      automaticallyImplyLeading: false,
      scrolledUnderElevation: 0,
      toolbarHeight: 225,
      flexibleSpace: Padding(
          padding: const EdgeInsets.only(top: 8 , right: 8, left: 8),
          child: Column(
            children: [
              const  UserHeader(),
              const Gap(20),
              Container(
                decoration:  BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                          color: Colors.grey.withOpacity(0.5),
                          spreadRadius: 0.0,
                          blurRadius: 10.0,
                          offset: const Offset(0, 0)
                      )
                    ]
                ),
                child: const CustomTextField(
                  hintText: 'Search',
                  prefixIcon: Icon(Icons.search ,
                    size: 27,),
                ),
              ),
            ],
          )
      ),
    );
  }
}

