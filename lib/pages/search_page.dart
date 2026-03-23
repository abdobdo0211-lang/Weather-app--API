import 'package:flutter/material.dart';
import 'package:withr/pages/home_page.dart';
import 'package:withr/services/weather_service.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage>
    with SingleTickerProviderStateMixin {
  TextEditingController controllerText = TextEditingController();

  late AnimationController animationController;
  late Animation<double> fadeAnimation;

  @override
  void initState() {
    animationController =
        AnimationController(vsync: this, duration: Duration(seconds: 2));

    fadeAnimation =
        Tween<double>(begin: 0.3, end: 1).animate(animationController);

    animationController.repeat(reverse: true);

    super.initState();
  }

  @override
  void dispose() {
    animationController.dispose();
    controllerText.dispose();
    super.dispose();
  }

  void search(BuildContext context) async {
    if (controllerText.text.isEmpty) return;

    WeatherService service = WeatherService();
    var weather =
        await service.getWeather(cityName: controllerText.text.trim());

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => HomePage(weather: weather),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blue, Colors.lightBlueAccent],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              ///  Back Button
              Align(
                alignment: Alignment.topLeft,
                child: IconButton(
                  icon: Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),
              ),

              SizedBox(height: 40),

              ///  Icon Animation
              FadeTransition(
                opacity: fadeAnimation,
                child: Icon(
                  Icons.cloud,
                  size: 100,
                  color: Colors.white,
                ),
              ),

              SizedBox(height: 20),

              ///  Title
              Text(
                "Search for a City",
                style: TextStyle(
                  fontSize: 28,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 40),

              ///  Search Field
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: TextField(
                  controller: controllerText,
                  onSubmitted: (_) => search(context),
                  style: TextStyle(color: Colors.black),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    hintText: "Enter city name",
                    prefixIcon: Icon(Icons.search),
                    suffixIcon: IconButton(
                      icon: Icon(Icons.send),
                      onPressed: () => search(context),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
              ),

              SizedBox(height: 30),

              /// Button
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  padding:
                      EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                onPressed: () => search(context),
                child: Text(
                  "Search",
                  style: TextStyle(color: Colors.blue, fontSize: 18),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}