import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../commonWidget/common_widget.dart';
import '../controller/login_controller.dart';
import '../controller/signin_controller.dart';

class ForgotScreen extends StatefulWidget {
  const ForgotScreen({super.key});

  @override
  State<ForgotScreen> createState() => _ForgotScreenState();
}

class _ForgotScreenState extends State<ForgotScreen> {
  SignupController signupcontroller = Get.put(SignupController());

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SignupController>(builder: (controller) {
      return Scaffold(
        appBar: AppBar(),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 120),
              Center(
                child: Text(
                  "Forgot Password",
                  style: TextStyle(fontSize: 30),
                ),
              ),
              SizedBox(height: 30),
              Center(
                child: Text(
                  'please enter the 6-digit OTP sent on your mobile number to',
                ),
              ),
              Center(
                child: Text(
                  'reset your password',
                ),
              ),
              SizedBox(height: 40),
              Text('Mobile No.'),
              CommonTextField(
                controller: signupcontroller.numberController,
                hintText: 'Mobile No',
              ),
              SizedBox(height: 40),
              SizedBox(
                height: 50,
                width: MediaQuery.of(context).size.width,
                child: InkWell(
                  splashColor: Colors.white,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Text(
                      "Continue",
                      style: TextStyle(fontSize: 18, color: Colors.white),
                    ),
                    onPressed: ()  {
                      if(controller.numberController.text.trim().isEmpty){
                        commonSnackbar(context, 'Please enter Valid number.');
                      }else{

                        Navigator.of(context).pop();
                        }
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}




void commonSnackbar(BuildContext context , message) {
  final snackBar = SnackBar(
    duration: Duration(seconds: 1),
    content: Text(message),
  );
  ScaffoldMessenger.of(context).showSnackBar(snackBar);
}
