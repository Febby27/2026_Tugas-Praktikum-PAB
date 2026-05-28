import 'package:flutter/material.dart';
import 'profile_page.dart';

class MoviePage extends StatelessWidget {
  const MoviePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: const Text("PRAKTIKUM PAB"),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(8),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
          mainAxisExtent: 230,
          children: [
            movieItem(
              "assets/images/insidius.jpg",
              "Insidious",
            ),
            movieItem(
              "assets/images/conjuring.jpg",
              "Conjuring",
            ),
            movieItem(
              "assets/images/Annabelle.jpg",
              "Annabelle",
            ),
            movieItem(
              "assets/images/Sekawan Limo.jpg",
              "Sekawan Limo",
            ),
            movieItem(
              "assets/images/Laronna.jpg",
              "The Curse of La Llorona",
            ),
            movieItem(
              "assets/images/agaklain2.jpg",
              "Agak Lain 2",
            ),
            movieItem(
              "assets/images/evildead.jpg",
              "Evil Dead",
            ),
            movieItem(
              "assets/images/ghost.jpg",
              "Ghost Sel",
            ),
            movieItem(
              "assets/images/tarot.jpg",
              "Tarot",
            ),
            movieItem(
              "assets/images/valak.jpg",
              "The Nun",
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
        onTap: (index) {
          if (index == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const ProfilePage(),
              ),
            );
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.movie),
            label: "Movie",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    );
  }
  Widget movieItem(
    String image,
    String title,
  ) {
    return Column(
      children: [
        Container(
          height: 150,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            image: DecorationImage(
              image: AssetImage(image),
              fit: BoxFit.contain,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}