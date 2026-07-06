// import 'package:flutter/material.dart';
// import '../db/database_helper.dart';
//
// class UserDetail extends StatefulWidget {
//   final Map user;
//   UserDetail({required this.user});
//
//   @override
//   _UserDetailState createState() => _UserDetailState();
// }
//
// class _UserDetailState extends State<UserDetail> {
//   List products = [];
//
//   void loadProducts() async {
//     final db = await DatabaseHelper.instance.database;
//
//     final data = await db.query(
//       'products',
//       where: 'userId=?',
//       whereArgs: [widget.user['id']],
//     );
//
//     setState(() => products = data);
//   }
//
//   @override
//   void initState() {
//     loadProducts();
//     super.initState();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("User Detail")),
//       body: Column(
//         children: [
//           Text("Name: ${widget.user['name']}"),
//           Text("Username: ${widget.user['username']}"),
//           Divider(),
//           Text("User Products", style: TextStyle(fontSize: 18)),
//
//           Expanded(
//             child: ListView.builder(
//               itemCount: products.length,
//               itemBuilder: (_, i) {
//                 return Card(
//                   margin: EdgeInsets.all(8),
//                   child: ListTile(
//                     leading: Image.asset(
//                       products[i]['image'],
//                       width: 50,
//                       height: 50,
//                       fit: BoxFit.cover,
//                     ),
//                     title: Text(products[i]['name']),
//                     subtitle: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(products[i]['description']),
//                         Text(products[i]['expiryDate']),
//                       ],
//                     ),
//                   ),
//                 );
//               },
//             ),
//           )
//         ],
//       ),
//     );
//   }
// }

//new one
// import 'package:flutter/material.dart';
// import '../db/database_helper.dart';
// import 'package:intl/intl.dart';
//
// class UserDetail extends StatefulWidget {
//   final Map user;
//   UserDetail({required this.user});
//
//   @override
//   _UserDetailState createState() => _UserDetailState();
// }
//
// class _UserDetailState extends State<UserDetail> {
//   List products = [];
//
//   void loadProducts() async {
//     final db = await DatabaseHelper.instance.database;
//
//     final data = await db.query(
//       'products',
//       where: 'userId=?',
//       whereArgs: [widget.user['id']],
//     );
//
//     setState(() => products = data);
//   }
//
//   // ✅ SAME LOGIC AS USER DASHBOARD
//   bool isExpiringSoon(String date) {
//     DateTime exp = DateFormat('yyyy-MM-dd').parse(date);
//     return exp.difference(DateTime.now()).inDays <= 7;
//   }
//
//   @override
//   void initState() {
//     loadProducts();
//     super.initState();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("User Detail")),
//       body: Column(
//         children: [
//           SizedBox(height: 10),
//           Text("Name: ${widget.user['name']}"),
//           Text("Username: ${widget.user['username']}"),
//
//           SizedBox(height: 10),
//           Divider(),
//           Text("User Products", style: TextStyle(fontSize: 18)),
//
//           Expanded(
//             child: ListView.builder(
//               itemCount: products.length,
//               itemBuilder: (_, i) {
//                 return Card(
//                   margin: EdgeInsets.all(8),
//                   child: ListTile(
//                     leading: Image.asset(
//                       products[i]['image'],
//                       width: 50,
//                       height: 50,
//                       fit: BoxFit.cover,
//                     ),
//                     title: Text(products[i]['name']),
//                     subtitle: Text(
//                       isExpiringSoon(products[i]['expiryDate'])
//                           ? "⚠ Expiring Soon"
//                           : "Safe",
//                       style: TextStyle(
//                         color: isExpiringSoon(products[i]['expiryDate'])
//                             ? Colors.red
//                             : Colors.green,
//                       ),
//                     ),
//                   ),
//                 );
//               },
//             ),
//           )
//         ],
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import '../db/database_helper.dart';
import 'package:intl/intl.dart';

class UserDetail extends StatefulWidget {
  final Map user;
  UserDetail({required this.user});

  @override
  _UserDetailState createState() => _UserDetailState();
}

class _UserDetailState extends State<UserDetail> {
  List products = [];

  void loadProducts() async {
    final db = await DatabaseHelper.instance.database;

    final data = await db.query(
      'products',
      where: 'userId=?',
      whereArgs: [widget.user['id']],
    );

    setState(() => products = data);
  }

  bool isExpiringSoon(String date) {
    DateTime exp = DateFormat('yyyy-MM-dd').parse(date);
    return exp.difference(DateTime.now()).inDays <= 7;
  }

  @override
  void initState() {
    loadProducts();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      appBar: AppBar(
        title: Text("User Detail"),
        centerTitle: true,
      ),

      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [

            // 🔥 USER INFO CARD
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 6,
                    offset: Offset(0, 3),
                  )
                ],
              ),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.blue.shade100,
                    child: Text(
                      widget.user['name'][0].toUpperCase(),
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                  ),

                  SizedBox(height: 10),

                  Text(
                    widget.user['name'],
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  SizedBox(height: 4),

                  Text(
                    widget.user['username'],
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),

            SizedBox(height: 15),

            // 🔥 TITLE
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "User Products",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            SizedBox(height: 10),

            // 🔥 PRODUCT LIST
            Expanded(
              child: products.isEmpty
                  ? Center(child: Text("No products found"))
                  : ListView.builder(
                itemCount: products.length,
                itemBuilder: (_, i) {
                  bool expiring =
                  isExpiringSoon(products[i]['expiryDate']);

                  return Container(
                    margin: EdgeInsets.symmetric(vertical: 6),
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 6,
                          offset: Offset(0, 3),
                        )
                      ],
                    ),
                    child: Row(
                      children: [

                        // IMAGE
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.asset(
                            products[i]['image'],
                            width: 55,
                            height: 55,
                            fit: BoxFit.cover,
                          ),
                        ),

                        SizedBox(width: 12),

                        // DETAILS
                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                            CrossAxisAlignment.start,
                            children: [

                              Text(
                                products[i]['name'],
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 15,
                                ),
                              ),

                              SizedBox(height: 4),

                              // STATUS BADGE
                              Container(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 3),
                                decoration: BoxDecoration(
                                  color: expiring
                                      ? Colors.red.withOpacity(0.1)
                                      : Colors.green.withOpacity(0.1),
                                  borderRadius:
                                  BorderRadius.circular(8),
                                ),
                                child: Text(
                                  expiring
                                      ? "⚠ Expiring Soon"
                                      : "Safe",
                                  style: TextStyle(
                                    color: expiring
                                        ? Colors.red
                                        : Colors.green,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}