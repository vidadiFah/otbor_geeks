import 'package:flutter/material.dart';
import 'package:otbor_geeks/detail_car_screen.dart';
import 'car_item.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final url1 =
      'https://w7.pngwing.com/pngs/201/492/png-transparent-mercedes-benz-a-class-car-mercedes-benz-c-class-mercedes-benz-e-class-mercedes-a180-compact-car-sedan-car.png';
  final url2 =
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQyGwVqD-xx-qhhD2PoHuWFtzjHryK-1JdyHw&s';

  List<CarModel> list = [];

  void initState() {
    super.initState();
    list = [
      CarModel(name: 'Mercedes', image: url1, year: '2020'),
      CarModel(name: 'Bmw', image: url2, year: '2019'),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: const Text('textRecycle'),
          centerTitle: false,
          backgroundColor: Colors.purple,
        ),
        body: ListView.builder(
          physics: const BouncingScrollPhysics(),
          itemCount: list.length,
          itemBuilder: (context, index) {
            final item = list[index];
            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DetailedCarScreen(model: item),
                  ),
                );
              },
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: CarItem(car: item),
              ),
            );
          },
        ),
      ),
    );
  }
}


class CarModel {
  final String name;
  final String image;
  final String year;

  CarModel({required this.name, required this.image, required this.year});
}