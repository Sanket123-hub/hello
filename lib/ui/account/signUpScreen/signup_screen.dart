import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../commonWidget/common_widget.dart';
import '../controller/login_controller.dart';
import '../controller/signin_controller.dart';
import '../loginScreens/login_buyer.dart';

class SignUpScreen extends StatefulWidget {
  final String type;

  const SignUpScreen({super.key, required this.type});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  SignupController controller = Get.put(SignupController());


  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    controller.clearController();
  }


  @override
  Widget build(BuildContext context) {
    return GetBuilder<SignupController>(
      builder: (controller) {
        return Scaffold(
          appBar: AppBar(),
          body: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 60),
                  Center(
                    child: Text(
                      "Sign Up",
                      style: TextStyle(fontSize: 30),
                    ),
                  ),
                  SizedBox(height: 20),
                  Text('Name'),
                  CommonTextField(
                    controller:
                    widget.type == '1'
                        ? controller.nameController
                        : controller.sellernameController,
                    hintText: 'Name',
                  ),
                  SizedBox(height: 20),
                  Text("Mobile No."),
                  CommonTextField(
                    prefixIcon: Icon(Icons.phone),
                    controller: controller.numberController,
                    hintText: 'Mobile No',
                  ),
                  SizedBox(height: 20),
                  Text("Email Id"),
                  CommonTextField(
                    prefixIcon: Icon(Icons.email),
                    controller:
                    widget.type == '1'
                        ? controller.signupemailController
                        : controller.sellersuemailController,
                    hintText: 'Email Id',
                  ),
                  SizedBox(height: 20),
                  Text("Password"),
                  TextFormField(
                    controller:
                    widget.type == '1'
                        ? controller.signuppasswordController
                        : controller.sellersupasswordController,
                    decoration: InputDecoration(
                      prefixIcon: Icon(Icons.password_rounded),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      hintText: 'Password',
                      suffixIcon: IconButton(
                        icon: Icon(
                          controller.isPasswordVisible
                              ? Icons.visibility
                              : Icons.visibility_off,
                        ),
                        onPressed: () {
                          setState(() {
                            controller.isPasswordVisible =
                                !controller.isPasswordVisible;
                          });
                        },
                      ),
                    ),
                    obscureText: !controller.isPasswordVisible,
                  ),
                  SizedBox(height: 20),
                  if (widget.type == '0')
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Company Name"),
                        CommonTextField(
                          controller: controller.companyNameController,
                          hintText: 'Company Name',
                        ),
                        SizedBox(height: 20),
                        Text("Address"),
                        TextFormField(
                          controller: controller.addressController,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            hintText: 'Address',
                            prefixIcon: Icon(Icons.location_on),
                          ),
                        ),
                      ],
                    ),
                  SizedBox(height: 25),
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
                          "Sign Up",
                          style: TextStyle(fontSize: 18, color: Colors.white),
                        ),
                        onPressed: () {
                          if (controller.nameController.text.trim().isEmpty  &&
                              controller.sellernameController.text.trim().isEmpty) {
                            commonSnackbar(context, 'Please enter name.');
                          } else if (controller.numberController.text.trim().isEmpty &&
                              controller.sellernumberController.text.trim().isEmpty) {
                            commonSnackbar(context, 'Please enter number.');
                          } else if (controller.signupemailController.text.trim().isEmpty &&
                              controller.sellersuemailController.text.trim().isEmpty ) {
                            commonSnackbar(context, 'Please enter email.');
                          } else if (controller.signuppasswordController.text.trim().isEmpty  &&
                              controller.sellersupasswordController.text.trim().isEmpty) {
                            commonSnackbar(context, 'Please enter password.');
                          } else {
                            controller.usersignupMethod(
                                widget.type== '1' ?  controller.signupemailController.text.trim() : controller.sellersuemailController.text.trim(),
                                widget.type== '1' ?  controller.signuppasswordController.text.trim() : controller.sellersupasswordController.text.trim(),
                                context: context,
                                type: widget.type );
                          }
                        },
                      ),
                    ),
                  ),
                  SizedBox(height: 25),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text("Already have an account? "),
                      InkWell(
                        onTap: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  LoginBuyerScreen(type: widget.type),
                            ),
                          );
                        },
                        child: Text(
                          'Sign In ',
                          style: TextStyle(
                            color: Colors.blueAccent,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

void commonSnackbar(BuildContext context, message) {
  final snackBar = SnackBar(
    duration: Duration(seconds: 1),
    content: Text(message),
  );
  ScaffoldMessenger.of(context).showSnackBar(snackBar);
}
