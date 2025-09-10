import 'package:coffee_app/core/utils/drink_model.dart';
import 'package:coffee_app/detailes.dart';
import 'package:coffee_app/widget/drink.dart';
import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  ScrollController controller = ScrollController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          children: [
            SizedBox(height: 60),

            // Padding(
            //   padding: const EdgeInsets.symmetric(horizontal: 30.0),
            //   child: Row(
            //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //     children: [
            //       Text(
            //         "Menu",
            //         style: TextStyle(fontSize: 25, fontWeight: FontWeight.w500),
            //       ),
            //       Image.asset("assets/cart.png", width: 25),
            //     ],
            //   ),
            // ),
            SizedBox(height: 30),

            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.zero,
                controller: controller,
                itemCount: DrinkModel.data.length,
                itemBuilder: (context, index) {
                  final drink = DrinkModel.data[index];
                  return AnimatedBuilder(
                    animation: controller,
                    builder: (context, child) {
                      double offset = 0;
                      if (controller.hasClients) {
                        offset = controller.offset / 100 - index;
                      }
                      offset = offset.clamp(0, .5);

                      return Transform.scale(
                        scale: 1 - (offset * 0.2),
                        child: GestureDetector(
                          onTap: () => Navigator.of(context).push(
                            MaterialPageRoute(builder: (context) => Detailes()),
                          ),
                          child: Drink(
                            name: drink.name,
                            image: drink.image,
                            price: drink.price,
                            paragraph: drink.paragraph,
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
