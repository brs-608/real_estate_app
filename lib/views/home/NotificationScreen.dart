import 'package:burmic_real_state/views/home/home.dart';
import 'package:burmic_real_state/views/widgets/NotificationBox.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';

class NotificationData{
  String notificationTitle;
  String notificationBody;
  int notificationId;
  NotificationData({required this.notificationId,required this.notificationTitle,required this.notificationBody});
}

class NotificationScreen extends StatefulWidget {
  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  // const NotificationScreen({super.key});
  final List<NotificationData> _notifications = [
    NotificationData(notificationId: 1, notificationBody: "Deal Status", notificationTitle: "hey buddy it's notification and it's big"),
    NotificationData(notificationId: 2, notificationBody: "Deal Status", notificationTitle: "hey buddy it's notification and it's big"),
    NotificationData(notificationId: 3, notificationBody: "Deal Status", notificationTitle: "hey buddy it's notification and it's big"),
  ];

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
            // NotificationBox(notificationText: "Broker has accepted your counter offer ! Now it's your turn.", notificationTitle: "Deal Status")
            Expanded(
              child: ListView.builder(
                itemCount: _notifications.length,
                  itemBuilder: (context,index){
                    final notification = _notifications[index];
                    return Dismissible(
                      key: Key(notification.notificationId.toString()),
                        direction: DismissDirection.horizontal,
                        confirmDismiss: (direction) async{
                          return true;
                        },
                        onDismissed: (direction){
                            setState(() {
                              _notifications.removeAt(index);
                            });
                        },
                        child: NotificationBox(notificationText: notification.notificationTitle, notificationTitle: notification.notificationBody));
                  }
              ),
            )
          ],

        ),
      ),
    );
  }
}

