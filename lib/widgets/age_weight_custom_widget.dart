import 'package:flutter/material.dart';

class AgeWeightCustomWidget extends StatelessWidget {
  const AgeWeightCustomWidget({
    super.key,
    required this.title,
    required this.value,
    required this.hero1,
    required this.hero2,

    this.addOnPressed,
    this.removeOnPressed,
  });
  final String title;
  final int value;
  final void Function()? addOnPressed;
  final void Function()? removeOnPressed;
  final String hero1;
  final String hero2;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Color(0xff24263B),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w300,
              color: Color(0xff8B8C9E),
            ),
          ),
          SizedBox(height: 5),

          Text(
            value.toString(),
            style: TextStyle(
              fontSize: 40,
              fontWeight: FontWeight.bold,
              color: Color(0xffFFFFFF),
            ),
          ),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              FloatingActionButton(
                heroTag: hero1,
                backgroundColor: Color(0xff8B8C9E),
                elevation: 10,
                shape: CircleBorder(),
                onPressed: addOnPressed,
                child: Icon(Icons.add, color: Color(0xffFFFFFF)),
              ),

              FloatingActionButton(
                heroTag: hero2,
                backgroundColor: Color(0xff8B8C9E),
                elevation: 10,
                shape: CircleBorder(),
                onPressed: removeOnPressed,
                child: Icon(Icons.remove, color: Color(0xffFFFFFF)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
