import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../controller/login_controller.dart';
import '../profileAllScreens/change_password.dart';
import '../profileAllScreens/gst_search_screen.dart';
import '../profileAllScreens/my_profile_screen.dart';
import '../profileAllScreens/requirement_history.dart';
import 'dealHistory_screen.dart';


class AccountScreen extends StatefulWidget {
  final String type;
  const AccountScreen({super.key, required this.type});

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {

  LoginController controller = Get.put(LoginController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Column(
          children: [
            Container(
              height: 240,
              width: MediaQuery.of(context).size.width,
              padding: EdgeInsets.symmetric(vertical: 20),
              child: Card(
                color: Colors.brown,
                elevation: 0,
                child: Column(
                  children: [
                    SizedBox(height: 15),
                    CircleAvatar(
                      radius: 40,
                      backgroundImage: NetworkImage(
                          ''),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'sanket Radadiya',
                      style: GoogleFonts.poppins(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      '9023072408',
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        fontWeight: FontWeight.w300,
                        letterSpacing: 0,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      'sanketradadiya710@gmail.com',
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        fontWeight: FontWeight.w300,
                        letterSpacing: 0,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 10),

                buildCompactTile(
                    "My Profile",
                        (){
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) =>
                                MyProfileScreen(type: widget.type),
                            ),
                          );
                        },
                ),
                buildCompactTile(
                    "Requirement History",
                        (){
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) =>
                                RequirementHistory(),
                            ),
                          );
                        },
                ),
                buildCompactTile(
                    "Deal History",
                        (){
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) =>
                                DealHistoryScreen(),
                            ),
                          );
                        },
                ),
                buildCompactTile(
                    "GST Search",
                        (){
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) =>
                              GstSearchScreen(),
                            ),
                          );
                        },
                ),
                buildCompactTile(
                    "Change Password",
                        (){
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) =>
                                ChangePasswordScreen(),
                            ),
                          );
                        },
                ),
                buildCompactTile(
                    "Logout",
                        (){
                          controller.showDialodBox(context, 'Logout' , 'logout?');
                        },
                ),
             SizedBox(height: 30),

            Padding(
              padding:  EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                height: 50,
                width: MediaQuery.of(context).size.width,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    padding:  EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  onPressed: () {
                    controller.showDialodBox(context, 'Delete Account' , 'delete your account?');
                  },
                  child:  Text(
                    "Delete Account",
                    style: GoogleFonts.poppins(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildCompactTile(String title, VoidCallback onTap) {
    return Column(
      children: [
        ListTile(
          contentPadding:  EdgeInsets.symmetric(horizontal: 16),
          visualDensity:  VisualDensity(vertical: -3),
          title: Padding(
            padding:  EdgeInsets.symmetric(vertical: 8.0),
            child: Text(
              title,
              style: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                letterSpacing: 0.1,
                color: Colors.black,
              ),
            ),
          ),
          trailing: Icon(Icons.arrow_forward_ios, size: 14),
          onTap: onTap
        ),
        Divider(height: 1, thickness: 0.5, color: Colors.grey)
      ],
    );
  }

}