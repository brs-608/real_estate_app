import 'dart:ui';

import 'package:burmic_real_state/views/widgets/background.dart';
import 'package:burmic_real_state/views/widgets/preference.dart';
import 'package:burmic_real_state/views/widgets/property_card.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';

import 'NotificationScreen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Background(),
        SingleChildScrollView(
          child: SafeArea(
            bottom: false,
            child: Padding(
              padding: EdgeInsets.only(bottom: 90,),
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.only(left: 10,right: 10,top: 5),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              backgroundColor: Colors.blue,
                              radius: 18,
                              backgroundImage:AssetImage("assets/real.jpeg"),
                              // child: Image.asset("assets/logo.jpg"),
                            ),
                            Padding(
                              padding: EdgeInsets.only(left: 5),
                                child: Text("Hello Burhan",style: GoogleFonts.poppins(color: Colors.black,fontWeight: FontWeight.w500,fontSize: 16),)),
                          ],
                        ),
                        GestureDetector(
                          onTap: (){
                            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>NotificationScreen()));
                          },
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
                                    Colors.blueGrey.withValues(alpha: 0.2),
                                    Colors.blueGrey.withValues(alpha: 0.1),
                                  ]
                              ),
                            ),
                            child: FaIcon(FontAwesomeIcons.bell,color: Colors.black.withValues(alpha: 0.6),size: 16,),
                          ),
                        )
                      ],
                    ),
                  ),
                  Container(
                    alignment: Alignment.topLeft,
                    padding: EdgeInsets.only(left: 12,top: 10),
                    child: Text("Find Your Dream Home",style: GoogleFonts.poppins(color: Colors.black,fontWeight: FontWeight.w400,fontSize: 14),),
                  ),
                  Container(
                    alignment: Alignment.topLeft,
                    padding: EdgeInsets.only(left: 12,top: 5),
                    child: Text("Discover properties tailored to your preferences",style: GoogleFonts.poppins(color: Colors.black,fontWeight: FontWeight.w300,fontSize: 10),),
                  ),
                  Padding(
                    padding: EdgeInsets.only(top: 10),
                    child: Row(
                      children: [
                        Expanded(
                          flex: 3,
                          child: Card(
                            elevation: 1,
                            margin: EdgeInsets.only(left: 17,right : 5),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                            child: Container(
                              alignment: Alignment.center,
                              height: 30,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(30),
                                gradient: LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.topRight,
                                    colors: [
                                      Color(0xffef29ff).withValues(alpha: 0.07),
                                      Color(0xff9c41fa).withValues(alpha: 0.17),
                                    ]
                                )
                              ),
                              child: Padding(
                                padding: EdgeInsets.only(left: 10,right: 10),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    FaIcon(FontAwesomeIcons.magnifyingGlass,color: Colors.black.withValues(alpha: 0.3),size: 13,fontWeight: FontWeight.w100,),
                                    Expanded(
                                      child: Container(
                                        padding: EdgeInsets.only(bottom: 8,left: 5),
                                        height: 30,
                                        child: TextFormField(
                                          maxLines: 1,
                                          // textAlignVertical: TextAlignVertical.top,
                                          cursorWidth: 1,
                                          style: GoogleFonts.poppins(fontSize: 10),
                                          cursorColor: Colors.white,
                                          decoration: InputDecoration(
            
                                            // contentPadding: EdgeInsets.zero,
                                            hintText: "Search",
                                            hintStyle: GoogleFonts.poppins(color: Colors.black.withValues(alpha: 0.3),fontSize: 10),
                                            border: InputBorder.none,
                                            focusedBorder: InputBorder.none,
                                            focusedErrorBorder: InputBorder.none,
                                            enabledBorder: InputBorder.none,
                                            disabledBorder: InputBorder.none,
                                            errorBorder: InputBorder.none,
                                          ),
                                        ),
                                      ),
                                    ),
                                    FaIcon(FontAwesomeIcons.filter,color: Colors.black.withValues(alpha: 0.2),size: 15,),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          child: Container(
                            margin: EdgeInsets.only(left: 0,right: 10),
                            height: 30,
                            width: double.infinity,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(30),
                                color: Color(0xff7f40ed)
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.light_mode_outlined,color: Colors.white,size: 12,),
                                SizedBox(width: 2,),
                                Text("Deep Search",style: GoogleFonts.poppins(color: Colors.white,fontWeight: FontWeight.w500,fontSize: 9),),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Padding(
                      padding: EdgeInsets.only(left: 20,right: 10,top: 20),
                      child: Row(
                        children: [
                          Preference(
                            title: "All",
                          ),
                          Preference(
                            title: "For Sale",
                          ),
                          Preference(
                            title: "On Rent",
                          ),
                          Preference(
                            title: "Studios",
                          ),
                          Preference(title: "House"),
                          Preference(
                            title: "Apartments",
                          ),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(left: 20,right: 10,top: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          alignment: Alignment.topLeft,
                          // padding: EdgeInsets.only(left: 12,top: 10),
                          child: Text("Recommended for You",style: GoogleFonts.poppins(color: Colors.black,fontWeight: FontWeight.w500,fontSize: 15),),
                        ),
                        FaIcon(FontAwesomeIcons.filter,color: Colors.black38,size: 14,)
                      ],
                    ),
                  ),
                  PropertyCard(
                    propertyType: "For Sale",
                    propertyTitle: "Nearby Properties",
                    propertyAddress: "DHA PHASE 5, Karachi",
                    propertyRate: "9,100",
                    propertySizeInSqft: 3000,
                    noOfBathrooms: 3,
                    noOfBeds: 6,
                    image: "assets/property.jpg",
                  ),
                  PropertyCard(
                    propertyType: "On Rent",
                    propertyTitle: "Nearby Properties",
                    propertyAddress: "Behria Town, Karachi",
                    propertyRate: "6900",
                    propertySizeInSqft: 3000,
                    noOfBathrooms: 2,
                    noOfBeds: 7,
                    image: "assets/property1.jpg",
                  ),

                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
