import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(home: Scaffold(body: SeasonCard())));
}

class SeasonCard extends StatefulWidget {
  const SeasonCard({super.key});

  @override
  State<SeasonCard> createState() => _SeasonCardState();
}

class _SeasonCardState extends State<SeasonCard> {
  int seasonIndex = 0;

  final List<String> cambodiaSeasons = [
    "assets/Weather/summer.png",
    "assets/Weather/autum.png",
    "assets/Weather/winter.png",
    "assets/Weather/spring.png",
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          "SEASONS",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            // France card (does not change)
            Column(
              children: [
                Image.asset("assets/Weather/autum.png", height: 150),
                Text("FRANCE"),
              ],
            ),
            GestureDetector(
              onTap: () {
                setState(() {
                  seasonIndex = (seasonIndex + 1) % cambodiaSeasons.length;
                });
              },
              child: Column(
                children: [
                  Image.asset(cambodiaSeasons[seasonIndex], height: 150),
                  Text("CAMBODIA"),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
