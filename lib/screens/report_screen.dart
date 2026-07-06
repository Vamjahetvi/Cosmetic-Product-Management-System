import 'package:flutter/material.dart';

class ReportScreen extends StatelessWidget {
  final double totalLoss;

  ReportScreen({required this.totalLoss});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Report")),
      body: Center(
        child: Text(
          "Total Loss: ₹${totalLoss.toStringAsFixed(2)}",
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}