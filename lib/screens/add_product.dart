// import 'package:flutter/material.dart';
// import '../db/database_helper.dart';
// import 'package:intl/intl.dart';
//
// class AddProduct extends StatefulWidget {
//   final int userId;
//   AddProduct({required this.userId});
//
//   @override
//   _AddProductState createState() => _AddProductState();
// }
//
// class _AddProductState extends State<AddProduct> {
//   TextEditingController name = TextEditingController();
//   TextEditingController desc = TextEditingController();
//
//   String selectedImage = "assets/images/cream.png";
//   DateTime? selectedDate;
//
//   List images = [
//     "assets/images/cream.png",
//     "assets/images/lipstick.png",
//
//   ];
//
//   void saveProduct() async {
//     if (selectedDate == null) return;
//
//     final db = await DatabaseHelper.instance.database;
//
//     await db.insert('products', {
//       'userId': widget.userId,
//       'name': name.text,
//       'description': desc.text,
//       'image': selectedImage,
//       'expiryDate': DateFormat('yyyy-MM-dd').format(selectedDate!)
//     });
//
//     Navigator.pop(context);
//   }
//
//   pickDate() async {
//     DateTime? picked = await showDatePicker(
//       context: context,
//       initialDate: DateTime.now(),
//       firstDate: DateTime(2020),
//       lastDate: DateTime(2030),
//     );
//
//     setState(() => selectedDate = picked);
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Add Product")),
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             DropdownButton(
//               value: selectedImage,
//               items: images.map((img) {
//                 return DropdownMenuItem(
//                   value: img,
//                   child: Row(
//                     children: [
//                       Image.asset(img, height: 40),
//                       SizedBox(width: 10),
//                       Text(img.split('/').last),
//                     ],
//                   ),
//                 );
//               }).toList(),
//               onChanged: (value) {
//                 setState(() => selectedImage = value.toString());
//               },
//             ),
//
//             TextField(
//               controller: name,
//               decoration: InputDecoration(labelText: "Product Name"),
//             ),
//
//             TextField(
//               controller: desc,
//               decoration: InputDecoration(labelText: "Description"),
//             ),
//
//             ElevatedButton(
//               onPressed: pickDate,
//               child: Text("Select Expiry Date"),
//             ),
//
//             ElevatedButton(
//               onPressed: saveProduct,
//               child: Text("Save"),
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import '../db/database_helper.dart';
// import 'package:intl/intl.dart';
//
// class AddProduct extends StatefulWidget {
//   final int userId;
//   AddProduct({required this.userId});
//
//   @override
//   _AddProductState createState() => _AddProductState();
// }
//
// class _AddProductState extends State<AddProduct> {
//   TextEditingController name = TextEditingController();
//   TextEditingController desc = TextEditingController();
//
//   String selectedImage = "assets/images/cream.png";
//   DateTime? selectedDate;
//
//   List images = [
//     "assets/images/cream.png",
//     "assets/images/lipstick.png",
//     "assets/images/a.jpg",
//     "assets/images/b.jpg",
//     "assets/images/c.jpg",
//     "assets/images/e.jpg",
//     "assets/images/f.png",
//     "assets/images/g.jpg",
//     "assets/images/h.jpg",
//     "assets/images/i.jpg",
//     "assets/images/j.jpg",
//     "assets/images/k.jpg",
//
//
//     // 👉 future me aur images add kar sakte ho
//   ];
//
//   /// 🔥 SAVE DATA
//   void saveProduct() async {
//     if (selectedDate == null) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("Select expiry date")),
//       );
//       return;
//     }
//
//     final db = await DatabaseHelper.instance.database;
//
//     await db.insert('products', {
//       'userId': widget.userId,
//       'name': name.text,
//       'description': desc.text,
//       'image': selectedImage,
//       'expiryDate': DateFormat('yyyy-MM-dd').format(selectedDate!)
//     });
//
//     Navigator.pop(context);
//   }
//
//   /// 🔥 DATE PICKER (NO PAST DATE)
//   pickDate() async {
//     DateTime? picked = await showDatePicker(
//       context: context,
//       initialDate: DateTime.now(),
//       firstDate: DateTime.now(), // ❌ no past
//       lastDate: DateTime(2030),
//     );
//
//     if (picked != null) {
//       setState(() => selectedDate = picked);
//     }
//   }
//
//   /// 🔥 IMAGE PICKER POPUP (GRID STYLE)
//   void openImagePicker() {
//     showModalBottomSheet(
//       context: context,
//       shape: RoundedRectangleBorder(
//         borderRadius:
//         BorderRadius.vertical(top: Radius.circular(20)),
//       ),
//       builder: (context) {
//         return Padding(
//           padding: EdgeInsets.all(12),
//           child: GridView.builder(
//             itemCount: images.length,
//             gridDelegate:
//             SliverGridDelegateWithFixedCrossAxisCount(
//               crossAxisCount: 3,
//               crossAxisSpacing: 10,
//               mainAxisSpacing: 10,
//             ),
//             itemBuilder: (context, index) {
//               String img = images[index];
//               bool isSelected = selectedImage == img;
//
//               return GestureDetector(
//                 onTap: () {
//                   setState(() => selectedImage = img);
//                   Navigator.pop(context);
//                 },
//                 child: Container(
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(12),
//                     border: Border.all(
//                       color: isSelected
//                           ? Colors.blue
//                           : Colors.grey.shade300,
//                       width: isSelected ? 2 : 1,
//                     ),
//                     color: Colors.grey[100],
//                   ),
//                   child: Padding(
//                     padding: EdgeInsets.all(8),
//                     child: Image.asset(img),
//                   ),
//                 ),
//               );
//             },
//           ),
//         );
//       },
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Color(0xffF5F6FA),
//       appBar: AppBar(
//         title: Text("Add Product"),
//         centerTitle: true,
//         elevation: 0,
//       ),
//       body: SingleChildScrollView(
//         padding: EdgeInsets.all(16),
//         child: Column(
//           children: [
//
//             /// 🔥 IMAGE SELECTOR
//             InkWell(
//               onTap: openImagePicker,
//               child: Container(
//                 padding: EdgeInsets.all(12),
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(16),
//                   boxShadow: [
//                     BoxShadow(
//                         color: Colors.black12,
//                         blurRadius: 8,
//                         offset: Offset(0, 4))
//                   ],
//                 ),
//                 child: Column(
//                   crossAxisAlignment:
//                   CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       "Select Product",
//                       style: TextStyle(
//                           fontSize: 16,
//                           fontWeight: FontWeight.bold),
//                     ),
//                     SizedBox(height: 10),
//
//                     /// Selected Image Preview
//                     Center(
//                       child: Container(
//                         height: 120,
//                         decoration: BoxDecoration(
//                           color: Colors.grey[100],
//                           borderRadius:
//                           BorderRadius.circular(12),
//                         ),
//                         child: Padding(
//                           padding: EdgeInsets.all(10),
//                           child: Image.asset(selectedImage),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//
//             SizedBox(height: 20),
//
//             /// 🔹 PRODUCT NAME
//             TextField(
//               controller: name,
//               decoration: InputDecoration(
//                 labelText: "Product Name",
//                 prefixIcon: Icon(Icons.shopping_bag),
//                 filled: true,
//                 fillColor: Colors.white,
//                 border: OutlineInputBorder(
//                     borderRadius:
//                     BorderRadius.circular(12)),
//               ),
//             ),
//
//             SizedBox(height: 15),
//
//             /// 🔹 DESCRIPTION
//             TextField(
//               controller: desc,
//               maxLines: 3,
//               decoration: InputDecoration(
//                 labelText: "Description",
//                 prefixIcon: Icon(Icons.description),
//                 filled: true,
//                 fillColor: Colors.white,
//                 border: OutlineInputBorder(
//                     borderRadius:
//                     BorderRadius.circular(12)),
//               ),
//             ),
//
//             SizedBox(height: 20),
//
//             /// 🔹 DATE PICKER
//             InkWell(
//               onTap: pickDate,
//               child: Container(
//                 padding: EdgeInsets.symmetric(
//                     vertical: 15, horizontal: 12),
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius:
//                   BorderRadius.circular(12),
//                   boxShadow: [
//                     BoxShadow(
//                         color: Colors.black12,
//                         blurRadius: 5,
//                         offset: Offset(0, 3))
//                   ],
//                 ),
//                 child: Row(
//                   children: [
//                     Icon(Icons.calendar_today,
//                         color: Colors.blue),
//                     SizedBox(width: 10),
//                     Expanded(
//                       child: Text(
//                         selectedDate == null
//                             ? "Select Expiry Date"
//                             : DateFormat('dd MMM yyyy')
//                             .format(selectedDate!),
//                       ),
//                     ),
//                     Icon(Icons.arrow_forward_ios,
//                         size: 16),
//                   ],
//                 ),
//               ),
//             ),
//
//             SizedBox(height: 30),
//
//             /// 🔹 SAVE BUTTON
//             SizedBox(
//               width: double.infinity,
//               height: 50,
//               child: ElevatedButton(
//                 onPressed: saveProduct,
//                 style: ElevatedButton.styleFrom(
//                   shape: RoundedRectangleBorder(
//                       borderRadius:
//                       BorderRadius.circular(12)),
//                 ),
//                 child: Text(
//                   "Save Product",
//                   style: TextStyle(fontSize: 16),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }




//with some filed
import 'package:flutter/material.dart';
import '../db/database_helper.dart';
import 'package:intl/intl.dart';

class AddProduct extends StatefulWidget {
  final int userId;
  AddProduct({required this.userId});

  @override
  _AddProductState createState() => _AddProductState();
}

class _AddProductState extends State<AddProduct> {
  TextEditingController name = TextEditingController();
  TextEditingController desc = TextEditingController();


  TextEditingController company = TextEditingController();
  TextEditingController category = TextEditingController();
  TextEditingController price = TextEditingController();


  String selectedImage = "assets/images/cream.png";
  DateTime? selectedDate;

  List images = [
    "assets/images/cream.png",
    "assets/images/lipstick.png",
    "assets/images/a.jpg",
    "assets/images/b.jpg",
    "assets/images/c.jpg",
    "assets/images/e.jpg",
    "assets/images/f.png",
    "assets/images/g.jpg",
    "assets/images/h.jpg",
    "assets/images/i.jpg",
    "assets/images/j.jpg",
    "assets/images/k.jpg",
  ];

  /// 🔥 SAVE DATA
  void saveProduct() async {
    if (selectedDate == null ||
        price.text.isEmpty ) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Please fill all required fields")),
      );
      return;
    }

    final db = await DatabaseHelper.instance.database;

    await db.insert('products', {
      'userId': widget.userId,
      'name': name.text,
      'description': desc.text,
      'image': selectedImage,
      'companyName': company.text,
      'category': category.text,
      'price': double.parse(price.text),
    'usedPercentage': 0,
      'expiryDate': DateFormat('yyyy-MM-dd').format(selectedDate!)
    });

    Navigator.pop(context);
  }

  /// 🔥 DATE PICKER
  pickDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
    );

    if (picked != null) {
      setState(() => selectedDate = picked);
    }
  }

  /// 🔥 IMAGE PICKER
  void openImagePicker() {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius:
        BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.all(12),
          child: GridView.builder(
            itemCount: images.length,
            gridDelegate:
            SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
            ),
            itemBuilder: (context, index) {
              String img = images[index];
              bool isSelected = selectedImage == img;

              return GestureDetector(
                onTap: () {
                  setState(() => selectedImage = img);
                  Navigator.pop(context);
                },
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isSelected
                          ? Colors.blue
                          : Colors.grey.shade300,
                      width: isSelected ? 2 : 1,
                    ),
                    color: Colors.grey[100],
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(8),
                    child: Image.asset(img),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffF5F6FA),
      appBar: AppBar(
        title: Text("Add Product"),
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [

            /// IMAGE SELECTOR
            InkWell(
              onTap: openImagePicker,
              child: Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                        color: Colors.black12,
                        blurRadius: 8,
                        offset: Offset(0, 4))
                  ],
                ),
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Select Product",
                      style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 10),
                    Center(
                      child: Container(
                        height: 120,
                        decoration: BoxDecoration(
                          color: Colors.grey[100],
                          borderRadius:
                          BorderRadius.circular(12),
                        ),
                        child: Padding(
                          padding: EdgeInsets.all(10),
                          child: Image.asset(selectedImage),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 20),

            /// PRODUCT NAME
            TextField(
              controller: name,
              decoration: InputDecoration(
                labelText: "Product Name",
                prefixIcon: Icon(Icons.shopping_bag),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                    borderRadius:
                    BorderRadius.circular(12)),
              ),
            ),

            SizedBox(height: 15),

            /// DESCRIPTION
            TextField(
              controller: desc,
              maxLines: 3,
              decoration: InputDecoration(
                labelText: "Description",
                prefixIcon: Icon(Icons.description),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                    borderRadius:
                    BorderRadius.circular(12)),
              ),
            ),

            SizedBox(height: 15),

            /// ✅ COMPANY
            TextField(
              controller: company,
              decoration: InputDecoration(
                labelText: "Company Name",
                prefixIcon: Icon(Icons.business),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
            ),

            SizedBox(height: 15),

            /// ✅ CATEGORY
            TextField(
              controller: category,
              decoration: InputDecoration(
                labelText: "Category",
                prefixIcon: Icon(Icons.category),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
            ),

            SizedBox(height: 15),

            /// ✅ PRICE
            TextField(
              controller: price,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Price (₹)",
                prefixIcon: Icon(Icons.currency_rupee),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
            ),

            SizedBox(height: 15),


            SizedBox(height: 20),

            /// DATE PICKER
            InkWell(
              onTap: pickDate,
              child: Container(
                padding: EdgeInsets.symmetric(
                    vertical: 15, horizontal: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                  BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                        color: Colors.black12,
                        blurRadius: 5,
                        offset: Offset(0, 3))
                  ],
                ),
                child: Row(
                  children: [
                    Icon(Icons.calendar_today,
                        color: Colors.blue),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        selectedDate == null
                            ? "Select Expiry Date"
                            : DateFormat('dd MMM yyyy')
                            .format(selectedDate!),
                      ),
                    ),
                    Icon(Icons.arrow_forward_ios,
                        size: 16),
                  ],
                ),
              ),
            ),

            SizedBox(height: 30),

            /// SAVE BUTTON
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: saveProduct,
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                      borderRadius:
                      BorderRadius.circular(12)),
                ),
                child: Text(
                  "Save Product",
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}