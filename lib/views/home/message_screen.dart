import 'package:burmic_real_state/views/widgets/MessageTile.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';

class MessageScreen extends StatelessWidget {
  const MessageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.only(left: 20,top: 15,bottom: 20),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Icon(Icons.chat,color: Colors.black,size: 25,),
                  Container(
                    // alignment: Alignment.topLeft,
                    padding: EdgeInsets.only(left: 5,),
                    child: Text("Your Chats",style: GoogleFonts.poppins(color: Colors.black,fontWeight: FontWeight.w400,fontSize: 22),),
                  ),

                ],
              ),
            ),
            Padding(
                padding: EdgeInsets.only(left: 15,right: 15),
              child: SizedBox(
                height: 50,
                child: Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(7)),
                  child: Container(
                    // alignment: Alignment.center,
                    padding: EdgeInsets.only(left: 15,right: 15),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(7),
                      gradient: LinearGradient(
                        begin: Alignment.centerRight,
                          end: Alignment.centerLeft,
                          colors: [
                            Colors.black.withValues(alpha: 0.08),
                            Colors.black.withValues(alpha: 0.04),
                            Colors.black.withValues(alpha: 0.02),
                          ]
                      )
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            style: GoogleFonts.poppins(color: Colors.black,fontSize: 13),
                            cursorColor: Colors.black,
                            cursorWidth: 1,
                            decoration: InputDecoration(
                              hint: Text("Search",style: GoogleFonts.poppins(color: Colors.black.withValues(alpha: 0.4),fontSize: 13,),),
                              border: InputBorder.none,
                              focusedBorder: InputBorder.none,
                              focusedErrorBorder: InputBorder.none,
                              enabledBorder: InputBorder.none,
                              disabledBorder: InputBorder.none,
                              errorBorder: InputBorder.none,
                            ),
                          ),
                        ),
                        FaIcon(FontAwesomeIcons.magnifyingGlass,size: 15,color: Colors.black.withValues(alpha: 0.4),)
                      ],
                    ),
                  ),
                ),
              ),
            ),
            MessageTile(lastMessage: "Han ustad makaan khali hogya hai ... ana hai to btaow", senderName: "Makan Wala", theDayItSent: "26-Apr-26"),
            MessageTile(lastMessage: "Han ustad makaan khali hogya hai ... ana hai to btaow", senderName: "Makan Wala", theDayItSent: "26-Apr-26"),
            MessageTile(lastMessage: "Han ustad makaan khali hogya hai ... ana hai to btaow", senderName: "Makan Wala", theDayItSent: "26-Apr-26"),
            MessageTile(lastMessage: "Han ustad makaan khali hogya hai ... ana hai to btaow", senderName: "Makan Wala", theDayItSent: "26-Apr-26"),
            MessageTile(lastMessage: "Han ustad makaan khali hogya hai ... ana hai to btaow", senderName: "Makan Wala", theDayItSent: "26-Apr-26"),
            MessageTile(lastMessage: "Han ustad makaan khali hogya hai ... ana hai to btaow", senderName: "Makan Wala", theDayItSent: "26-Apr-26"),
          ],
        ),
      ),
    );
  }
}
