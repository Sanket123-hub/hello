import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../commonWidget/common_widget.dart';
import '../controller/login_controller.dart';
import '../signUpScreen/forgot_screen.dart';
import '../signUpScreen/signup_screen.dart';

class LoginBuyerScreen extends StatefulWidget {
  final String type;
  const LoginBuyerScreen({super.key, required this.type});

  @override
  State<LoginBuyerScreen> createState() => _LoginBuyerScreenState();
}

class _LoginBuyerScreenState extends State<LoginBuyerScreen> {

  LoginController controller = Get.put(LoginController());

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    controller.clearController();
  }

    @override
    Widget build(BuildContext context) {
      return GetBuilder<LoginController>(
        builder: (controller) {
          return Scaffold(
            appBar: AppBar(
              title: Text('Login'),
              centerTitle: true,
            ),
            body: SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10.0),
                child: Form(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 160),
                      Center(
                        child: Text(
                          widget.type == '1'
                              ? "Login to Buyer"
                              : "Login to Seller",
                          style: TextStyle(fontSize: 30),
                        ),
                      ),
                      SizedBox(height: 40),
                      Text('Email'),
                      CommonTextField(
                        prefixIcon: Icon(Icons.email),
                        controller:
                             widget.type == '1'
                            ? controller.emailController
                            : controller.selleremailController,
                        hintText: 'Email Id',
                      ),
                      SizedBox(height: 20),
                      Text("Password"),
                      TextFormField(
                        validator: (value) {
                          return value!.isEmpty ?
                          'Please enter password'
                              : null;
                        },
                        keyboardType: TextInputType.visiblePassword,
                        controller:
                             widget.type == '1'
                            ? controller.passwordController
                            : controller.sellerpasswordController,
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
                      SizedBox(height: 15),
                      Center(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            InkWell(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => ForgotScreen(),
                                  ),
                                );
                              },
                              child: Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(200),
                                  ),
                                  child: Text(
                                    'Forgot Password?',
                                  )),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 30),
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
                              "Login",
                              style: TextStyle(
                                  fontSize: 18, color: Colors.white),
                            ),
                            onPressed: () {
                              if (controller.emailController.text.trim().isEmpty &&
                                  controller.selleremailController.text.trim().isEmpty) {
                                commonSnackbar(context, 'Please enter email.');
                              } else if (controller.passwordController.text.trim().isEmpty
                                  && controller.sellerpasswordController.text.trim().isEmpty) {
                                commonSnackbar(
                                    context, 'Please enter password.');
                              } else {
                                controller.userloginMethod(
                                    controller.emailController.text.trim(),
                                    controller.passwordController.text.trim() ,
                                    context: context,
                                    type: widget.type );
                              }
                            },
                          ),
                        ),
                      ),
                      SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text("Don't have an account yet?  "),
                          InkWell(
                            onTap: () {
                              if (controller.isChecked) {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        SignUpScreen(type: widget.type),
                                  ),
                                );
                              } else {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        SignUpScreen(type: widget.type),
                                  ),
                                );
                              }
                            },
                            child: Text(
                              'Sign up ',
                              style: TextStyle(
                                color: Colors.blueAccent,
                              ),
                            ),
                          ),
                          Text('Now'),
                        ],
                      ),
                    ],
                  ),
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

