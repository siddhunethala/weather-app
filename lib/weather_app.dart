import 'dart:convert';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:weather_app/additional_info_item.dart';
import 'package:weather_app/hourly_forecast_item.dart';
import 'package:http/http.dart' as http;
import 'package:weather_app/secrets.dart';


class WeatherApp extends StatefulWidget{
   const WeatherApp({super.key});

  @override
  State<WeatherApp> createState() => _WeatherAppState();
}

class _WeatherAppState extends State<WeatherApp> {
  late Future<Map<String, dynamic>> weatherFuture=getCurrentWeather();
  double temp=0;
  @override
  void initState(){
    super.initState();
    weatherFuture = getCurrentWeather();
  }
   Future<Map<String,dynamic>> getCurrentWeather() async{
    try{
      final res = await http.get(
        Uri.parse(
            "http://api.openweathermap.org/data/2.5/forecast?q=London,uk&APPID=$openWeatherAPIKey"
        ),
      );
      final data=jsonDecode(res.body);
      if(data['cod']!='200'){
        throw 'An unexpected error occurred';
      }

      return data;
    }
    catch (e){
      throw e.toString();
    }
   }

   @override
  Widget build(BuildContext context){
     return Scaffold(
       backgroundColor: Colors.grey,
       appBar: AppBar(
         centerTitle: true,
         backgroundColor: Colors.black12,
         title: Text('Weather Monitor',
           style: TextStyle(
             fontWeight: FontWeight.bold,
             fontSize: 20,
           ),),
         actions: [
           IconButton(
               onPressed: (){
                 setState(() {
                   weatherFuture = getCurrentWeather();
                 });
               },
               icon: const Icon(Icons.refresh)
           ),
         ],
       ),
       body: FutureBuilder(
         future: weatherFuture,

         builder:(context,snapshot) {
           if(snapshot.connectionState == ConnectionState.waiting){
             return Center(child: CircularProgressIndicator.adaptive());
           }
           if(snapshot.hasError){
             return Center(child: Text(snapshot.error.toString()));
           }
           final data=snapshot.data!;
           final currentTemp=data['list'][0]['main']['temp'];
           final currentSky=data['list'][0]['weather'][0]['main'];
           final currentPressure=data['list'][0]['main']['pressure'];
           final currentHumidity=data['list'][0]['main']['humidity'];
           final currentSpeed=data['list'][0]['wind']['speed'];

           return Padding(
             padding: const EdgeInsets.all(10.0),
           child: Column(
             crossAxisAlignment: CrossAxisAlignment.start,
             children: [
               SizedBox(
                 width: double.infinity,
                 child: Card(
                   elevation: 20,
                   child: ClipRRect(
                     borderRadius: BorderRadius.circular(10),
                     child: BackdropFilter(
                       filter: ImageFilter.blur(sigmaX: 10,sigmaY: 10),
                       child: Padding(
                         padding: const EdgeInsets.all(8.0),
                         child: Column(
                           children: [
                             Text('$currentTemp K',style: TextStyle(
                               fontWeight: FontWeight.bold,
                               fontSize: 25,
                             ),),
                             const SizedBox(height: 9),
                             Icon(
                               currentSky=='Clouds' || currentSky=='Rain' ?
                               Icons.cloud:Icons.sunny,
                               size: 70,
                               color: Colors.black12,
                             ),
                             const SizedBox(height: 9),
                             Text(currentSky,style: TextStyle(
                               fontSize: 25,
                               fontWeight: FontWeight.bold,
                             ),),
                           ],
                         ),
                       ),
                     ),
                   ),
                 ),
               ),
               const SizedBox(height: 20),
                Text('weather forecast',style: TextStyle(
                   fontWeight: FontWeight.bold,
                   fontSize: 25,
                ),),
               SizedBox(height: 20),
               SingleChildScrollView(
                 scrollDirection: Axis.horizontal,
                 child: Row(
                   children: [
                     for(int i=0;i<10;i++)
                       Padding(
                         padding: const EdgeInsets.all(8.0),
                         child:HourlyForecastItem(
                           icon:data['list'][i+1]['weather'][0]['main']=='Clouds' || data['list'][i+1]['weather'][0]['main']=='Rain' ?
                           Icons.cloud:Icons.sunny,
                           label: data['list'][i+1]['dt_txt'].split(" ")[1].substring(0, 5),
                           value: data['list'][i+1]['main']['temp'].toString(),
                         ),
                       ),
                   ],
                 ),
               ),
               const SizedBox(height: 20),
               Text('Additional Information',style: TextStyle(
                 fontSize: 25,
                 fontWeight: FontWeight.bold,
               ),),
               SingleChildScrollView(
                 scrollDirection: Axis.horizontal,
                 child: Row(
                   children: [
                     AdditionalInfoItem(
                       icon: Icons.water_drop,
                       label: 'Humidity',
                       value: currentHumidity.toString(),
                     ),
                     AdditionalInfoItem(
                       icon: Icons.air,
                       label: 'wind speed',
                       value: currentSpeed.toString(),
                     ),
                     AdditionalInfoItem(
                       icon: Icons.speed,
                       label: 'pressure',
                       value: currentPressure.toString(),
                     ),
                     AdditionalInfoItem(
                       icon: Icons.thermostat,
                       label: 'Temperature',
                       value: '34°',
                     ),
                   ],
                 ),
               )
             ],
           ),
         );
         },
       ),

     );
   }
}


