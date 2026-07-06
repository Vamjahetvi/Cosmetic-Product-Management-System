// // import 'package:flutter/material.dart';
// // import '../db/database_helper.dart';
// // import 'admin_dashboard.dart';
// // import 'user_dashboard.dart';
// //
// // class LoginScreen extends StatefulWidget {
// //   @override
// //   _LoginScreenState createState() => _LoginScreenState();
// // }
// //
// // class _LoginScreenState extends State<LoginScreen> {
// //   TextEditingController username = TextEditingController();
// //   TextEditingController password = TextEditingController();
// //
// //   void login() async {
// //     if (username.text == "Admin" && password.text == "Admin@123") {
// //       Navigator.push(
// //           context, MaterialPageRoute(builder: (_) => AdminDashboard()));
// //       return;
// //     }
// //
// //     final db = await DatabaseHelper.instance.database;
// //
// //     final result = await db.query(
// //       'users',
// //       where: 'username=? AND password=?',
// //       whereArgs: [username.text, password.text],
// //     );
// //
// //     if (result.isNotEmpty) {
// //       Navigator.push(
// //         context,
// //         MaterialPageRoute(
// //           builder: (_) => UserDashboard(userId: result[0]['id'] as int),
// //         ),
// //       );
// //     } else {
// //       ScaffoldMessenger.of(context)
// //           .showSnackBar(SnackBar(content: Text("Invalid Login")));
// //     }
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(title: Text("Login")),
// //       body: Padding(
// //         padding: EdgeInsets.all(20),
// //         child: Column(
// //           children: [
// //             TextField(controller: username, decoration: InputDecoration(labelText: "Username")),
// //             TextField(controller: password, decoration: InputDecoration(labelText: "Password"), obscureText: true),
// //             SizedBox(height: 20),
// //             ElevatedButton(onPressed: login, child: Text("Login")),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }
//
//
//
// //new one
// import 'package:flutter/material.dart';
// import '../db/database_helper.dart';
// import 'admin_dashboard.dart';
// import 'user_dashboard.dart';
//
// class LoginScreen extends StatefulWidget {
//   @override
//   _LoginScreenState createState() => _LoginScreenState();
// }
//
// class _LoginScreenState extends State<LoginScreen> {
//   TextEditingController username = TextEditingController();
//   TextEditingController password = TextEditingController();
//
//   void clearFields() {
//     username.clear();
//     password.clear();
//   }
//
//   void login() async {
//     if (username.text == "Admin" && password.text == "Admin@123") {
//       clearFields();
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (_) => AdminDashboard()),
//       );
//       return;
//     }
//
//     final db = await DatabaseHelper.instance.database;
//
//     final result = await db.query(
//       'users',
//       where: 'username=? AND password=?',
//       whereArgs: [username.text, password.text],
//     );
//
//     if (result.isNotEmpty) {
//       clearFields();
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(
//           builder: (_) => UserDashboard(userId: result[0]['id'] as int),
//         ),
//       );
//     } else {
//       clearFields();
//       ScaffoldMessenger.of(context)
//           .showSnackBar(SnackBar(content: Text("Invalid Login")));
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Login")),
//       body: Padding(
//         padding: EdgeInsets.all(20),
//         child: Column(
//           children: [
//             TextField(
//               controller: username,
//               decoration: InputDecoration(labelText: "Username"),
//             ),
//             TextField(
//               controller: password,
//               decoration: InputDecoration(labelText: "Password"),
//               obscureText: true,
//             ),
//             SizedBox(height: 20),
//             ElevatedButton(onPressed: login, child: Text("Login")),
//           ],
//         ),
//       ),
//     );
//   }
// }

//
// import 'package:flutter/material.dart';
// import '../db/database_helper.dart';
// import 'admin_dashboard.dart';
// import 'user_dashboard.dart';
//
// class LoginScreen extends StatefulWidget {
//   @override
//   _LoginScreenState createState() => _LoginScreenState();
// }
//
// class _LoginScreenState extends State<LoginScreen> {
//   final _formKey = GlobalKey<FormState>();
//
//   TextEditingController username = TextEditingController();
//   TextEditingController password = TextEditingController();
//
//   bool isPasswordVisible = false;
//
//   void clearFields() {
//     username.clear();
//     password.clear();
//   }
//
//   void login() async {
//     if (!_formKey.currentState!.validate()) return;
//
//     // ADMIN LOGIN
//     if (username.text == "Admin" && password.text == "Admin@123") {
//       clearFields();
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (_) => AdminDashboard()),
//       );
//       return;
//     }
//
//     // USER LOGIN
//     final db = await DatabaseHelper.instance.database;
//
//     final result = await db.query(
//       'users',
//       where: 'username=? AND password=?',
//       whereArgs: [username.text, password.text],
//     );
//
//     if (result.isNotEmpty) {
//       clearFields();
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(
//           builder: (_) => UserDashboard(userId: result[0]['id'] as int,),
//
//         ),
//       );
//     } else {
//       clearFields();
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text("Invalid Username or Password"),
//           backgroundColor: Colors.red,
//         ),
//       );
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey[100],
//
//       body: Center(
//         child: SingleChildScrollView(
//           child: Card(
//             elevation: 8,
//             margin: EdgeInsets.all(20),
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(20),
//             ),
//             child: Padding(
//               padding: EdgeInsets.all(25),
//               child: Form(
//                 key: _formKey,
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//
//                     // ICON
//                     Icon(Icons.lock, size: 70, color: Colors.blue),
//
//                     SizedBox(height: 10),
//
//                     Text(
//                       "Cosmetic App Login",
//                       style: TextStyle(
//                         fontSize: 20,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//
//                     SizedBox(height: 25),
//
//                     // USERNAME
//                     TextFormField(
//                       controller: username,
//                       decoration: InputDecoration(
//                         labelText: "Username",
//                         prefixIcon: Icon(Icons.person),
//                         border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(12),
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
//                     SizedBox(height: 20),
//
//                     // PASSWORD
//                     TextFormField(
//                       controller: password,
//                       obscureText: !isPasswordVisible,
//                       decoration: InputDecoration(
//                         labelText: "Password",
//                         prefixIcon: Icon(Icons.lock),
//                         suffixIcon: IconButton(
//                           icon: Icon(
//                             isPasswordVisible
//                                 ? Icons.visibility
//                                 : Icons.visibility_off,
//                           ),
//                           onPressed: () {
//                             setState(() {
//                               isPasswordVisible = !isPasswordVisible;
//                             });
//                           },
//                         ),
//                         border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                       ),
//                       validator: (value) {
//                         if (value == null || value.isEmpty) {
//                           return "Password is required";
//                         }
//                         return null;
//                       },
//                     ),
//
//                     SizedBox(height: 25),
//
//                     // LOGIN BUTTON
//                     SizedBox(
//                       width: double.infinity,
//                       child: ElevatedButton(
//                         onPressed: login,
//                         style: ElevatedButton.styleFrom(
//                           padding: EdgeInsets.symmetric(vertical: 15),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                           backgroundColor: Colors.blue,
//                         ),
//                         child: Text(
//                           "Login",
//                           style: TextStyle(fontSize: 16),
//                         ),
//                       ),
//                     ),
//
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
import 'admin_dashboard.dart';
import 'user_dashboard.dart';

class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  TextEditingController username = TextEditingController();
  TextEditingController password = TextEditingController();

  bool isPasswordVisible = false;

  void clearFields() {
    username.clear();
    password.clear();
  }

  void login() async {
    if (!_formKey.currentState!.validate()) return;

    // ADMIN LOGIN
    if (username.text == "Admin" && password.text == "Admin@123") {
      clearFields();
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => AdminDashboard()),
      );
      return;
    }

    // USER LOGIN
    final db = await DatabaseHelper.instance.database;

    final result = await db.query(
      'users',
      where: 'username=? AND password=?',
      whereArgs: [username.text, password.text],
    );

    if (result.isNotEmpty) {
      clearFields();

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => UserDashboard(
            userId: result[0]['id'] as int,
            username: result[0]['username'].toString(), // ✅ FIX
          ),
        ),
      );
    } else {
      clearFields();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Invalid Username or Password"),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: Center(
        child: SingleChildScrollView(
          child: Card(
            elevation: 8,
            margin: EdgeInsets.all(20),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: EdgeInsets.all(25),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [

                    Icon(Icons.lock, size: 70, color: Colors.blue),

                    SizedBox(height: 10),

                    Text(
                      "Cosmetic App Login",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 25),

                    TextFormField(
                      controller: username,
                      decoration: InputDecoration(
                        labelText: "Username",
                        prefixIcon: Icon(Icons.person),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Username is required";
                        }
                        return null;
                      },
                    ),

                    SizedBox(height: 20),

                    TextFormField(
                      controller: password,
                      obscureText: !isPasswordVisible,
                      decoration: InputDecoration(
                        labelText: "Password",
                        prefixIcon: Icon(Icons.lock),
                        suffixIcon: IconButton(
                          icon: Icon(
                            isPasswordVisible
                                ? Icons.visibility
                                : Icons.visibility_off,
                          ),
                          onPressed: () {
                            setState(() {
                              isPasswordVisible = !isPasswordVisible;
                            });
                          },
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Password is required";
                        }
                        return null;
                      },
                    ),

                    SizedBox(height: 25),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: login,
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.symmetric(vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          backgroundColor: Colors.blue,
                        ),
                        child: Text(
                          "Login",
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