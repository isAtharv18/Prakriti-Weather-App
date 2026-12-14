import 'package:flutter/material.dart';

class NextForecast extends StatelessWidget{

  final String? firstNextDay;
  final double? firstNextDayTemp;
  final double? firstNextDayMinTemp;
  final String? secondNextDay;
  final double? secondNextDayTemp;
  final double? secondNextDayMinTemp;

  const NextForecast({super.key ,
    required this.firstNextDay , required this.firstNextDayTemp , required this.firstNextDayMinTemp ,
    required this.secondNextDay , required this.secondNextDayTemp , required this.secondNextDayMinTemp ,
  });

  @override
  Widget build(BuildContext context) {

    final double width = MediaQuery.sizeOf(context).width;
    final double height = MediaQuery.sizeOf(context).height;

    return Container(
      width: width*0.9,
      height: height*0.4,
      decoration: BoxDecoration(
        color: const Color(0xFF0C3462),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [

          SizedBox(height: height*0.02,),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text("Next Forecast",style: TextStyle(color: Colors.white , fontWeight: FontWeight.bold , fontSize: 16),),
              SizedBox(width: width*0.46,),
              Icon(Icons.calendar_today ,color: Colors.white,),
            ],
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text("$firstNextDay" , style: TextStyle(color: Colors.white),),
              SizedBox(width: width*0.16,),
              Image.asset('lib/assets/icons/sun.png' , height: height*0.06,width: width*0.06),
              SizedBox(width: width*0.16,),
              Text("$firstNextDayTemp°c" , style: TextStyle(color: Colors.white),),
              SizedBox(width: width*0.05,),
              Text("$firstNextDayMinTemp°c" , style: TextStyle(color: Colors.white60),),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text("$secondNextDay" , style: TextStyle(color: Colors.white),),
              SizedBox(width: width*0.16,),
              Image.asset('lib/assets/icons/wind.png' , height: height*0.06,width: width*0.06),
              SizedBox(width: width*0.16,),
              Text("$secondNextDayTemp°c" , style: TextStyle(color: Colors.white),),
              SizedBox(width: width*0.05,),
              Text("$secondNextDayMinTemp°c" , style: TextStyle(color: Colors.white60),),
            ],
          ),
        ],
    ),
    );
  }
}