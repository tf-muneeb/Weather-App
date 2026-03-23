import 'dart:convert';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:weather_app/secrets.dart';
import 'additional_info_item.dart';
import 'hourly_forecast_item.dart';
import 'package:intl/intl.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  Future<Map<String,dynamic>> getCurrentWeather() async{
    try{
      String cityName = 'Karachi,pakistan';
      final result =  await http.get(
        Uri.parse(
            'https://api.openweathermap.org/data/2.5/forecast?q=$cityName&units=metric&APPID=$openWeatherAPIKey'
        ),
      );
      final data = jsonDecode(result.body);
      if (result.statusCode != 200) {
        throw 'HTTP Error: ${result.statusCode}';
      }
      return data;
    } catch(e){
      throw e.toString();
    }

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Weather App",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            Text(
              "by Muneeb",
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
        centerTitle: true,
        titleTextStyle: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
            color: Colors.white
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.refresh),
            onPressed: () {
              setState(() {});
            },
          ),
        ],
      ),
      body: //temp == 0 ? const CircularProgressIndicator():
      FutureBuilder(
        future: getCurrentWeather(),
        builder: (context,snapshot) {
          if(snapshot.connectionState == ConnectionState.waiting){
            return Center(child: (const CircularProgressIndicator.adaptive()));
          }
          if(snapshot.hasError){
            return Center(child: Text(snapshot.error.toString()));
          }
          final data = snapshot.data!;
          final currentTemp = data['list'][0]['main']['temp'];
          final currentSky = data['list'][0]['weather'][0]['main'];
          final currentPressure = data['list'][0]['main']['pressure'];
          final currentHumidity = data['list'][0]['main']['humidity'];
          final currentWindSpeed = data['list'][0]['wind']['speed'];
          final now = DateTime.now();
          int startIndex = 0;
          for (int i = 0; i < data['list'].length; i++) {
            final forecastTime = DateTime.parse(data['list'][i]['dt_txt']);
            if (forecastTime.isAfter(now)) {
              startIndex = i;
              break;
            }
          }
          return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: double.infinity,
                child: Card(
                    elevation: 10,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX:10, sigmaY: 10),
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            children: [
                              Text('$currentTemp °C',style: TextStyle(
                                fontSize:32,
                                fontWeight: FontWeight.bold,
                              )),
                              const SizedBox(height:16),
                              currentSky == 'Clouds' || currentSky == 'Rain' ?
                              Icon(Icons.cloud, size: 64): Icon(Icons.sunny, size: 64),
                              const SizedBox(height:16),
                              Text('$currentSky', style: TextStyle(fontSize: 20),),
                            ],
                          ),
                        ),
                      ),
                    )
                ),
              ),
              const SizedBox(height: 20,),
              //Align(
              //alignment: Alignment.centerLeft,
              //child: const
              const Text(
                  'Hourly Forecast' ,
                  style: TextStyle(
                      fontSize:24,
                      fontWeight: FontWeight.bold
                  )
              ),
              //),
              const SizedBox(height:8,),
              // SingleChildScrollView(
              //   scrollDirection: Axis.horizontal,
              //   child: Row(
              //     children: [
              //       for(int i=0;i<5;i++)
              //         HourlyForecastItem(
              //           t: data['list'][i+1]['dt'].toString(),
              //           icon: data['list'][i+1]['weather'][0]['main'] == 'Clouds' || data['list'][i+1]['weather'][0]['main'] == 'Rain' ? Icons.cloud: Icons.sunny,
              //           value: data['list'][i+1]['main']['temp'].toString(),
              //         ),
              //     ],
              //   ),
              // ),


          SizedBox(
            height: 130,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: 5,
              itemBuilder: (context, index) {
                final itemIndex = startIndex + index;

                if (itemIndex >= data['list'].length) {
                  return const SizedBox();
                }

                final time =
                DateTime.parse(data['list'][itemIndex]['dt_txt']);

                return HourlyForecastItem(
                  t: DateFormat.j().format(time),
                  icon: data['list'][itemIndex]['weather'][0]['main'] ==
                      'Clouds' ||
                      data['list'][itemIndex]['weather'][0]['main'] ==
                          'Rain'
                      ? Icons.cloud
                      : Icons.sunny,
                  value:
                  data['list'][itemIndex]['main']['temp'].toString(),
                );
              },
            ),
          ),

          const SizedBox(height:20,),
              const Text(
                  'Additional Information',
                  style: TextStyle(
                      fontSize:24,
                      fontWeight: FontWeight.bold
                  )
              ),
              const SizedBox(height:8,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  AdditionalInfoItem(
                    icon: Icons.water_drop,
                    label: 'Humidity',
                    x: '$currentHumidity',
                  ),
                  AdditionalInfoItem(
                    icon: Icons.air,
                    label: 'Wind speed',
                    x: '$currentWindSpeed',
                  ),
                  AdditionalInfoItem(
                    icon: Icons.beach_access,
                    label: 'Pressure',
                    x: '$currentPressure',
                  ),
                ],
              ),
            ],
          ),
        );
        },
      ),
    );
  }
}
