

//
import 'package:flutter/material.dart';
import '../db/database_helper.dart';
import 'register_user.dart';
import 'user_detail.dart';
import 'login_screen.dart';

class AdminDashboard extends StatefulWidget {
  @override
  _AdminDashboardState createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  List users = [];

  void loadUsers() async {
    final db = await DatabaseHelper.instance.database;
    final data = await db.query('users');
    setState(() => users = data);
  }

  @override
  void initState() {
    loadUsers();
    super.initState();
  }

  Color getColor(int index) {
    List colors = [
      Colors.blue,
      Colors.purple,
      Colors.teal,
      Colors.orange,
      Colors.pink
    ];
    return colors[index % colors.length];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      appBar: AppBar(
        title: Text("Admin Dashboard"),
        centerTitle: true,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => LoginScreen()),
                    (route) => false,
              );
            },
          )
        ],
      ),

      // ✅ CORRECT STRUCTURE (NO SCROLL ISSUE)
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // HEADER
            Text(
              "Manage Users",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 12),

            // REGISTER BUTTON
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                gradient: LinearGradient(
                  colors: [
                    Color(0xFF4facfe),
                    Color(0xFF00c6ff),
                  ],
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.blue.withOpacity(0.3),
                    blurRadius: 8,
                    offset: Offset(0, 4),
                  )
                ],
              ),
              child: ElevatedButton(
                onPressed: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => RegisterUser()),
                  );
                  loadUsers();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  padding: EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.person_add, color: Colors.white),
                    SizedBox(width: 8),
                    Text(
                      "Register User",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 15),

            // ✅ THIS FIXES EVERYTHING
            Expanded(
              child: users.isEmpty
                  ? Center(child: Text("No users found"))
                  : ListView.builder(
                itemCount: users.length,
                itemBuilder: (_, i) {
                  return Container(
                    margin: EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 8,
                          offset: Offset(0, 3),
                        )
                      ],
                    ),
                    child: ListTile(
                      contentPadding: EdgeInsets.all(12),

                      leading: CircleAvatar(
                        radius: 25,
                        backgroundColor:
                        getColor(i).withOpacity(0.2),
                        child: Text(
                          users[i]['name'][0].toUpperCase(),
                          style: TextStyle(
                            color: getColor(i),
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                      ),

                      title: Text(
                        users[i]['name'],
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),

                      subtitle: Text(users[i]['username']),

                      trailing:
                      Icon(Icons.arrow_forward_ios, size: 16),

                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                UserDetail(user: users[i]),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}




//with delete
// import 'package:flutter/material.dart';
// import '../db/database_helper.dart';
// import 'register_user.dart';
// import 'user_detail.dart';
// import 'login_screen.dart';
//
// class AdminDashboard extends StatefulWidget {
//   @override
//   _AdminDashboardState createState() => _AdminDashboardState();
// }
//
// class _AdminDashboardState extends State<AdminDashboard> {
//   List users = [];
//
//   void loadUsers() async {
//     final db = await DatabaseHelper.instance.database;
//     final data = await db.query('users');
//     setState(() => users = data);
//   }
//
//   @override
//   void initState() {
//     loadUsers();
//     super.initState();
//   }
//
//   // ✅ DELETE USER + PRODUCTS
//   void deleteUser(int userId) async {
//     final db = await DatabaseHelper.instance.database;
//
//     // delete products first
//     await db.delete(
//       'products',
//       where: 'userId=?',
//       whereArgs: [userId],
//     );
//
//     // delete user
//     await db.delete(
//       'users',
//       where: 'id=?',
//       whereArgs: [userId],
//     );
//
//     loadUsers();
//   }
//
//   Color getColor(int index) {
//     List colors = [
//       Colors.blue,
//       Colors.purple,
//       Colors.teal,
//       Colors.orange,
//       Colors.pink
//     ];
//     return colors[index % colors.length];
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey[100],
//
//       appBar: AppBar(
//         title: Text("Admin Dashboard"),
//         centerTitle: true,
//         elevation: 0,
//         actions: [
//           IconButton(
//             icon: Icon(Icons.logout),
//             onPressed: () {
//               Navigator.pushAndRemoveUntil(
//                 context,
//                 MaterialPageRoute(builder: (_) => LoginScreen()),
//                     (route) => false,
//               );
//             },
//           )
//         ],
//       ),
//
//       body: Padding(
//         padding: EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//
//             Text(
//               "Manage Users",
//               style: TextStyle(
//                 fontSize: 20,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//
//             SizedBox(height: 12),
//
//             // REGISTER BUTTON
//             Container(
//               width: double.infinity,
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(12),
//                 gradient: LinearGradient(
//                   colors: [
//                     Color(0xFF4facfe),
//                     Color(0xFF00c6ff),
//                   ],
//                 ),
//               ),
//               child: ElevatedButton(
//                 onPressed: () async {
//                   await Navigator.push(
//                     context,
//                     MaterialPageRoute(builder: (_) => RegisterUser()),
//                   );
//                   loadUsers();
//                 },
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.transparent,
//                   shadowColor: Colors.transparent,
//                 ),
//                 child: Text("Register User"),
//               ),
//             ),
//
//             SizedBox(height: 15),
//
//             // USER LIST
//             Expanded(
//               child: users.isEmpty
//                   ? Center(child: Text("No users found"))
//                   : ListView.builder(
//                 itemCount: users.length,
//                 itemBuilder: (_, i) {
//                   return Container(
//                     margin: EdgeInsets.symmetric(vertical: 8),
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(15),
//                       boxShadow: [
//                         BoxShadow(
//                           color: Colors.black12,
//                           blurRadius: 8,
//                         )
//                       ],
//                     ),
//                     child: ListTile(
//                       contentPadding: EdgeInsets.all(12),
//
//                       leading: CircleAvatar(
//                         radius: 25,
//                         backgroundColor:
//                         getColor(i).withOpacity(0.2),
//                         child: Text(
//                           users[i]['name'][0].toUpperCase(),
//                           style: TextStyle(
//                             color: getColor(i),
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                       ),
//
//                       title: Text(users[i]['name']),
//                       subtitle: Text(users[i]['username']),
//
//                       // 🔥 UPDATED TRAILING (VIEW + DELETE)
//                       trailing: Row(
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//
//                           // VIEW
//                           Icon(Icons.arrow_forward_ios, size: 16),
//
//                           SizedBox(width: 5),
//
//                           // DELETE
//                           IconButton(
//                             icon: Icon(Icons.delete,
//                                 color: Colors.red),
//                             onPressed: () {
//                               showDialog(
//                                 context: context,
//                                 builder: (_) => AlertDialog(
//                                   title: Text("Delete User"),
//                                   content: Text(
//                                       "Delete user and all products?"),
//                                   actions: [
//                                     TextButton(
//                                       onPressed: () =>
//                                           Navigator.pop(context),
//                                       child: Text("Cancel"),
//                                     ),
//                                     TextButton(
//                                       onPressed: () {
//                                         deleteUser(
//                                             users[i]['id']);
//                                         Navigator.pop(context);
//                                       },
//                                       child: Text(
//                                         "Delete",
//                                         style: TextStyle(
//                                             color: Colors.red),
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               );
//                             },
//                           ),
//                         ],
//                       ),
//
//                       onTap: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (_) =>
//                                 UserDetail(user: users[i]),
//                           ),
//                         );
//                       },
//                     ),
//                   );
//                 },
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }