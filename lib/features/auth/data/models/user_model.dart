class UserModel
{
  final String email;
  final String name;
  final String? phone;
  final String ?image;
  final String? address;
  final String?token;
  final String?paymentMethod;

  UserModel(
      {
       required this.email,
       required this.name,
        this.phone,
        this.image,
        this.address,
        this.paymentMethod,
        this.token
      }
      );
      factory UserModel.fromJson(json)
      {
        return UserModel(
          name: json['name'],
          email: json['email'],
          image: json['image'],
          token: json['token'],
          paymentMethod: json['Visa']
        );
      }
     //  List<dynamic> toJson()
     // {
     //   Map<String,dynamic> data = {
     //     "name": name,
     //     "email" : email,
     //     "phone": phone,
     //     "password" : password,
     //      "image" : image,
     //       "address" : address,
     //        "payment_method" : paymentMethod
     //   };
     //  List<dynamic> values = [];
     //  for(var jsonData in data.entries)
     //    {
     //      values.add(jsonData);
     //    }
     //   return values;
     // }
}
