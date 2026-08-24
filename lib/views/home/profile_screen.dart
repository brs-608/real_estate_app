import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(top: 10,left: 15,right: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Row(
              children: [
                Padding(padding : EdgeInsets.only(right: 5),child: FaIcon(FontAwesomeIcons.circleUser,size: 21,)),
                Text("Profile",style: GoogleFonts.poppins(fontSize: 22,fontWeight: FontWeight.w400,color: Colors.black),),
              ],
            ),
            Padding(
              padding:  EdgeInsets.only(top: 20),
              child: Center(
                child: Stack(
                  children: [
                    SizedBox(height: 150,),
                    CircleAvatar(
                      radius: 60,
                      backgroundColor: Colors.blue,
                    ),
                    Positioned(
                      bottom: 15,
                      left: 40,
                      child: Container(
                        alignment: Alignment.center,
                        height: 40,
                        width: 40,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                Colors.white,
                                Colors.white
                              ]
                          ),
                        ),
                        child: Container(
                          alignment: Alignment.center,
                          height: 35,
                          width: 35,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  Colors.blue.withValues(alpha: 0.4),
                                  Colors.blue.withValues(alpha: 0.2),
                                ]
                            ),
                          ),
                          child: FaIcon(FontAwesomeIcons.pencil,color: Colors.blue.withValues(alpha: 1),size: 16,),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Center(child: Text("Burhan Shaikh",style: GoogleFonts.poppins(fontSize: 22,fontWeight: FontWeight.w600,color: Colors.black),)),
            Center(child: Text("burhanshaikh608@hotmail.com",style: GoogleFonts.poppins(fontSize: 12,fontWeight: FontWeight.w400,color: Colors.black.withValues(alpha: 0.5)),)),
            Padding(
              padding: EdgeInsets.only(top: 10),
                child: Center(child: Text("Become a Seller",style: GoogleFonts.poppins(fontSize: 14,fontWeight: FontWeight.w500,color: Colors.blue),))),
            Padding(
              padding: EdgeInsets.only(left: 5,top: 20),
                child: Text("Account Settings",style: GoogleFonts.poppins(fontSize: 14,fontWeight: FontWeight.w500,color: Colors.black.withValues(alpha: 0.6)),)),
            _profileSettingWidget("Personal Information"),
            _profileSettingWidget("Notification"),
            Padding(
                padding: EdgeInsets.only(left: 5,top: 20),
                child: Text("Help & Support",style: GoogleFonts.poppins(fontSize: 14,fontWeight: FontWeight.w500,color: Colors.black.withValues(alpha: 0.6)),)),
            _profileSettingWidget("Privacy Policy"),
            _profileSettingWidget("Terms & Conditions"),
            _profileSettingWidget("FAQ & Help"),
            Padding(
                padding: EdgeInsets.only(top: 20,left: 5),
                child: Text("Logout",style: GoogleFonts.poppins(fontSize: 16,fontWeight: FontWeight.w500,color: Colors.red),)),

          ],
        ),
      ),
    );
  }
}

Widget _profileSettingWidget(String settingType){
  return Padding(
    padding: EdgeInsets.only(left: 5,right: 10,top: 15),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(settingType,style: GoogleFonts.poppins(fontSize: 16,fontWeight: FontWeight.w500,color: Colors.black),),
        FaIcon(FontAwesomeIcons.arrowRight,size: 14,color: Colors.black,)
      ],
    ),
  );
}