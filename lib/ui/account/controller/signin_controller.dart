import 'dart:convert';
import 'package:grey_bazzar/ui/account/loginScreens/login_buyer.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../allScreen/home_screen.dart';
import '../loginScreens/welcom_screen.dart';

class SignupController extends GetxController {
  TextEditingController nameController = TextEditingController();
  TextEditingController numberController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController companyNameController = TextEditingController();
  TextEditingController signupemailController = TextEditingController();
  TextEditingController signuppasswordController = TextEditingController();
  TextEditingController sellernameController = TextEditingController();
  TextEditingController sellernumberController = TextEditingController();
  TextEditingController sellersuemailController = TextEditingController();
  TextEditingController sellersupasswordController = TextEditingController();

  bool isLoading = true;
  bool isPasswordVisible = false;
  bool isScreenLoading = true;


  clearController() {
    signupemailController.clear();
    signuppasswordController.clear();
    sellersuemailController.clear();
    sellersupasswordController.clear();
    nameController.clear();
    sellernameController.clear();
    addressController.clear();
    companyNameController.clear();
    sellernumberController.clear();
    numberController.clear();
  }

  usersignupMethod(
      String email,
      String password,
      { required BuildContext context,
        required String type,
      })
  async {

    try {
      isScreenLoading = true;
      update();


      var request = http.MultipartRequest(
          "POST",
          Uri.parse(
              'https://greybazzar.2-min.in/api/register',
          ),
      );

      request.fields.addAll({
        "type": "1",
        "name": type == '1'
            ? nameController.text.trim()
            : sellernameController.text.trim(),
        "mobile_number": type == '1'
            ? numberController.text.trim()
            : sellernumberController.text.trim(),
        "gst": "24ABCDE9001EBZ5",
        "email": type == '1'
            ? signupemailController.text.trim()
            : sellersuemailController.text.trim(),
        "address": type == '1' ? addressController.text.trim() : '',
        "password": type == '1'
            ? signuppasswordController.text.trim()
            : sellersupasswordController.text.trim(),
        "company_name": type == '1' ? companyNameController.text.trim() : '',
        "pancard": '',
        "material_list": '',
        "machine_list": '',
      });


      http.StreamedResponse response = await request.send();
      var finalResponse = await http.Response.fromStream(response);
      var apiData = jsonDecode(finalResponse.body);

      if (apiData["status"] == 200) {

         print(apiData);
          isScreenLoading = false;

         String token =apiData["data"]["token"];

         SharedPreferences prefs = await SharedPreferences.getInstance();
         await prefs.setString("token", token ?? "");
         await prefs.setString("userType", type);
         await prefs.setBool("isLoggedIn", true);


         Navigator.pushReplacement(
           context,
           MaterialPageRoute(builder: (context) => HomeScreen()),
         );
         commonSnackbar(context, 'Register successfully');
      } else {
        print("error");
        isScreenLoading = false;

      }
    } catch (e) {
      print("error");
      isScreenLoading = false;

    }
  }


   logout(BuildContext context) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    print("After clear: token=${prefs.getString('token')}, userType=${prefs.getString('userType')}, isLoggedIn=${prefs.getBool('isLoggedIn')}");

    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => WelcomScreen()),
    );
  }


  commonSnackbar(BuildContext context, message) {
    final snackBar = SnackBar(
      backgroundColor: Colors.green ,
      duration: Duration(seconds: 1),
      content: Text(message),
    );
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }

}
