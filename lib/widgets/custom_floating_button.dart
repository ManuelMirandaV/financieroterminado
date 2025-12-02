import 'package:flutter/material.dart';

class CustomFloatingButton extends StatelessWidget {
  const CustomFloatingButton({super.key});

  void _goToAddTransaction(BuildContext context) {
    Navigator.pushNamed(context, '/transaction');
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 60,
      height: 60,
      child: FloatingActionButton(
        onPressed: () => _goToAddTransaction(context),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 8,
        backgroundColor: Colors.white,
        child: const Icon(Icons.add, color: Colors.black87, size: 32),
      ),
    );
  }
}
