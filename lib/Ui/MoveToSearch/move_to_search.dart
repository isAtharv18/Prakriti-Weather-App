import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../bloc/forecast_bloc.dart';
import '../../bloc/forecast_event.dart';

class MoveToSearch extends StatelessWidget{
  const MoveToSearch({super.key});

  @override
  Widget build(BuildContext context) {

    TextEditingController x = TextEditingController();

    final double width = MediaQuery.sizeOf(context).width;
    final double height = MediaQuery.sizeOf(context).height;

    return Scaffold(
      backgroundColor: Colors.indigo,

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [

            SizedBox(height: 20,),
            Container(
          width: width*0.9,
          height: height*0.10,
          decoration: BoxDecoration(
            color: Colors.transparent,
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
                        Navigator.pop(context);
                        //x.dispose();
                      }, icon: Icon(Icons.search)),),
                suffixIconColor: Colors.white,
                hintText: "Enter City",hintStyle: TextStyle(color: Colors.white60),

                contentPadding: EdgeInsets.only(left: 20),
              ), style: TextStyle(color: Colors.white),
            ),
          ),
        ),
        ),

            SizedBox(height: 10,),

            ElevatedButton(
              style: ElevatedButton.styleFrom( fixedSize: Size(width*0.9 , 0) , backgroundColor: Colors.white),
                onPressed: () {
                  context.read<ForecastBloc>().add(GetWeatherDataEvent(city: x.text));
                  Navigator.pop(context);
                },
                child: Text("Search" , style: TextStyle(color: Colors.black),)),

          ],
        ),
      ),
    );
  }
}