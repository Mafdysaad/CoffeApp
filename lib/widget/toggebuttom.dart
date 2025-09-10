import 'package:flutter/material.dart';

class Toggebuttom extends StatefulWidget {
  const Toggebuttom({super.key});

  @override
  State<Toggebuttom> createState() => _ToggebuttomState();
}

class _ToggebuttomState extends State<Toggebuttom> {
  bool isselect = true;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(40),
        color: Colors.grey[200],
      ),
      child: Row(
        children: [
          _buildtoggleoption('Hot', !isselect),
          _buildtoggleoption('Iced', isselect),
        ],
      ),
    );
  }

  Widget _buildtoggleoption(String lable, bool selected) {
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() {
          isselect = lable == 'Iced';
        }),
        child: AnimatedContainer(
          duration: Duration(milliseconds: 700),
          curve: Curves.easeIn,
          padding: EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: selected ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(40),
          ),
          child: Align(
            alignment: Alignment.center,
            child: Text(
              lable,
              style: TextStyle(color: Colors.black, fontSize: 16),
            ),
          ),
        ),
      ),
    );
  }
}
