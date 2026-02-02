import 'package:flutter/material.dart';

class ToppingCard extends StatelessWidget {
  const ToppingCard({super.key, required this.imageUrl, this.onTap});
  final String imageUrl;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          height: 85,
          width: 110,
          decoration: BoxDecoration(
            color: Color(0xff3C2F2F),
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        Positioned(
          top: -50,
          left: -5,
          right: -5,
          child: SizedBox(
            height: 80,
            width: 70,
            child: Card(child: Image.asset(imageUrl, fit: BoxFit.contain)),
          ),
        ),
        Positioned(
          bottom: 5,
          left: 0,
          right: 0,
          child: Padding(
            padding: EdgeInsets.all(10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Tomato", style: TextStyle(color: Colors.white)),
                InkWell(
                  onTap: onTap,
                  child: CircleAvatar(
                    radius: 12,
                    backgroundColor: Colors.red,
                    child: Icon(Icons.add, color: Colors.white, size: 20),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
