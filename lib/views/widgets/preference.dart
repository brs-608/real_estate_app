import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Preference extends StatefulWidget {
  String title;
  bool isSelected = false;
  Preference({required this.title,});

  @override
  State<Preference> createState() => _PreferenceState();
}

class _PreferenceState extends State<Preference> {
  @override
  Widget build(BuildContext context) {

    return Padding(
      padding: EdgeInsets.only(left: 3,right: 3),
      child: GestureDetector(
        onTap: (){
          setState(() {
            widget.isSelected = !widget.isSelected;
          });
        },
        child: Container(
          alignment: Alignment.center,
          height: 25,
          // width: 60,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30),
              color: widget.isSelected?Color(0xff7f40ed,):null,
            gradient: !widget.isSelected?LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.blueGrey.withValues(alpha: 0.12),
                  Colors.blueGrey.withValues(alpha: 0.08),
                ]
            ):null
          ),
          child: Padding(
            padding: EdgeInsets.only(left: 10,right:10),
              child: Text("${widget.title}",style: GoogleFonts.poppins(color: widget.isSelected?Colors.white:Colors.deepPurple.withValues(alpha: 0.9),fontSize: 10,fontWeight: FontWeight.w400),)),
        ),
      ),
    );
  }
}
