import 'dart:convert';

import 'package:covid_tracker/Model/world_states_model.dart';
import 'package:covid_tracker/Utilities/app_url.dart';
import 'package:http/http.dart'as http;

class StatesServices {

  Future<WorldStatesModel> fetchWorldStateRecords() async{
   http.Response response = await http.get(Uri.parse("http://disease.sh/v3/covid-19/all"));

    if(response.statusCode == 200){
      var data = jsonDecode(response.body);
      return WorldStatesModel.fromJson(data);
    } else {
      throw Exception('Error');
    }

  }

  Future<List<dynamic>> countriesListApi() async{
    var data;
   http.Response response = await http.get(Uri.parse(ApiUrl.countriesLists));

    if(response.statusCode == 200){
      data = jsonDecode(response.body);
      return data;
    } else {
      throw Exception('Error');
    }

  }


}