// import 'package:flutter/material.dart';
// import 'package:test_app/shared/components/components.dart';

// class LoginScreen extends StatefulWidget {
//   LoginScreen({super.key});

//   @override
//   State<LoginScreen> createState() => _LoginScreenState();
// }

// class _LoginScreenState extends State<LoginScreen> {
//   final emailcontroller = TextEditingController();

//   final passwordcontroller = TextEditingController();

//   final formKey = GlobalKey<FormState>();

//    bool obscurePassword = true;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(leading: Icon(Icons.login), title: Text('login screen')),
//       body:Center(
//         child: Padding(
//           padding: const EdgeInsets.all(8.0),
//           child: SingleChildScrollView(
//             child: Form(
//               key: formKey,
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     'Login',
//                     style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold),
//                   ),
//                   SizedBox(height: 20.0),
//                   defaultFormField(
//                     controller: emailcontroller, 
//                     keyboardType: TextInputType.emailAddress, 
//                     validator: (value) => value!.isEmpty ? 'email must not be empty' : null, 
//                     label: 'Email Address', 
//                     prefixIcon: Icons.email,
//                     onChange: (value) {
//                       print(value);
//                     },
//                     onSubmit: (value) {
//                       print(value);
//                     },
//                     ),
//                     SizedBox(height: 10.0),
                  
//                   defaultFormField(
//                     controller: passwordcontroller, 
//                     keyboardType: TextInputType.visiblePassword, 
//                     validator: (value) => value!.isEmpty ? 'password must not be empty' : null, 
//                     label: 'Password', 
//                     prefixIcon: Icons.lock,
//                     suffixIcon: 
//                     IconButton(
//                       onPressed: (){
//                         setState(() {
//                           obscurePassword = !obscurePassword;
//                         });
                        
//                       },
//                        icon: Icon(
//                         obscurePassword ? Icons.visibility : Icons.visibility_off,
//                     ),),
//                     obscureText: obscurePassword,
//                     onChange: (value) {
//                       print(value);
//                     },
//                     onSubmit: (value) {
//                       print(value);
//                     },
//                     ),
//                     SizedBox(height: 20.0),
//                   Container(
//                     color: Colors.blue,
//                     width: double.infinity,
//                     child: MaterialButton(
//                       onPressed: () {
//                         if (formKey.currentState!.validate()) {
//                           print(emailcontroller.text);
//                           print(passwordcontroller.text);
//                         }
//                       },
//                       child: Text(
//                         'Login',
//                         style: TextStyle(fontSize: 20.0, color: Colors.white),
//                       ),
//                     ),
//                   ),
//                   SizedBox(height: 5,),
//                   Row(
//                     children: [
//                       Text('Don\'t have an account?'),
//                       TextButton(onPressed: () {}, child: Text('Register Now'))
//                     ],
//                   )
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
