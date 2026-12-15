import 'dart:convert';

import 'package:forecast/common/header.dart';
import 'package:material_ui/material_ui.dart';
import 'package:http/http.dart' as http;

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<StatefulWidget> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  Future _getData(String latitude, String longitude) async {
    debugPrint('Vajutati nuppu');
    final response = await http.get(
      Uri.https('api.met.no', 'weatherapi/locationforecast/2.0/compact', {
        'lat': latitude,
        'lon': longitude,
      }),
      headers: {'User-Agent': 'Forecast/1.0 (ylari.ainjarv@gmail.com)'},
    );
    final data = jsonDecode(response.body);
    debugPrint(data.toString());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Header(),
      body: Center(
        child: IconButton(
          onPressed: () async {
            _getData('59.35074118326027', '24.6213854392693');
          },
          icon: Icon(Icons.thermostat),
        ),
      ),
    );
  }
}
