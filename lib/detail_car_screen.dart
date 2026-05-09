import 'package:flutter/material.dart';
import 'car_item.dart';
import 'home_screen.dart';

class DetailedCarScreen extends StatelessWidget {
  final CarModel model;
  const DetailedCarScreen({
    super.key,
    required this.model,
  });
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.network(
                model.image,
                height: 250,
              ),
              const SizedBox(height: 20),
              Text(
                model.name,
                style: const TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                model.year,
                style: const TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}