import 'package:flutter/material.dart';
import 'package:test_app/Models/User/user_model.dart';



class UsersScreen extends StatelessWidget {
   UsersScreen({super.key});
  final List<usersModel> users = [
    usersModel(id: 1, name: 'ahmed hamdi', phone: '+201068316013'),
    usersModel(id: 2, name: 'mohamed hamdi', phone: '+201068316013'),
    usersModel(id: 3, name: 'ali hamdi', phone: '+201068316013'),
    usersModel(id: 4, name: 'hassan hamdi', phone: '+201068316013'),
    usersModel(id: 5, name: 'yasser hamdi', phone: '+201068316013'),
    usersModel(id: 6, name: 'karim hamdi', phone: '+201068316013'), 
    usersModel(id: 7, name: 'salma hamdi', phone: '+201068316013'),
    usersModel(id: 1, name: 'ahmed hamdi', phone: '+201068316013'),
    usersModel(id: 2, name: 'mohamed hamdi', phone: '+201068316013'),
    usersModel(id: 3, name: 'ali hamdi', phone: '+201068316013'),
    usersModel(id: 4, name: 'hassan hamdi', phone: '+201068316013'),
    usersModel(id: 5, name: 'yasser hamdi', phone: '+201068316013'),
    usersModel(id: 6, name: 'karim hamdi', phone: '+201068316013'), 
    usersModel(id: 7, name: 'salma hamdi', phone: '+201068316013'),
    usersModel(id: 1, name: 'ahmed hamdi', phone: '+201068316013'),
    usersModel(id: 2, name: 'mohamed hamdi', phone: '+201068316013'),
    usersModel(id: 3, name: 'ali hamdi', phone: '+201068316013'),
    usersModel(id: 4, name: 'hassan hamdi', phone: '+201068316013'),
    usersModel(id: 5, name: 'yasser hamdi', phone: '+201068316013'),
    usersModel(id: 6, name: 'karim hamdi', phone: '+201068316013'), 
    usersModel(id: 7, name: 'salma hamdi', phone: '+201068316013'),
    usersModel(id: 1, name: 'ahmed hamdi', phone: '+201068316013'),
    usersModel(id: 2, name: 'mohamed hamdi', phone: '+201068316013'),
    usersModel(id: 3, name: 'ali hamdi', phone: '+201068316013'),
    usersModel(id: 4, name: 'hassan hamdi', phone: '+201068316013'),
    usersModel(id: 5, name: 'yasser hamdi', phone: '+201068316013'),
    usersModel(id: 6, name: 'karim hamdi', phone: '+201068316013'), 
    usersModel(id: 7, name: 'salma hamdi', phone: '+201068316013'),
    usersModel(id: 1, name: 'ahmed hamdi', phone: '+201068316013'),
    usersModel(id: 2, name: 'mohamed hamdi', phone: '+201068316013'),
    usersModel(id: 3, name: 'ali hamdi', phone: '+201068316013'),
    usersModel(id: 4, name: 'hassan hamdi', phone: '+201068316013'),
    usersModel(id: 5, name: 'yasser hamdi', phone: '+201068316013'),
    usersModel(id: 6, name: 'karim hamdi', phone: '+201068316013'), 
    usersModel(id: 7, name: 'salma hamdi', phone: '+201068316013'),
    usersModel(id: 1, name: 'ahmed hamdi', phone: '+201068316013'),
    usersModel(id: 2, name: 'mohamed hamdi', phone: '+201068316013'),
    usersModel(id: 3, name: 'ali hamdi', phone: '+201068316013'),
    usersModel(id: 4, name: 'hassan hamdi', phone: '+201068316013'),
    usersModel(id: 5, name: 'yasser hamdi', phone: '+201068316013'),
    usersModel(id: 6, name: 'karim hamdi', phone: '+201068316013'), 
    usersModel(id: 7, name: 'salma hamdi', phone: '+201068316013'),
    usersModel(id: 1, name: 'ahmed hamdi', phone: '+201068316013'),
    usersModel(id: 2, name: 'mohamed hamdi', phone: '+201068316013'),
    usersModel(id: 3, name: 'ali hamdi', phone: '+201068316013'),
    usersModel(id: 4, name: 'hassan hamdi', phone: '+201068316013'),
    usersModel(id: 5, name: 'yasser hamdi', phone: '+201068316013'),
    usersModel(id: 6, name: 'karim hamdi', phone: '+201068316013'), 
    usersModel(id: 7, name: 'salma hamdi', phone: '+201068316013'),
    usersModel(id: 1, name: 'ahmed hamdi', phone: '+201068316013'),
    usersModel(id: 2, name: 'mohamed hamdi', phone: '+201068316013'),
    usersModel(id: 3, name: 'ali hamdi', phone: '+201068316013'),
    usersModel(id: 4, name: 'hassan hamdi', phone: '+201068316013'),
    usersModel(id: 5, name: 'yasser hamdi', phone: '+201068316013'),
    usersModel(id: 6, name: 'karim hamdi', phone: '+201068316013'), 
    usersModel(id: 7, name: 'salma hamdi', phone: '+201068316013'),
    

    




  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Users',
          style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView.separated(
        itemBuilder: (context, index) => userItems(users[index]),
        separatorBuilder: (context, index) => Padding(
          padding: const EdgeInsetsDirectional.only(start: 20.0),
          child: Divider(height: 1.0),
        ),
        itemCount: users.length,
      ),
    );
  }

  Widget userItems(usersModel user) => Padding(
    padding: const EdgeInsets.all(20.0),
    child: Row(
      children: [
        CircleAvatar(radius: 30.0, child: Text(user.id.toString())),
        SizedBox(width: 20.0),
        Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              user.name,
              style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold),
            ),
            Text(user.phone, style: TextStyle(color: Colors.grey)),
          ],
        ),
      ],
    ),
  );
}
