//
// import 'package:flutter/material.dart';
// import '../db/database_helper.dart';
// import 'add_product.dart';
// import 'login_screen.dart';
// import 'package:intl/intl.dart';
//
// class UserDashboard extends StatefulWidget {
//   final int userId;
//   final String username;
//
//   UserDashboard({
//     required this.userId,
//     required this.username,
//   });
//
//   @override
//   _UserDashboardState createState() => _UserDashboardState();
// }
//
// class _UserDashboardState extends State<UserDashboard> {
//   List products = [];
//   List filteredProducts = [];
//   List<String> categories = ["All"];
//   String selectedCategory = "All";
//   String search = "";
//   bool isDark = false;
//
//   // LOSS
//   double calculateLoss(double price, double used) {
//     return price * ((100 - used) / 100);
//   }
//
//   void loadProducts() async {
//     final db = await DatabaseHelper.instance.database;
//
//     final data = await db.query(
//       'products',
//       where: 'userId=?',
//       whereArgs: [widget.userId],
//     );
//
//     Set<String> cat = {"All"};
//     for (var p in data) {
//       if (p['category'] != null) {
//         cat.add(p['category'].toString());
//       }
//     }
//
//     setState(() {
//       products = data;
//       categories = cat.toList();
//       applyFilter();
//     });
//   }
//
//   void applyFilter() {
//     filteredProducts = products.where((p) {
//       bool matchCategory =
//           selectedCategory == "All" || p['category'] == selectedCategory;
//
//       bool matchSearch = p['name']
//           .toString()
//           .toLowerCase()
//           .contains(search.toLowerCase());
//
//       return matchCategory && matchSearch;
//     }).toList();
//   }
//
//   void deleteProduct(int id) async {
//     final db = await DatabaseHelper.instance.database;
//     await db.delete('products', where: 'id=?', whereArgs: [id]);
//     loadProducts();
//   }
//
//   int getDaysLeft(String date) {
//     DateTime exp = DateFormat('yyyy-MM-dd').parse(date);
//     return exp.difference(DateTime.now()).inDays;
//   }
//
//   void updateUsage(int id, double value) async {
//     final db = await DatabaseHelper.instance.database;
//     await db.update(
//       'products',
//       {'usedPercentage': value},
//       where: 'id=?',
//       whereArgs: [id],
//     );
//     loadProducts();
//   }
//
//   void showUsageDialog(var product) {
//     double value = product['usedPercentage'] ?? 0;
//
//     showDialog(
//       context: context,
//       builder: (_) => AlertDialog(
//         title: Text("Update Usage"),
//         content: StatefulBuilder(
//           builder: (context, setState) {
//             return Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Text("${value.toInt()}%"),
//                 Slider(
//                   value: value,
//                   min: 0,
//                   max: 100,
//                   divisions: 100,
//                   onChanged: (v) {
//                     setState(() => value = v);
//                   },
//                 ),
//               ],
//             );
//           },
//         ),
//         actions: [
//           TextButton(
//             onPressed: () {
//               updateUsage(product['id'], value);
//               Navigator.pop(context);
//             },
//             child: Text("Save"),
//           )
//         ],
//       ),
//     );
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
//     double totalLoss = 0;
//     int expiring = 0;
//
//     for (var p in filteredProducts) {
//       double loss =
//       calculateLoss(p['price'] ?? 0, p['usedPercentage'] ?? 0);
//       totalLoss += loss;
//
//       if (getDaysLeft(p['expiryDate']) <= 7) {
//         expiring++;
//       }
//     }
//
//     return Scaffold(
//       backgroundColor: isDark ? Colors.black : Color(0xFFF3F6FB),
//
//       appBar: AppBar(
//         title: Text("Dashboard"),
//         actions: [
//           IconButton(
//             icon: Icon(isDark ? Icons.dark_mode : Icons.light_mode),
//             onPressed: () {
//               setState(() => isDark = !isDark);
//             },
//           ),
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
//         child: Column(children: [
//
//           // 🔍 SEARCH
//           TextField(
//             decoration: InputDecoration(
//               hintText: "Search...",
//               prefixIcon: Icon(Icons.search),
//             ),
//             onChanged: (val) {
//               search = val;
//               applyFilter();
//               setState(() {});
//             },
//           ),
//
//           SizedBox(height: 10),
//
//           // 📊 SUMMARY
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               card("Products", products.length.toString()),
//               card("Expiring", expiring.toString()),
//               card("Loss", "₹${totalLoss.toStringAsFixed(0)}"),
//             ],
//           ),
//
//           SizedBox(height: 10),
//
//           // FILTER
//           DropdownButton(
//             value: selectedCategory,
//             isExpanded: true,
//             items: categories.map((e) {
//               return DropdownMenuItem(value: e, child: Text(e));
//             }).toList(),
//             onChanged: (v) {
//               selectedCategory = v.toString();
//               applyFilter();
//               setState(() {});
//             },
//           ),
//
//           SizedBox(height: 10),
//
//           // ADD BUTTON
//           ElevatedButton(
//             onPressed: () async {
//               await Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                     builder: (_) => AddProduct(userId: widget.userId)),
//               );
//               loadProducts();
//             },
//             child: Text("Add Product"),
//           ),
//
//           SizedBox(height: 10),
//
//           // LIST
//           Expanded(
//             child: ListView.builder(
//               itemCount: filteredProducts.length,
//               itemBuilder: (_, i) {
//                 var p = filteredProducts[i];
//
//                 double loss = calculateLoss(
//                     p['price'] ?? 0, p['usedPercentage'] ?? 0);
//
//                 int days = getDaysLeft(p['expiryDate']);
//
//                 return Dismissible(
//                   key: Key(p['id'].toString()),
//                   onDismissed: (_) => deleteProduct(p['id']),
//                   child: Card(
//                     child: ListTile(
//                       onTap: () {
//                         int days = getDaysLeft(p['expiryDate']);
//
//                         if (days <= 7) {
//                           showUsageDialog(p);
//                         } else {
//                           ScaffoldMessenger.of(context).showSnackBar(
//                             SnackBar(
//                               content: Text("Usage update allowed only within 7 days of expiry"),
//                             ),
//                           );
//                         }
//                       },
//
//                       title: Text(p['name']),
//                       subtitle: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//
//                           LinearProgressIndicator(
//                             value: (p['usedPercentage'] ?? 0) / 100,
//                           ),
//
//                           Text(
//                             days <= 7
//                                 ? "Used: ${p['usedPercentage'] ?? 0}% (Tap to update)"
//                                 : "Usage locked (available near expiry)",
//                           ),
//                           Text("Loss: ₹${loss.toStringAsFixed(0)}"),
//
//                           Text(
//                             days < 0
//                                 ? "Expired"
//                                 : "Expires in $days days",
//                             style: TextStyle(
//                                 color: days < 3
//                                     ? Colors.red
//                                     : Colors.green),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 );
//               },
//             ),
//           )
//         ]),
//       ),
//     );
//   }
//
//   Widget card(String title, String value) {
//     return Expanded(
//       child: Card(
//         child: Padding(
//           padding: EdgeInsets.all(10),
//           child: Column(
//             children: [
//               Text(title),
//               SizedBox(height: 5),
//               Text(value,
//                   style: TextStyle(
//                       fontWeight: FontWeight.bold, fontSize: 16)),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// ONLY UI IMPROVED — LOGIC FIXED

