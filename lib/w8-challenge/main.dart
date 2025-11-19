import 'package:flutter/material.dart';

enum SeasonImage {
  summer("assets/Images/summer-season.jpeg"),
  spring("assets/Images/spring-season.jpeg"),
  fall("assets/Images/fall-season.jpeg"),
  winter("assets/Images/winter-season.jpeg");

  final String path;
  const SeasonImage(this.path);
}

void main() {
  runApp(MaterialApp(
    home: Scaffold(
      body: Row(
        children: [
          SeasonCard(
          countryName: "Cambodia", 
          seasons: ["spring", "summer"],
          ),
          SeasonCard(countryName: "France",
          seasons: ["spring", "summer", "winter", "fall"],)      
        ],
      ),
    ),
  ));
}
class SeasonCard extends StatefulWidget {
  final String countryName;
  final List<String> seasons;
  const SeasonCard({super.key, required this.countryName, required this.seasons});

  @override
  State<SeasonCard> createState() => _SeasonCardState();
}

class _SeasonCardState extends State<SeasonCard> {
  int currentSeasonIndex = 0;



  void nextSeason() {
    setState(() {
      currentSeasonIndex = (currentSeasonIndex + 1) % widget.seasons.length;
    });
  }

  

   int getSeasonIndex(String season) {
    switch (season.toLowerCase()) {
      case 'summer':
        return 0;
      case 'spring':
        return 1;
      case 'fall':
        return 2;
      case 'winter':
        return 3;
      default:
        return 0; // fallback to summer if invalid
    }
  }

  @override
  Widget build(BuildContext context) {
    int seasonEnumIdex = getSeasonIndex(widget.seasons[currentSeasonIndex]);
    return 
    Container(
      height: 400,
      margin: EdgeInsets.all(10),
      padding: EdgeInsets.all(10),
      color: Colors.white,
      child: GestureDetector(
      onTap: nextSeason,
      child: Column(
        children: [
          Image.asset(
            SeasonImage.values[seasonEnumIdex].path,
            width: 200,
            height: 300,
            fit: BoxFit.cover
          ),
          const SizedBox(height: 10,),
          Text(widget.countryName, style: TextStyle(fontSize: 20),),
        ],),
    )
    );
  }
}

