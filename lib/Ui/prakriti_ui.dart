import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:prakriti/Ui/HumidityStrip/humidity_strip.dart';
//import 'package:prakriti/Ui/HumidityStrip/humidity_strip.dart';
import 'package:prakriti/Ui/Image_ui/image_ui.dart';
import 'package:prakriti/Ui/NextForecast/next_forecast.dart';
//import 'package:prakriti/Ui/NextForecast/next_forecast.dart';
import 'package:prakriti/Ui/TemperUi/temper_ui.dart';
import 'package:prakriti/Ui/TodayUi/today_ui.dart';
//import 'package:prakriti/Ui/TodayUi/today_ui.dart';
import 'package:prakriti/Ui/textField/searching_box.dart';
import 'package:prakriti/bloc/forecast_bloc.dart';
import 'package:prakriti/bloc/forecast_state.dart';
//import 'package:prakriti/data/model/ForecastModel/forecast_model.dart';
import 'package:intl/intl.dart';

TextEditingController x = TextEditingController();

class PrakritiUi extends StatelessWidget{
  const PrakritiUi({super.key});

  @override
  Widget build(BuildContext context) {

   // final double width = MediaQuery.sizeOf(context).width;
    // final double height = MediaQuery.sizeOf(context).height;

    return MaterialApp(
      debugShowCheckedModeBanner : false,
      home: Scaffold(
        extendBodyBehindAppBar: true,

        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
                colors: [
                  Color(0XFF08244F) ,
                  Color(0XFF134CB5),
                  Color(0XFF0B42AB)],
                stops: [0.0 , 0.48 , 1.0],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: SingleChildScrollView(
          child: Column(
            children: [

              SizedBox(height: 15,),
              SearchingBox(),
              //ImageUi(),
              BlocBuilder<ForecastBloc , ForecastState>(
                builder: (context , state){
                  if(state.status == WeatherStatus.loading){
                    return Column(
                      children: [
                        SizedBox(height: 30,),
                        CircularProgressIndicator(backgroundColor: Colors.white60,color: Colors.white,),
                      ],
                    );
                  }
                  if(state.status == WeatherStatus.success) {
                    return Column(
                      children: [
                        ImageUi(),
                        TemperUi(
                            temperature: state.model?.tempC ,
                            max: state.model?.days?[0].maxTempC,
                            min : state.model?.days?[0].minTempC,
                        ),
                        SizedBox(height: 8,),
                        HumidityStrip(
                            rain: state.model?.days?[0].chanceOfRain,
                            humidity: state.model?.humidity,
                            wind: state.model?.windKph,
                        ),
                        SizedBox(height: 20,),
                        TodayUi(
                          month: state.model?.localTime.toString().substring(5,7),
                          day: state.model?.localTime?.toString().substring(8,10),
                          nineTimes: state.model?.todayHours?[9].time?.substring(10),
                          nineTempWithTime: state.model?.todayHours?[9].tempC,
                          twelTimes: state.model?.todayHours?[12].time?.substring(10),
                          twelTempWithTime: state.model?.todayHours?[12].tempC,
                          adichTimes: state.model?.todayHours?[2].time?.substring(10),
                          adichTempWithTime: state.model?.todayHours?[2].tempC,
                          fiveTimes: state.model?.todayHours?[5].time?.substring(10),
                          fiveTempWithTime: state.model?.todayHours?[5].tempC,
                        ),
                        SizedBox(height: 20,),
                        NextForecast(
                          firstNextDay: DateFormat('EEEE').format(DateTime.parse('${state.model?.days?[1].date}')),
                          firstNextDayTemp : state.model?.days?[1].maxTempC,
                          secondNextDay: DateFormat('EEEE').format(DateTime.parse('${state.model?.days?[2].date}')),
                          secondNextDayTemp: state.model?.days?[2].maxTempC,
                          firstNextDayMinTemp: state.model?.days?[1].minTempC,
                          secondNextDayMinTemp: state.model?.days?[2].minTempC,
                        ),
                      ],
                    );
                  }
                  if(state.status == WeatherStatus.error){
                    return Column(
                      children: [
                        SizedBox(height: 20,),
                        Text("${state.errorMessage}",style: TextStyle(color: Colors.white , fontSize: 18),),
                      ],
                    );
                  } else {
                    return Column(
                      children: [
                        SizedBox(height: 20),
                        Text("Welcome To" , style: TextStyle(color: Colors.white , fontSize: 12),),
                        SizedBox(height: 10,),
                        Text("P R A K R I T I" ,style: TextStyle(color: Colors.white , fontSize: 18 ,fontWeight: FontWeight.bold),),
                        SizedBox(height: 100,),
                        Image.asset("lib/assets/icons/weather.png" ,height: 300, width: 300,),
                        SizedBox(height: 240,),
                        Text("Developed By" , style: TextStyle(color: Colors.white , fontSize: 12),),
                        SizedBox(height: 5,),
                        Text("A T H A R V" ,style: TextStyle(color: Colors.white , fontSize: 10 ,fontWeight: FontWeight.bold),),

                      ],
                    );
                  }
                },
              ),

          ],
        ),
        ),
        ),
      ),
    );
  }
}
