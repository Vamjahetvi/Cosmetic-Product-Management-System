// import 'package:flutter/material.dart';
// import '../db/database_helper.dart';
// import '../utils/validators.dart';
//
// class RegisterUser extends StatefulWidget {
//   @override
//   _RegisterUserState createState() => _RegisterUserState();
// }
//
// class _RegisterUserState extends State<RegisterUser> {
//   final _formKey = GlobalKey<FormState>();
//
//   TextEditingController name = TextEditingController();
//   TextEditingController username = TextEditingController();
//   TextEditingController password = TextEditingController();
//
//   void saveUser() async {
//     if (!_formKey.currentState!.validate()) return;
//
//     final db = await DatabaseHelper.instance.database;
//
//     await db.insert('users', {
//       'name': name.text,
//       'username': username.text,
//       'password': password.text,
//     });
//
//     ScaffoldMessenger.of(context)
//         .showSnackBar(SnackBar(content: Text("User Registered Successfully")));
//
//     Navigator.pop(context);
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Register User"),
//         centerTitle: true,
//       ),
//       body: Center(
//         child: SingleChildScrollView(
//           child: Card(
//             elevation: 5,
//             margin: EdgeInsets.all(20),
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(15),
//             ),
//             child: Padding(
//               padding: EdgeInsets.all(20),
//               child: Form(
//                 key: _formKey,
//                 child: Column(
//                   children: [
//                     Icon(Icons.person_add, size: 60, color: Colors.blue),
//
//                     SizedBox(height: 10),
//                     Text(
//                       "Create New User",
//                       style:
//                       TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                     ),
//
//                     SizedBox(height: 20),
//
//                     // NAME
//                     TextFormField(
//                       controller: name,
//                       decoration: InputDecoration(
//                         labelText: "Name",
//                         prefixIcon: Icon(Icons.person),
//                         border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(10),
//                         ),
//                       ),
//                       validator: (value) {
//                         if (value == null || value.isEmpty) {
//                           return "Name is required";
//                         }
//                         return null;
//                       },
//                     ),
//
//                     SizedBox(height: 15),
//
//                     // USERNAME
//                     TextFormField(
//                       controller: username,
//                       decoration: InputDecoration(
//                         labelText: "Username",
//                         prefixIcon: Icon(Icons.account_circle),
//                         border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(10),
//                         ),
//                       ),
//                       validator: (value) {
//                         if (value == null || value.isEmpty) {
//                           return "Username is required";
//                         }
//                         return null;
//                       },
//                     ),
//
//                     SizedBox(height: 15),
//
//                     // PASSWORD
//                     TextFormField(
//                       controller: password,
//                       obscureText: true,
//                       decoration: InputDecoration(
//                         labelText: "Password",
//                         prefixIcon: Icon(Icons.lock),
//                         border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(10),
//                         ),
//                       ),
//                       validator: (value) {
//                         if (value == null || value.isEmpty) {
//                           return "Password is required";
//                         }
//
//                         if (!Validators.isValidPassword(value)) {
//                           return "Min 6 chars, 1 Upper, 1 lower, 1 number, 1 special";
//                         }
//
//                         return null;
//                       },
//                     ),
//
//                     SizedBox(height: 20),
//
//                     // BUTTON
//                     SizedBox(
//                       width: double.infinity,
//                       child: ElevatedButton(
//                         onPressed: saveUser,
//                         style: ElevatedButton.styleFrom(
//                           padding: EdgeInsets.symmetric(vertical: 15),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(10),
//                           ),
//                         ),
//                         child: Text(
//                           "Register",
//                           style: TextStyle(fontSize: 16),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import '../db/database_helper.dart';
import '../utils/validators.dart';

class RegisterUser extends StatefulWidget {
  @override
  _RegisterUserState createState() => _RegisterUserState();
}

class _RegisterUserState extends State<RegisterUser> {
  final _formKey = GlobalKey<FormState>();

  TextEditingController name = TextEditingController();
  TextEditingController username = TextEditingController();
  TextEditingController password = TextEditingController();

  void saveUser() async {
    if (!_formKey.currentState!.validate()) return;

    final db = await DatabaseHelper.instance.database;

    await db.insert('users', {
      'name': name.text,
      'username': username.text,
      'password': password.text,
    });

    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text("User Registered Successfully")));

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Register User"),
        centerTitle: true,
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Card(
            elevation: 5,
            margin: EdgeInsets.all(20),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    Icon(Icons.person_add, size: 60, color: Colors.blue),

                    SizedBox(height: 10),
                    Text(
                      "Create New User",
                      style:
                      TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),

                    SizedBox(height: 20),

                    // NAME
                    TextFormField(
                      controller: name,
                      decoration: InputDecoration(
                        labelText: "Name",
                        prefixIcon: Icon(Icons.person),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Name is required";
                        }
                        return null;
                      },
                    ),

                    SizedBox(height: 15),

                    // USERNAME
                    TextFormField(
                      controller: username,
                      decoration: InputDecoration(
                        labelText: "Username",
                        prefixIcon: Icon(Icons.account_circle),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Username is required";
                        }
                        return null;
                      },
                    ),

                    SizedBox(height: 15),

                    // PASSWORD
                    TextFormField(
                      controller: password,
                      obscureText: true,
                      decoration: InputDecoration(
                        labelText: "Password",
                        prefixIcon: Icon(Icons.lock),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Password is required";
                        }

                        if (!Validators.isValidPassword(value)) {
                          return "Min 6 chars, 1 Upper, 1 lower, 1 number, 1 special";
                        }

                        return null;
                      },
                    ),

                    SizedBox(height: 20),

                    // BUTTON
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: saveUser,
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.symmetric(vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: Text(
                          "Register",
                          style: TextStyle(fontSize: 16),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}