import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

class HumidityStrip extends StatelessWidget{

  final int? rain;
  final int? humidity;
  final double? wind;

  const HumidityStrip({ super.key ,
    required this.rain ,
    required this.humidity ,
    required this.wind
  });

  @override
  Widget build(BuildContext context) {

    final double width = MediaQuery.sizeOf(context).width;
    final double height = MediaQuery.sizeOf(context).height;

    return Container(
      width: width*0.9,
      height: height*0.06,
      decoration: BoxDecoration(
        color: const Color(0xFF0C3462),
        borderRadius: BorderRadius.circular(20),
      ), child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [

        Icon(CupertinoIcons.cloud_bolt_rain , color: Colors.white,),
        Text(" $rain%" , style: TextStyle(color: Colors.white),),
        SizedBox(width: width*0.15,),
        Icon(CupertinoIcons.drop , color: Colors.white,),
        Text(" $humidity%",style: TextStyle(color: Colors.white),),
        SizedBox(width: width*0.15,),
        Icon(CupertinoIcons.wind_snow , color: Colors.white,),
        Text(" $wind km/h",style: TextStyle(color: Colors.white),),

      ],
    ),
    );
  }
}