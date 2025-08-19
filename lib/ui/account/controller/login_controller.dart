import 'dart:convert';
import 'dart:io';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../allScreen/home_screen.dart';
import '../loginScreens/welcom_screen.dart';
import 'package:dotted_border/dotted_border.dart';

class LoginController extends GetxController {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController selleremailController = TextEditingController();
  TextEditingController sellerpasswordController = TextEditingController();


  bool isChecked = false;
  bool isPasswordVisible = false;
  bool isScreenLoading = true;
  String imagePath = "" ;

  String? selectedMaterialType;
  String? selectedUnitType;

  List<String> materialType = ['Woolr', 'Linenn', '60 gram', '60 gram 6500' , 'weightless panna' , 'white cat'];

  List<String> unitType = ['Meter', 'Kg', 'Lot'];

  clearController() {
    emailController.clear();
    passwordController.clear();
    selleremailController.clear();
    sellerpasswordController.clear();
  }


  userloginMethod(
      String email,
      String password, {
        required BuildContext context,
        required String type,
      }
      )
  async {
    try {
      isScreenLoading = true;
      update();

      var request = http.MultipartRequest(
        "POST",
        Uri.parse('https://greybazzar.2-min.in/api/register'),
      );

      request.fields.addAll({
      "type":"1",
      "name":"Testing",
      "mobile_number":"9090909090",
      "gst":"24ABCDE9001EBZ5",
      "email": type =='1' ? emailController.text.trim() : selleremailController.text.trim(),
      "address": '',
      "password": type =='1' ? passwordController.text.trim() : sellerpasswordController.text.trim(),
      "company_name":'',
      "pancard":'',
      "material_list":'',
      "machine_list":'',
      });


      http.StreamedResponse streamedResponse = await request.send();
      var finalResponse = await http.Response.fromStream(streamedResponse);


      var apiData = jsonDecode(finalResponse.body);

      if (apiData["status"] == 200) {
        print(" Login Success: $apiData");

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
      } else {
        print("error");
        isScreenLoading = false;
      }
    } catch (e) {
      isScreenLoading = false;
      print("error : $e ");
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


   showDialodBox (BuildContext context , String title, String text){
    showDialog(
        context: context,
        builder: (BuildContext context){
          return AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            backgroundColor: Colors.white,
            titlePadding: EdgeInsets.zero, // remove default padding
            title: Container(
              padding:  EdgeInsets.all(16),
              decoration:  BoxDecoration(
                color: Colors.grey.withAlpha(60),
                borderRadius: BorderRadius.vertical(top: Radius.circular(9)),
              ),
              child:  Text(
                title,
                style: GoogleFonts.poppins(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ),
            content: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Are you sure you want to $text',
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
            actionsPadding: EdgeInsets.symmetric(horizontal: 15 , vertical: 10),
            actions: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    style: ElevatedButton.styleFrom(
                      minimumSize: Size(100, 38),
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,
                      elevation: 2,
                      padding:  EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child:  Text('No',
                      style: GoogleFonts.poppins(
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: () {
                      logout(context);
                    },
                    style: ElevatedButton.styleFrom(
                      minimumSize: Size(100, 40),
                      backgroundColor: Colors.brown,
                      foregroundColor: Colors.black,
                      elevation: 2,
                      padding:  EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child:  Text(
                      'Yes',
                      style: GoogleFonts.poppins(
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              )
            ],
          );
        }
    );
  }


  addReqDialodBox(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          backgroundColor: Colors.white,
          titlePadding: EdgeInsets.zero,
          title: Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.grey.withAlpha(60),
              borderRadius: BorderRadius.vertical(top: Radius.circular(9)),
            ),
            child: Text(
              'Add Material',
              style: GoogleFonts.poppins(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
          ),
          content: Padding(
            padding: const EdgeInsets.all(3.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 10),

                Text(
                  'Material Name',
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: Colors.black,
                  ),
                ),

                SizedBox(height: 6),

                TextFormField(
                  keyboardType: TextInputType.text,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(3),
                      borderSide: BorderSide(color: Colors.black),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(3),
                      borderSide: BorderSide(color: Colors.black),
                    ),
                  ),
                ),

                SizedBox(height: 16),

                Text(
                  'Image',
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: Colors.black,
                  ),
                ),

                SizedBox(height: 6),

                InkWell(
                  onTap: (){
                    showImagePicker(context);
                  },
                  child: DottedBorder(
                    color: Colors.grey,
                    strokeWidth: 2,
                    borderType: BorderType.RRect,
                    radius: Radius.circular(3),
                    dashPattern: [5, 5],
                    child: Container(
                      width: MediaQuery.of(context).size.width,
                      height: 125,
                      color: Colors.white,
                      child: Center(
                        child: InkWell(
                          onTap: () {
                            showImagePicker(context);
                          },
                          child: Icon(Icons.add),
                        ),
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 5), // --> નીચે જગ્યા
              ],
            ),
          ),
          actions: [
            SizedBox(
              height: 45,
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.brown.shade700,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                child: Text(
                  "Submit",
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w300,
                    color: Colors.white,
                  ),
                ),
                onPressed: () {},
              ),
            ),
            SizedBox(width: 10)
          ],
        );
      },
    );
  }

  getImage({required ImageSource ImageSource})async{
    final ImagePicker _picker = ImagePicker();
    final image = await _picker.pickImage(source: ImageSource);
    if(image != null){
      imagePath = image.path.toString();
    }
  }

  showImagePicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (BuildContext context) {
        return Container(
          height: 170,
          padding: EdgeInsets.all(16),
          child:
         // imagePath.isNotEmpty
             // ? Image(
            // image: imagepath.toString(),
       //     fit: BoxFit.fill,
      //    )
          //    :
              Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Select Photo',
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                  ),
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    children: [
                      CircleAvatar(
                        radius: 30,
                        backgroundColor: Colors.grey,
                        child: Center(
                          child: IconButton(
                            icon: Icon(Icons.camera_alt, size: 30),
                            onPressed: () {
                              getImage(ImageSource: ImageSource.camera);
                            },
                          ),
                        ),
                      ),
                      Text('Camera'),
                    ],
                  ),
                  Column(
                    children: [
                      CircleAvatar(
                        radius: 30,
                        backgroundColor: Colors.grey,
                        child: Center(
                          child: IconButton(
                            icon: Icon(Icons.image, size: 30),
                            onPressed: () {
                              getImage(ImageSource: ImageSource.gallery);
                              // TODO: Open gallery logic
                            },
                          ),
                        ),
                      ),
                      Text('Gallery'),
                    ],
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }


}