import 'package:flutter/material.dart';
import '../db/database_helper.dart';
import 'add_product.dart';
import 'login_screen.dart';
import 'package:intl/intl.dart';

class UserDashboard extends StatefulWidget {
  final int userId;
  final String username;

  UserDashboard({
    required this.userId,
    required this.username,
  });

  @override
  _UserDashboardState createState() => _UserDashboardState();
}

class _UserDashboardState extends State<UserDashboard> {
  List products = [];
  List filteredProducts = [];
  List<String> categories = ["All"];
  String selectedCategory = "All";
  String search = "";

  double calculateLoss(double price, double used) {
    return price * ((100 - used) / 100);
  }

  void loadProducts() async {
    final db = await DatabaseHelper.instance.database;

    final data = await db.query(
      'products',
      where: 'userId=?',
      whereArgs: [widget.userId],
    );

    Set<String> cat = {"All"};
    for (var p in data) {
      if (p['category'] != null) {
        cat.add(p['category'].toString());
      }
    }

    setState(() {
      products = data;
      categories = cat.toList();
      applyFilter();
    });
  }

  void applyFilter() {
    filteredProducts = products.where((p) {
      bool matchCategory =
          selectedCategory == "All" || p['category'] == selectedCategory;

      bool matchSearch = p['name']
          .toString()
          .toLowerCase()
          .contains(search.toLowerCase());

      return matchCategory && matchSearch;
    }).toList();
  }

  void deleteProduct(int id) async {
    final db = await DatabaseHelper.instance.database;
    await db.delete('products', where: 'id=?', whereArgs: [id]);
    loadProducts();
  }

  int getDaysLeft(String date) {
    DateTime exp = DateFormat('yyyy-MM-dd').parse(date);
    return exp.difference(DateTime.now()).inDays;
  }

  void updateUsage(int id, double value) async {
    final db = await DatabaseHelper.instance.database;
    await db.update(
      'products',
      {'usedPercentage': value},
      where: 'id=?',
      whereArgs: [id],
    );
    loadProducts();
  }

