import 'package:burmic_real_state/views/home/home.dart';
import 'package:burmic_real_state/views/widgets/NotificationBox.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';


class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Row(
              children: [
                IconButton(onPressed: (){Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Home()));}, icon: Icon(Icons.arrow_back)),
                Text("Notification Screen",style: GoogleFonts.poppins(color: Colors.black,fontWeight: FontWeight.w400,fontSize: 20),),
                Expanded(
                  child: Container(
                    alignment: Alignment.centerRight,
                      child: Padding(padding : EdgeInsets.only(right: 10),child: FaIcon(FontAwesomeIcons.bell,size: 21,))),
                ),
              ],
            ),
            NotificationBox(notificationText: "Broker has accepted your counter offer ! Now it's your turn.", notificationTitle: "Deal Status")
          ],

        ),
      ),
    );
  }
}
