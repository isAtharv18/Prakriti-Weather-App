import 'package:flutter/material.dart';

class TodayUi extends StatelessWidget{
  final double? nineTempWithTime;
  final String? nineTimes;
  final double? twelTempWithTime;
  final String? twelTimes;
  final double? adichTempWithTime;
  final String? adichTimes;
  final double? fiveTempWithTime;
  final String? fiveTimes;
  final String? month;
  final String? day;
  const TodayUi({super.key ,
    required this.month , required this.day ,
    required this.nineTimes , required this.nineTempWithTime ,
    required this.twelTimes , required this.twelTempWithTime ,
    required this.adichTimes , required this.adichTempWithTime ,
    required this.fiveTimes , required this.fiveTempWithTime ,
  });


  String getMonthText(String monthParameter){

    if(01 == monthParameter) {
      return "Jan";
    }
    if(monthParameter == 02) {
      return "Feb";
    }
    if(monthParameter == 03) {
      return "Mar";
    }
    if(monthParameter == 04) {
      return "Apr";
    }
    if(monthParameter == 05) {
      return "May";
    }
    if(monthParameter == 06) {
      return "Jun";
    }
    if(monthParameter == 07) {
      return "Jul";
    }
    if(monthParameter == 08) {
      return "Aug";
    }
    if(monthParameter == 09) {
      return "Sep";
    }
    if(monthParameter == 10) {
      return "Oct";
    }
    if(monthParameter == 11) {
      return "Nov";
    }
    else {
      return "Dec";
    }
  }

  @override
  Widget build(BuildContext context) {

    final double width = MediaQuery.sizeOf(context).width;
    final double height = MediaQuery.sizeOf(context).height;

    return Container(
      width: width*0.9,
      height: height*0.25,
      decoration: BoxDecoration(
        color: const Color(0xFF0C3462),
        borderRadius: BorderRadius.circular(20),
      ), child: Column(
      children: [
//Today
        SizedBox( height: height*0.02,),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [

            Text("Today" , style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold , fontSize: 16),),
            SizedBox(width: width*0.55,),
            Text("$day , ${getMonthText("$month")} " , style: TextStyle(color: Colors.white),),
          ],
        ),
//Temperature
      SizedBox(height: height*0.015,),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text("$nineTempWithTime°C" , style: TextStyle(color: Colors.white),),
            SizedBox(width: width*0.10,),
            Text("$twelTempWithTime°C", style: TextStyle(color: Colors.white),),
            SizedBox(width: width*0.10,),
            Text("$adichTempWithTime°C", style: TextStyle(color: Colors.white),),
            SizedBox(width: width*0.10,),
            Text("$adichTempWithTime°C", style: TextStyle(color: Colors.white),),
          ],
        ),
//Cloud Icon pNgs
        SizedBox(height: height*0.01,),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            //Image.asset(''),
            Image.asset('lib/assets/icons/cloudy.png',height: height*0.08,width: width*0.08,),
            SizedBox(width: width*0.146,),
            Image.asset('lib/assets/icons/weather (1).png',height: height*0.08,width: width*0.08,),
            SizedBox(width: width*0.146,),
            Image.asset('lib/assets/icons/cloudy-night.png',height: height*0.08,width: width*0.08,),
            SizedBox(width: width*0.146,),
            Image.asset('lib/assets/icons/snow.png',height: height*0.08,width: width*0.08,),
          ],
        ),
//Points ValUs
        SizedBox(height: height*0.02,),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text("$nineTimes" , style: TextStyle(color: Colors.white),),
            SizedBox(width: width*0.12,),
            Text("$twelTimes", style: TextStyle(color: Colors.white),),
            SizedBox(width: width*0.12,),
            Text("$adichTimes", style: TextStyle(color: Colors.white),),
            SizedBox(width: width*0.12,),
            Text("$fiveTimes", style: TextStyle(color: Colors.white),),
          ],
        ),

      ],
    ),
    );
  }
}
