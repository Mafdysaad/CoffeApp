import 'package:coffee_app/core/utils/drink_model.dart';
import 'package:coffee_app/widget/multiseclection.dart';
import 'package:coffee_app/widget/quntityselector.dart';
import 'package:coffee_app/widget/toggebuttom.dart';
import 'package:flutter/material.dart';

class Detailes extends StatefulWidget {
  const Detailes({super.key});

  @override
  State<Detailes> createState() => _DetailesState();
}

class _DetailesState extends State<Detailes> {
  final PageController _controller = PageController(viewportFraction: 0.5);
  double currentpage = 0;
  @override
  void initState() {
    _controller.addListener(() {
      setState(() {
        currentpage = _controller.page ?? 1;
      });
    });
    super.initState();
  }

  final data = DrinkModel.data;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            top: 50,
            left: 20,
            right: 20,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      data[currentpage.round()].name,
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      data[currentpage.round()].paragraph,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                Text(
                  '\$' + '${data[currentpage.round()].price}',
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          PageView.builder(
            controller: _controller,
            itemCount: data.length,
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              final scal = 1 - (currentpage - index).abs() * 1;
              final scaly = (currentpage - index).abs() * 350;
              return Transform.translate(
                offset: Offset(scaly, 0),
                child: Transform.scale(
                  scale: scal.clamp(.5, 1),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Stack(
                        children: [
                          Image.asset(
                            data[index].image,
                            fit: BoxFit.contain,
                            height: 500,
                          ),
                          Positioned(
                            bottom: 10,
                            left: 0,
                            right: 0,
                            child: Container(
                              width: 70,
                              height: 20,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(100),
                                boxShadow: [
                                  BoxShadow(
                                    blurRadius: 50,
                                    spreadRadius: 4,
                                    color: Colors.black54,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
          Positioned(
            bottom: 100,
            left: 20,
            right: 20,
            child: Column(
              children: [
                Multiseclection(),
                SizedBox(height: 40),
                Row(
                  children: [
                    Expanded(child: Toggebuttom()),
                    SizedBox(width: 40),
                    Expanded(child: Quntityselector()),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
