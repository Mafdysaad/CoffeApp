import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class Multiseclection extends StatefulWidget {
  const Multiseclection({super.key});

  @override
  State<Multiseclection> createState() => _MultiseclectionState();
}

class _MultiseclectionState extends State<Multiseclection> {
  int? selected = 0;
  List<Map<String, Object>> options = [
    {'path': 'assets/drinks/Vector.svg', 'size': 20.00, 'title': 'small'},
    {'path': 'assets/drinks/Vector.svg', 'size': 25.00, 'title': 'medium'},
    {'path': 'assets/drinks/Vector.svg', 'size': 30.00, 'title': 'large'},
    {'path': 'assets/drinks/arrow.svg', 'size': 30.00, 'title': 'More'},
  ];
  final currentindex = 0;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(4, (index) {
          return Column(
            children: [
              GestureDetector(
                onTap: () => setState(() {
                  selected = index;
                }),
                child: Container(
                  height: 45,
                  width: 45,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: BoxBorder.all(width: 2),
                    color: selected == index ? Colors.amber : null,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SvgPicture.asset(
                      options[index]["path"] as String,
                      height: options[index]['size'] as double,
                      width: options[index]['size'] as double,
                    ),
                  ),
                ),
              ),
              Text(options[index]['title'] as String),
            ],
          );
        }),
      ),
    );
  }
}
