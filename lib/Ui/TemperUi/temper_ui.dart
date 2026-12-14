import 'package:flutter/material.dart';

class TemperUi extends StatelessWidget{
  final double? temperature;
  final double? max;
  final double? min;
  const TemperUi({super.key , required this.temperature , required this.min , required this.max});

  @override
  Widget build(BuildContext context) {



    final double width = MediaQuery.sizeOf(context).width;
    final double height = MediaQuery.sizeOf(context).height;

    return Container(
      width: width*0.9,
      height: height*0.16,
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(20),
      ), child: Center(
        child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            decoration: BoxDecoration(
              color: Colors.transparent,
            ),
            child: Text("$temperature°",
              style: TextStyle(
                color: Colors.white,
                fontSize: 60,
              ),),
          ),
          Container(
            decoration: BoxDecoration(
              color: Colors.transparent,
            ),child: Text("Precipitations",
            style: TextStyle(
              color: Colors.white,
              fontSize: 12,
            ),),
          ),
          Container(
            decoration: BoxDecoration(
              color: Colors.transparent,
            ),child: Text("Max : $max° Min : $min°",
            style: TextStyle(
              color: Colors.white,
              fontSize: 14,
            ),
          ),
          ),
        ],
            ),
      ),
    );
  }
}