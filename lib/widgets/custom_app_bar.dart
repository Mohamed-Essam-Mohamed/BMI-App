import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Color(0xff24263B),
      centerTitle: true,
      shadowColor: Color(0xff000000),
      elevation: 10,
      title: _textAppBar("BMI Calculator"),
      iconTheme: IconThemeData(color: Color(0xffFFFFFF)),
    );
  }

  Widget _textAppBar(String data) {
    return Text(
      data,
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: Color(0xffFFFFFF),
      ),
    );
  }

  @override
  Size get preferredSize => Size(double.infinity, 50);
}
