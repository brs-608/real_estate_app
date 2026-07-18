import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';



class MessageTile extends StatelessWidget {
  // const MessageTile({super.key});
  String senderName;
  String lastMessage;
  String theDayItSent;
  MessageTile({required this.lastMessage,required this.senderName,required this.theDayItSent});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 12,right: 12,top: 10),
      child: SizedBox(
        height: 90,
          width: double.infinity,
          child: Card(
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10)
            ),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                gradient: LinearGradient(
                    colors: [
                      Colors.grey.withValues(alpha: 0.11),
                      Colors.blueGrey.withValues(alpha: 0.08),
                      Colors.blueGrey.withValues(alpha: 0.04),
                    ]
                )
              ),
              child: Padding(
                padding: EdgeInsets.only(left: 10,right: 10),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      backgroundColor: Colors.deepPurple,
                      radius: 24,
                    ),
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(left: 7,right: 5),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: EdgeInsets.only(bottom: 1),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(senderName,style: GoogleFonts.poppins(color: Colors.black,fontWeight: FontWeight.w400,fontSize: 14),maxLines: 1,),
                                  Text(theDayItSent,style: GoogleFonts.poppins(color: Colors.black,fontWeight: FontWeight.w400,fontSize: 12),),
                                ],
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(top: 1),
                                child: Text(lastMessage,style: GoogleFonts.poppins(color: Colors.black,fontWeight: FontWeight.w400,fontSize: 10,),maxLines: 1,))
                          ],
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
          )
      ),
    );
  }
}
