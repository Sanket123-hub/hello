import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:get/get.dart';
import '../models/district_model.dart';
import '../models/dropdown_model.dart';
import '../models/talika_model.dart';
import '../models/village_model.dart';

class DropDownController extends GetxController {
  String? selectedStateValue;
  String? selectedDistrictValue;
  String? selectTalukaValue;
  String? selectVillageValue;

  bool isScreenLoading = false;

  List<DropDownModel> seStateList = [];
  List<DropDownModel> get getseStateList => [...seStateList];

  StateMethod({required BuildContext context}) async {
    try {
      isScreenLoading = true;
      update();

      var request = http.MultipartRequest(
        'GET',
        Uri.parse("https://schoolsoft.2-min.in/api/state_list"),
      );

      http.StreamedResponse response = await request.send();
      var finalResponse = await http.Response.fromStream(response);

      var responseData = jsonDecode(finalResponse.body);
      print(responseData);

      if (responseData["success"] == true) {
        seStateList.clear();
        var apiData = responseData['data'];
        for (var item in apiData) {
          seStateList.add(DropDownModel.fromJson(item));
        }
      } else {
        print("API Failed: ${responseData["message"]}");
      }
    } catch (e) {
      print("Error: $e");
    } finally {
      isScreenLoading = false;
      update();
    }
  }

  List<DistrictModel> seDistrictList = [];
  List<DistrictModel> get getseDistrictList => [...seDistrictList];

  districtMethod({required BuildContext context, required String stateId}) async {
    try {
      isScreenLoading = true;
      update();

      var request = http.MultipartRequest(
        'POST',
        Uri.parse("https://schoolsoft.2-min.in/api/district_list"),
      );

      request.fields.addAll({
        "name": '',
        "state_id": stateId,
      });

      http.StreamedResponse response = await request.send();
      var finalResponse = await http.Response.fromStream(response);

      var responseData = jsonDecode(finalResponse.body);
      print(responseData);

      if (responseData["success"] == true) {
        seDistrictList.clear();
        var apiData = responseData['data'];
        for (var item in apiData) {
          seDistrictList.add(DistrictModel.fromJson(item));
        }
      } else {
        print("API Failed: ${responseData["message"]}");
      }
    } catch (e) {
      print("Error: $e");
    } finally {
      isScreenLoading = false;
      update();
    }
  }

  List<TalukaModel> seTalukaList = [];
  List<TalukaModel> get getseTalukatList => [...seTalukaList];

  talukaMethod({required BuildContext context, required String districtId}) async {
    try {
      isScreenLoading = true;
      update();

      var request = http.MultipartRequest(
        'POST',
        Uri.parse("https://schoolsoft.2-min.in/api/taluka_list"),
      );

      request.fields.addAll({
        "district_id": districtId,
      });

      http.StreamedResponse response = await request.send();
      var finalResponse = await http.Response.fromStream(response);

      var responseData = jsonDecode(finalResponse.body);
      print(responseData);

      if (responseData["success"] == true) {
        seTalukaList.clear();
        var apiData = responseData['data'];
        for (var item in apiData) {
          seTalukaList.add(TalukaModel.fromJson(item));
        }
      } else {
        print("API Failed: ${responseData["message"]}");
      }
    } catch (e) {
      print("Error: $e");
    } finally {
      isScreenLoading = false;
      update();
    }
  }

  List<VillageModel> seVillageList = [];
  List<VillageModel> get getseVillageList => [...seVillageList];

  villageMethod({required BuildContext context, required String talukaId}) async {
    try {
      isScreenLoading = true;
      update();

      var request = http.MultipartRequest(
        'POST',
        Uri.parse("https://schoolsoft.2-min.in/api/village_list"),
      );

      request.fields.addAll({
        "taluka_id": talukaId,
      });

      http.StreamedResponse response = await request.send();
      var finalResponse = await http.Response.fromStream(response);

      var responseData = jsonDecode(finalResponse.body);
      print(responseData);

      if (responseData["success"] == true) {
        seVillageList.clear();
        var apiData = responseData['data'];
        for (var item in apiData) {
          seVillageList.add(VillageModel.fromJson(item));
        }
      } else {
        print("API Failed: ${responseData["message"]}");
      }
    } catch (e) {
      print("Error: $e");
    } finally {
      isScreenLoading = false;
      update();
    }
  }
}
