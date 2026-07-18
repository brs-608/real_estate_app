import 'dart:ui';

import 'package:burmic_real_state/views/home/property_details.dart';
import 'package:burmic_real_state/views/widgets/home_info.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';

class PropertyCard extends StatelessWidget {
  String propertyType;
  String propertyTitle;
  String propertyAddress;
  String propertyRate;
  int noOfBeds;
  int noOfBathrooms;
  int propertySizeInSqft;
  String image;
  PropertyCard({
    required this.propertyType,
    required this.propertyTitle,
    required this.propertyAddress,
    required this.propertyRate,
    required this.propertySizeInSqft,
    required this.noOfBathrooms,
    required this.noOfBeds,
    required this.image
});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(10),
      onTap : (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=>PropertyDetails()));
      },
      child: Card(
        elevation: 1,
        margin: EdgeInsets.only(left: 15,right: 15,top: 10,bottom: 5),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10)
        ),
        child: Container(
          margin: EdgeInsets.only(left: 5,right: 5,top: 5),
          height: 270,
          width: double.infinity,
          child: Column(
            children: [
                Stack(
                  children: [
                    Container(
                      height: 170,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        image: DecorationImage(image: AssetImage(image),fit: BoxFit.fill)
                      ),
                    ),
                    Positioned(
                      left: 5,
                      top: 5,
                      child: Container(
                        // alignment: Alignment.center,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(
                            width: 1,
                              color: Colors.white.withValues(
                              alpha: 0.2)),
                          color: Colors.black.withValues(alpha: 0.09)
                        ),
                        padding: EdgeInsets.symmetric(horizontal: 8,vertical: 5),
                          child: Text("$propertyType",style: GoogleFonts.poppins(color: Colors.white,fontSize: 8),)),
                    ), Positioned(
                      right: 5,
                      top: 5,
                      child: Container(
                        // alignment: Alignment.center,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(
                            width: 1,
                              color: Colors.white.withValues(
                              alpha: 0.2)),
                          color: Colors.black.withValues(alpha: 0.09)
                        ),
                        padding: EdgeInsets.symmetric(horizontal: 8,vertical: 5),
                          child: Icon(Icons.bookmark_border_outlined,color: Colors.white.withValues(alpha: 0.6),size: 12,)),
                    ),
                  ],
                ),
              Padding(
                padding: EdgeInsets.only(top: 10,left: 10,right: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("$propertyTitle",style: GoogleFonts.poppins(color: Colors.black,fontSize: 14,fontWeight: FontWeight.w500),maxLines: 2,),
                    Text("\$$propertyRate",style: GoogleFonts.poppins(color: Colors.deepPurple,fontSize: 16,fontWeight: FontWeight.w700),maxLines: 2,),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.only(left: 10),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.location_on_outlined,size: 14,color: Colors.black45,),
                    Text("$propertyAddress",style: GoogleFonts.poppins(color: Colors.black45,fontSize: 9,fontWeight: FontWeight.w500),)
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.only(left: 10,right: 10,top: 15),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    HomeInfo(howMany: noOfBeds, what: "bd", usingInCard: true),
                    HomeInfo(howMany: noOfBathrooms, what: "ba", usingInCard: true),
                    HomeInfo(howMany: propertySizeInSqft, what: "sqft", usingInCard: true),
                  ],
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}
