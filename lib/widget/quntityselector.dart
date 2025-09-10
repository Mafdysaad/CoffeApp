import 'package:flutter/material.dart';

class Quntityselector extends StatefulWidget {
  const Quntityselector({super.key});

  @override
  State<Quntityselector> createState() => _QuntityselectorState();
}

class _QuntityselectorState extends State<Quntityselector> {
  int quntity = 1;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(40),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 4)),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildquntity('+', () {
            setState(() {
              quntity++;
            });
          }),
          Text('$quntity', style: TextStyle(fontSize: 22)),
          _buildquntity("-", () {
            if (quntity > 1) {
              setState(() {
                quntity--;
              });
            } else {
              return;
            }
          }),
        ],
      ),
    );
  }

  Widget _buildquntity(String lable, Function()? onpress) {
    return GestureDetector(
      onTap: onpress,
      child: Text(
        lable,
        style: TextStyle(fontSize: 30, fontWeight: FontWeight.w400),
      ),
    );
  }
}
