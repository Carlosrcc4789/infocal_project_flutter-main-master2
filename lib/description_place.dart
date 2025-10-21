import 'package:flutter/material.dart';
import 'description_place.dart';
import 'user_review.dart';

class MyHome extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        title: Text("My Places"),
      ),
      body: SingleChildScrollView(
        child: Container(
          margin: EdgeInsets.all(30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              DescriptionPlace(
                "Uyuni",
                5,
                "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Mauris odio lectus, lacinia vel congue eu, fringilla id sem. Mauris faucibus diam purus, eget tincidunt arcu vestibulum vitae.",
              ),
              SizedBox(height: 20),
              Text(
                "Reseñas de usuarios",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              UserReview(
                nombre: "Laura Leon",
                comentario: "Muy buen lugar para visitar.",
                estrellas: 5,
                imagen: "assets/persona1.jpg",
              ),
              UserReview(
                nombre: "Maria Eugenia",
                comentario: "Nunca visité el lugar.",
                estrellas: 2,
                imagen: "assets/persona2.webp",
              ),
              UserReview(
                nombre: "Lorena",
                comentario: "Lo recomiendo bastante.",
                estrellas: 5,
                imagen: "assets/persona3.webp",
              ),
            ],
          ),
        ),
      ),
    );
  }

  DescriptionPlace(String s, int i, String t) {}
}

