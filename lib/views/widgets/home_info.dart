import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeInfo extends StatelessWidget {
  String what;
  int howMany;
  bool usingInCard;
  HomeInfo({required this.howMany,required this.what,required this.usingInCard});
  @override
  Widget build(BuildContext context) {
    return Container(
        margin: EdgeInsets.only(right: 5),
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: Colors.black26,width: 1)
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 5,vertical: 3),
          child: Row(
            children: [
              what == "sqft"?Icon(Icons.open_in_full_outlined,color: Colors.black26,size: usingInCard?9:11,):FaIcon(what == "bd"?FontAwesomeIcons.bed:what == "ba"?FontAwesomeIcons.bath:null,color: Colors.black26,size: usingInCard?9:11,),
              SizedBox(width: usingInCard?3:4,),
              Text("$howMany $what",style: GoogleFonts.poppins(color: Colors.black38,fontSize: usingInCard?8:10),)
            ],
          ),
        )
    );
  }
}
