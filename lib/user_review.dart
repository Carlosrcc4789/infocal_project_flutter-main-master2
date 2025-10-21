import 'package:flutter/material.dart';

class UserReview extends StatelessWidget {
  final String nombre;
  final String comentario;
  final int estrellas;
  final String imagen;

  UserReview({
    required this.nombre,
    required this.comentario,
    required this.estrellas,
    required this.imagen,
  });

  @override
  Widget build(BuildContext context) {
    List<Widget> estrellasWidget = [];
    for (int i = 0; i < 5; i++) {
      estrellasWidget.add(Icon(
        Icons.star,
        color: i < estrellas ? Colors.amber : Colors.black26,
        size: 16,
      ));
    }

    return Container(
      margin: EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: <Widget>[
          CircleAvatar(
            backgroundImage: AssetImage(imagen),
            radius: 25,
          ),
          SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  nombre,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Row(children: estrellasWidget),
                SizedBox(height: 5),
                Text(
                  comentario,
                  style: TextStyle(color: Colors.black87),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
