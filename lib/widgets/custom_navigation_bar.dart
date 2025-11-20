import 'package:flutter/material.dart';

class CustomNavigationBar extends StatefulWidget {
  const CustomNavigationBar({super.key});

  @override
  State<CustomNavigationBar> createState() => _CustomNavigationBarState();
}

class _CustomNavigationBarState extends State<CustomNavigationBar> {

  void _navigateToLogin() {
    Navigator.pushReplacementNamed(context, '/login');
  }

  void _navigateToHome() {
    Navigator.pushReplacementNamed(context, '/home');
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(0)),
        side: BorderSide(color: Colors.black, width: 1),
      ),
      child: BottomAppBar(
        color: Colors.transparent,
        // Material ya pinta el fondo
        notchMargin: 6,
        elevation: 0,
        shape: CircularNotchedRectangle(),
        child: SizedBox(
          height: 60,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              IconButton(icon: Icon(Icons.home), onPressed: _navigateToHome),
              SizedBox(width: 40),
              IconButton(
                icon: Icon(Icons.logout),
                onPressed: _navigateToLogin,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
