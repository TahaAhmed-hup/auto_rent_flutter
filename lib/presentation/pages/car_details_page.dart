import 'package:auto_rent/presentation/widgets/car_card.dart';
import 'package:flutter/material.dart';

import '../../data/models/car.dart';
import '../widgets/more_card.dart';
import 'map_details_page.dart';

class CarDetailsPage extends StatefulWidget {
  final Car car;

  const CarDetailsPage({super.key, required this.car});

  @override
  State<CarDetailsPage> createState() => _CarDetailsPageState();
}

class _CarDetailsPageState extends State<CarDetailsPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    );

    _animation = Tween<double>(begin: 1.0, end: 1.5).animate(_controller);

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose(); // ✅ مهم جدًا
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.info_outline),
            SizedBox(width: 6),
            Text('Information'),
          ],
        ),
      ),
      body: Column(
        children: [
          CarCard(
            car: widget.car,
          ),
          const SizedBox(height: 20),

          /// Driver + Map
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                /// Driver Card
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: const Color(0xffF3F3F3),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 10,
                          spreadRadius: 5,
                        )
                      ],
                    ),
                    child: Column(
                      children: const [
                        CircleAvatar(
                          radius: 50,
                          backgroundImage: AssetImage('assets/driver.png'),
                        ),
                        SizedBox(height: 10),
                        Text(
                          'Taha Ahmed',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(
                          '\$4,253',
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 20),

                /// Map Card
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              MapDetailsPage(car: widget.car),
                        ),
                      );
                    },
                    child: Container(
                      height: 170,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 10,
                            spreadRadius: 5,
                          )
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: AnimatedBuilder(
                          animation: _animation,
                          builder: (context, child) {
                            return Transform.scale(
                              scale: _animation.value,
                              alignment: Alignment.center,
                              child: child,
                            );
                          },
                          child: Image.asset(
                            'assets/map.png',
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          /// More Cars
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                MoreCard(
                  car: Car(
                    model: "${widget.car.model}-1",
                    distance: widget.car.distance + 100,
                    fueCapacity: widget.car.fueCapacity + 100,
                    pricePerHour: widget.car.pricePerHour + 10,
                    imagePath: widget.car.imagePath,
                  ),
                ),
                const SizedBox(height: 5),
                MoreCard(
                  car: Car(
                    model: "${widget.car.model}-2",
                    distance: widget.car.distance + 200,
                    fueCapacity: widget.car.fueCapacity + 200,
                    pricePerHour: widget.car.pricePerHour + 20,
                    imagePath: widget.car.imagePath,
                  ),
                ),
                const SizedBox(height: 5),
                MoreCard(
                  car: Car(
                    model: "${widget.car.model}-3",
                    distance: widget.car.distance + 300,
                    fueCapacity: widget.car.fueCapacity + 300,
                    pricePerHour: widget.car.pricePerHour + 30,
                    imagePath: widget.car.imagePath,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
