import 'package:flutter/material.dart';
import 'home_screen.dart';

class CarItem extends StatelessWidget {
  final CarModel car;

  const CarItem({super.key, required this.car});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Image.network(
              car.image,
              height: 150,
              width: 150,
            )
          ),
          Expanded(
            child: Container(
              height: 100,
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    car.name,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(car.year),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