  void showUsageDialog(var product) {
    double value = product['usedPercentage'] ?? 0;

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("Update Usage"),
        content: StatefulBuilder(
          builder: (context, setState) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text("${value.toInt()}%"),
                Slider(
                  value: value,
                  min: 0,
                  max: 100,
                  divisions: 100,
                  activeColor: Colors.blue,
                  onChanged: (v) {
                    setState(() => value = v);
                  },
                ),
              ],
            );
          },
        ),
        actions: [
          TextButton(
            onPressed: () {
              updateUsage(product['id'], value);
              Navigator.pop(context);
            },
            child: Text("Save"),
          )
        ],
      ),
    );
  }

  @override
  void initState() {
    loadProducts();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    double totalLoss = 0;
    int expiring = 0;

    for (var p in filteredProducts) {
      double used = p['usedPercentage'] ?? 0;

      // ✅ LOSS ONLY WHEN USED > 0
      if (used > 0) {
        double loss = calculateLoss(p['price'] ?? 0, used);
        totalLoss += loss;
      }

      if (getDaysLeft(p['expiryDate']) <= 7) {
        expiring++;
      }
    }

    return Scaffold(
      backgroundColor: Color(0xFFF4F6FA),

      appBar: AppBar(
        elevation: 0,
        title: Text("Dashboard"),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF3A7BD5), Color(0xFF00d2ff)],
            ),
          ),
        ),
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

      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(children: [

          // SEARCH
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30),
              boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 5)],
            ),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search products...",
                prefixIcon: Icon(Icons.search),
                border: InputBorder.none,
              ),
              onChanged: (val) {
                search = val;
                applyFilter();
                setState(() {});
              },
            ),
          ),

          SizedBox(height: 15),

          // SUMMARY
          Row(
            children: [
              buildCard("Products", products.length.toString(), Colors.blue),
              buildCard("Expiring", expiring.toString(), Colors.orange),
              buildCard("Loss", "₹${totalLoss.toStringAsFixed(0)}", Colors.red),
            ],
          ),

          SizedBox(height: 15),

          // FILTER
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: DropdownButton(
              value: selectedCategory,
              isExpanded: true,
              underline: SizedBox(),
              items: categories.map((e) {
                return DropdownMenuItem(value: e, child: Text(e));
              }).toList(),
              onChanged: (v) {
                selectedCategory = v.toString();
                applyFilter();
                setState(() {});
              },
            ),
          ),

          SizedBox(height: 15),

          // ✅ ADD BUTTON FIXED
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              padding: EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              backgroundColor: Color(0xFF3A7BD5),
              foregroundColor: Colors.black, // 👈 FIX
            ),
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (_) => AddProduct(userId: widget.userId)),
              );
              loadProducts();
            },
            icon: Icon(Icons.add),
            label: Text(
              "Add Product",
              style: TextStyle(color: Colors.black),
            ),
          ),

          SizedBox(height: 15),

          // LIST
          Expanded(
            child: ListView.builder(
              itemCount: filteredProducts.length,
              itemBuilder: (_, i) {
                var p = filteredProducts[i];

                double used = p['usedPercentage'] ?? 0;
                double loss = calculateLoss(p['price'] ?? 0, used);

                int days = getDaysLeft(p['expiryDate']);

                return Container(
                  margin: EdgeInsets.only(bottom: 12),
                  child: Card(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15)),
                    elevation: 4,
                    child: ListTile(
                      onTap: () {
                        if (days <= 7) {
                          showUsageDialog(p);
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text("Update only near expiry"),
                            ),
                          );
                        }
                      },

                      title: Text(
                        p['name'],
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),

                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          SizedBox(height: 6),

                          LinearProgressIndicator(
                            value: used / 100,
                          ),

                          SizedBox(height: 6),

                          Text(
                            days <= 7
                                ? "Used: ${used}%"
                                : "Locked",
                          ),

                          // ✅ LOSS FIXED
                          used > 0
                              ? Text(
                            "Loss: ₹${loss.toStringAsFixed(0)}",
                            style: TextStyle(color: Colors.red),
                          )
                              : Text(
                            "Loss after usage",
                            style: TextStyle(color: Colors.grey),
                          ),

                          Text(
                            days < 0
                                ? "Expired"
                                : "Expires in $days days",
                            style: TextStyle(
                                color: days < 3
                                    ? Colors.red
                                    : Colors.green),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          )
        ]),
      ),
    );
  }

  Widget buildCard(String title, String value, Color color) {
    return Expanded(
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 5),
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Text(title),
            SizedBox(height: 5),
            Text(value,
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: color)),
          ],
        ),
      ),
    );
  }
}