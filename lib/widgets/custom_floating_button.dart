import 'package:flutter/material.dart';


class CustomFloatingButton extends StatefulWidget {
  const CustomFloatingButton({super.key});

  @override
  State<CustomFloatingButton> createState() => _CustomFloatingButtonState();
}

class _CustomFloatingButtonState extends State<CustomFloatingButton> {

  void _navigateToAddTransaction() {
    Navigator.pushNamed(context, '/transaction');
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 70,
      height: 70,
      child: FloatingActionButton(
        onPressed: _navigateToAddTransaction,
        backgroundColor: const Color(0xFF65C1F7),
        elevation: 0,
        shape: CircleBorder(side: BorderSide(color: Colors.black, width: 1)),
        child: Icon(Icons.add, color: Colors.white, size: 35),
      ),
    );
  }
}
