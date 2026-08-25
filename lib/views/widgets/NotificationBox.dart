import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';

class NotificationBox extends StatelessWidget {
  String notificationTitle;
  String notificationText;
  NotificationBox({required this.notificationText,required this.notificationTitle});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 20,right: 20,top: 10,bottom: 10),
      child: Card(
        elevation: 7,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15)
        ),
        child: Container(
          padding: EdgeInsets.only(top: 15),
          height: 145,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            gradient: LinearGradient(
              begin: Alignment.topCenter,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xcbde58ff).withValues(alpha: 0.03),
                  Color(0xcbf1c8fa).withValues(alpha: 0.1),
                  Color(0xcbffebff).withValues(alpha: 0.3),
                ]
            )
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.only(left : 20.0,right:20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("$notificationTitle Update ",style: GoogleFonts.poppins(fontSize: 18,fontWeight: FontWeight.w400,color: Colors.indigo.withValues(alpha: 0.7)),),
                    FaIcon(FontAwesomeIcons.bell,size: 18,color: Colors.indigo.withValues(alpha: 0.6),)
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.only(top: 5,left: 20,right: 20),
                  child: Text(notificationText,style: GoogleFonts.poppins(fontSize: 14,fontWeight: FontWeight.w400,color: Colors.indigo.withValues(alpha: 0.5)),maxLines: 4,textAlign: TextAlign.left,)),
              Padding(
                padding: EdgeInsets.only(top: 10),
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        margin: EdgeInsets.only(left: 15,right: 10),
                        height: 40,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                Colors.indigo.withValues(alpha: 0.6),
                                Colors.indigo.withValues(alpha: 0.4),
                                Colors.indigo.withValues(alpha: 0.5),
                              ]
                          )
                        ),
                        child: Padding(
                          padding: EdgeInsets.only(left: 10,right: 10),
                          child: Row(
                            children: [
                              Padding(padding: EdgeInsets.only(right: 5),child: FaIcon(FontAwesomeIcons.circleInfo,color: Colors.white.withValues(alpha: 0.8),size: 16,)),
                              Text("swipe to dismiss",style: GoogleFonts.poppins(fontSize: 13,fontWeight: FontWeight.w400,color: Colors.white.withValues(alpha: 1)),),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Container(
                        margin: EdgeInsets.only(left: 15,right: 15),
                        height: 40,
                        width: double.infinity,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  Colors.deepPurple,
                                  Colors.deepPurple.withValues(alpha: 0.6),
                                  Colors.deepPurple.withValues(alpha: 0.3),
                                ]
                            )
                        ),
                        child: Center(child: Text("Take Action",style: GoogleFonts.poppins(fontSize: 13,fontWeight: FontWeight.w500,color: Colors.white.withValues(alpha: 1)),)),
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
