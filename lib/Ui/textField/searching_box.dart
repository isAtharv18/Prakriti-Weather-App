import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:prakriti/Ui/MoveToSearch/move_to_search.dart';
import 'package:prakriti/Ui/prakriti_ui.dart';
import 'package:prakriti/bloc/forecast_bloc.dart';
import 'package:prakriti/bloc/forecast_event.dart';

class SearchingBox extends StatelessWidget{
   const SearchingBox({super.key});

   @override
  Widget build(BuildContext context) {

     final double width = MediaQuery.sizeOf(context).width;
     final double height = MediaQuery.sizeOf(context).height;

     return Container(
       width: width*0.9,
       height: height*0.08,
       decoration: BoxDecoration(
         color: Colors.transparent
       ), child: Row(
       mainAxisAlignment: MainAxisAlignment.center,
       crossAxisAlignment: CrossAxisAlignment.end,
       children: [
         Padding(
           padding: const EdgeInsets.only(bottom: 10),
           child: Text("PRAKRiTi" ,style: TextStyle(color: Colors.white , fontSize: 18 , fontWeight: FontWeight.bold),),
         ),
         SizedBox(width: width*0.55,),
         IconButton(
             onPressed: () {
               Navigator.push(
                 context, MaterialPageRoute(
                 builder: (context){
                   return MoveToSearch();
                 },
               ),
               );
             },
             icon: Icon(Icons.search_rounded , color: Colors.white,size: 30,)),
       ],
     ),
     );
    /* return Container(
       width: width*0.9,
       height: height*0.10,
       decoration: BoxDecoration(
         color: Colors.red,
       ), child: Center(
       child: Padding(
         padding: const EdgeInsets.only(top: 40,bottom: 0),
         child: TextField(
           controller: x,
           autofocus: false,
           decoration: InputDecoration(
             enabled: true,
             enabledBorder: OutlineInputBorder(
               borderSide: BorderSide(color: Colors.white60),
               borderRadius: BorderRadius.circular(40),
             ),
             /* border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(50),
                          borderSide: BorderSide(color: Colors.white),
                        ),*/
             focusedBorder: OutlineInputBorder(
               borderSide: BorderSide(color: Colors.white),
               borderRadius: BorderRadius.circular(40),
             ),

             hoverColor: Colors.white,
             //prefixIcon: Icon(Icons.search), prefixIconColor: Colors.white,
             suffixIcon: Padding(
               padding: const EdgeInsets.only(right: 5),
               child: IconButton(
                   onPressed: () {
                       context.read<ForecastBloc>().add(
                           GetWeatherDataEvent(city: x.text));
                     //x.dispose();
                   }, icon: Icon(Icons.search)),),
             suffixIconColor: Colors.white,
             hintText: "Enter City",hintStyle: TextStyle(color: Colors.white60),

             contentPadding: EdgeInsets.only(left: 20),
           ), style: TextStyle(color: Colors.white),
         ),
       ),
     ),
     ); */
  }
}