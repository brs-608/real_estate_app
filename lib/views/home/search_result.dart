import 'package:burmic_real_state/views/home/home_screen.dart';
import 'package:burmic_real_state/views/widgets/property_card.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';

import '../widgets/preference.dart';
import 'home.dart';

class SearchResult extends StatelessWidget {

  List<Map<String,dynamic>> propertyData = [
    {
      "propertyType" : "On Rent",
      "propertyRate" : "6900",
      "propertyTitle" : "Big Mother Fucking House",
      "propertyAddress" : "Heera Mandi , Lahore",
      "propertySizeInSqft" : 3000,
      "noOfBathrooms" : 2,
      "noOfBeds" : 8,
      "image" : "assets/property1.jpg"
    },
    {
      "propertyType" : "On Rent",
      "propertyRate" : "6900",
      "propertyTitle" : "Big Mother Fucking House",
      "propertyAddress" : "Heera Mandi , Lahore",
      "propertySizeInSqft" : 3000,
      "noOfBathrooms" : 2,
      "noOfBeds" : 8,
      "image" : "assets/property1.jpg"
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SingleChildScrollView(
          child: SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.only(top: 15,right: 10,left: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          InkWell(
                            borderRadius : BorderRadius.circular(100),
                            onTap: (){
                              // Navigator.pop(context);
                              Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Home()));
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
                              child: FaIcon(FontAwesomeIcons.arrowLeft,color: Colors.black.withValues(alpha: 0.6),size: 16,),
                            ),
                          ),
                          Padding(
                              padding: EdgeInsets.only(left: 10),
                              child: Text("Search Results",style: GoogleFonts.poppins(color: Colors.black,fontWeight: FontWeight.w600,fontSize: 18),)),
                        ],
                      ),
                      Container(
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
                      )
                    ],
                  ),
                ),
                Container(
                  alignment: Alignment.topLeft,
                  padding: EdgeInsets.only(left: 12,top: 10),
                  child: Text("6 Properties Found",style: GoogleFonts.poppins(color: Colors.black,fontWeight: FontWeight.w500,fontSize: 18),),
                ),
                Container(
                  alignment: Alignment.topLeft,
                  padding: EdgeInsets.only(left: 12,top: 5),
                  child: Text("Matching your search criteria",style: GoogleFonts.poppins(color: Colors.black,fontWeight: FontWeight.w300,fontSize: 13),),
                ),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Padding(
                    padding: EdgeInsets.only(left: 10,right: 10,top: 20),
                    child: Row(
                      children: [
                        Preference(
                          title: "Most Relevant",
                        ),
                        Preference(
                          title: "Newest",
                        ),
                        Preference(
                          title: "Price : Low To High",
                        ),
                        Preference(
                          title: "Price : High To Low",
                        ),
                        Preference(title: "House"),
                        Preference(
                          title: "Apartments",
                        ),
                      ],
                    ),
                  ),
                ),
                Column(
                  children: propertyData.map((element){
                    return PropertyCard(
                        propertyType: element["propertyType"],
                        propertyTitle: element["propertyTitle"],
                        propertyAddress: element["propertyAddress"],
                        propertyRate: element["propertyRate"],
                        propertySizeInSqft: element["propertySizeInSqft"],
                        noOfBathrooms: element["noOfBathrooms"],
                        noOfBeds: element["noOfBeds"],
                        image: element["image"]
                    );
                  }).toList(),
                )
              ],
            ),
          ),
        ),
    );
  }
}
