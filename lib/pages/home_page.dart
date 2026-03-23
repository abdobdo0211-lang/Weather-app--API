import 'package:flutter/material.dart';
import 'package:withr/pages/search_page.dart';
import 'package:withr/services/weather_service.dart';

class HomePage extends StatefulWidget {
  final WeatherModel? weather;

  const HomePage({super.key, this.weather});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;

  @override
  void initState() {
    controller =
        AnimationController(vsync: this, duration: Duration(seconds: 2))
          ..repeat(reverse: true);
    super.initState();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  String getCondition() {
    if (widget.weather == null) return "default";

    String condition = widget.weather!.condition.toLowerCase();

    if (condition.contains("sun")) return "sunny";
    if (condition.contains("rain")) return "rainy";
    if (condition.contains("cloud")) return "cold";

    return "default";
  }

  List<Color> getGradient() {
    switch (getCondition()) {
      case "sunny":
        return [Colors.orange, Colors.yellow];
      case "rainy":
        return [Colors.blueGrey, Colors.blue];
      case "cold":
        return [Colors.blue, Colors.lightBlueAccent];
      default:
        return [Colors.grey, Colors.black12];
    }
  }

  String getImage() {
    switch (getCondition()) {
      case "sunny":
        return "https://cdn-icons-png.flaticon.com/512/869/869869.png";
      case "rainy":
        return "https://cdn-icons-png.flaticon.com/512/1163/1163624.png";
      case "cold":
        return "https://cdn-icons-png.flaticon.com/512/414/414825.png";
      default:
        return "https://cdn-icons-png.flaticon.com/512/1146/1146869.png";
    }
  }

  Widget buildAnimation() {
    switch (getCondition()) {
      case "sunny":
        return FadeTransition(
          opacity: controller,
          child: Icon(Icons.wb_sunny, size: 100, color: Colors.yellow),
        );

      case "rainy":
        return Icon(Icons.grain, size: 100, color: Colors.white);

      case "cold":
        return RotationTransition(
          turns: controller,
          child: Icon(Icons.air, size: 100, color: Colors.white),
        );

      default:
        return Icon(Icons.cloud, size: 100, color: Colors.white);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Weather App"),
        backgroundColor: getGradient()[0],
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (c) => SearchPage()),
              );
            },
          )
        ],
      ),

      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: getGradient(),
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: widget.weather == null
            ? Center(
                child: Text(
                  "Search for a city 🌍",
                  style: TextStyle(fontSize: 24, color: Colors.white),
                ),
              )
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    widget.weather!.cityName,
                    style: TextStyle(
                        fontSize: 34,
                        color: Colors.white,
                        fontWeight: FontWeight.bold),
                  ),

                  SizedBox(height: 10),

                  Text(
                    "${widget.weather!.temp.toInt()}°",
                    style: TextStyle(
                        fontSize: 70,
                        color: Colors.white,
                        fontWeight: FontWeight.bold),
                  ),

                  SizedBox(height: 20),

                  buildAnimation(),

                  SizedBox(height: 20),

                  Image.network(
                    getImage(),
                    height: 120,
                  ),

                  SizedBox(height: 20),

                  Text(
                    widget.weather!.condition,
                    style: TextStyle(fontSize: 25, color: Colors.white),
                  ),
                ],
              ),
      ),
    );
  }
}