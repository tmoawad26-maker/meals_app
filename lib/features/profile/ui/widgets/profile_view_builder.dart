import 'package:flutter/material.dart';
import 'package:meals_app/features/auth/data/services/auth_services.dart';
import 'package:meals_app/features/profile/ui/views/profile_view.dart';
import 'package:meals_app/features/profile/ui/widgets/profile_data.dart';

import '../../../auth/data/models/user_model.dart';
class ProfileViewBuilder extends StatefulWidget {
  const ProfileViewBuilder({super.key});

  @override
  State<ProfileViewBuilder> createState() => _ProfileViewBuilderState();
}

class _ProfileViewBuilderState extends State<ProfileViewBuilder> {
  AuthRepo authRepo = AuthRepo();
  var future;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    future = authRepo.getProfileData();
  }
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<UserModel>>(
        future: future,
        builder: (context, snapshot) {
          if(snapshot.hasData)
            {
              List<UserModel> userData = snapshot.data!;
              return  ProfileView(
                users: userData,
              );
            } else if(snapshot.hasError)
              {
                return const Center(child: Text('oops there was an error'),);
              }
          else
            {
              return const ProfileData();
            }
        },
    );
  }
}