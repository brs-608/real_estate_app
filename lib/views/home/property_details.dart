import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';

import '../widgets/home_info.dart';

class PropertyDetails extends StatefulWidget {
  @override
  State<PropertyDetails> createState() => _PropertyDetailsState();
}

class _PropertyDetailsState extends State<PropertyDetails> {
  // const PropertyDetails({super.key});
  List<String> pictures = [
    "assets/property.jpg",
    "assets/property1.jpg",
    "assets/property2.jpeg"
  ];
  late String isSelected = pictures[0];
  @override
  Widget build(BuildContext context) {

    // print(pictures[0] == isSelected);
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 0),
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.only(top: 15,left: 10,right: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          InkWell(
                            borderRadius : BorderRadius.circular(100),
                            onTap: (){
                              Navigator.pop(context);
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
                              child: Text("Property Details",style: GoogleFonts.poppins(color: Colors.black,fontWeight: FontWeight.w600,fontSize: 18),)),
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
                        child: FaIcon(FontAwesomeIcons.solidBookmark,color: Colors.black.withValues(alpha: 0.6),size: 16,),
                      )
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(top: 10,right: 10,left: 10),
                  child: SizedBox(
                    width: double.infinity,
                    height: 270,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset(isSelected,scale: 1,fit: BoxFit.fill,),
                    ),
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(top: 10),
                  height: 60,
                  width: double.infinity,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                      itemCount: pictures.length,
                      itemBuilder: (context,pic){
                        return GestureDetector(
                          onTap: (){
                            setState(() {
                              isSelected = pictures[pic];
                              // print(isSelected);
                            });
                          },
                          child: Container(
                            margin: EdgeInsets.only(left: 10,right: 5,),
                            height: 50,
                            width: 80,
                            decoration: isSelected == pictures[pic]?BoxDecoration(
                              border: Border.all(
                                  color: Colors.deepPurpleAccent,
                                  width: 3,
                                  style: BorderStyle.solid
                              ),
                              borderRadius: BorderRadius.circular(8),
                            ):null,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(5),
                              child: Image.asset(pictures[pic],scale: 1,fit: BoxFit.fill,),),
                          ),
                        );
                      }
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(left: 10,top: 10),
                  alignment: Alignment.topLeft,
                    child: Text("\$9,000",style: GoogleFonts.poppins(color: Colors.deepPurple,fontSize: 24,fontWeight: FontWeight.w600),maxLines: 2,)),
                Padding(
                  padding: EdgeInsets.only(left: 10,top: 5),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.location_on_outlined,size: 18,color: Colors.black45,),
                      Text("DHA Karachi, Phase 6",style: GoogleFonts.poppins(color: Colors.black45,fontSize: 12,fontWeight: FontWeight.w500),)
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(left: 10,right: 10,top: 15),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      HomeInfo(howMany: 5, what: "bd", usingInCard: false),
                      HomeInfo(howMany: 3, what: "ba", usingInCard: false),
                      HomeInfo(howMany: 100, what: "sqft", usingInCard: false),
                    ],
                  ),
                ),
                Row(
                  children: [
                    Expanded(
                        child: Padding(
                          padding: EdgeInsets.only(top: 20,left: 10,right: 5),
                          child: SizedBox(
                            height: 40,
                            width: double.infinity,
                            child: ElevatedButton(
                              style: ButtonStyle(
                                backgroundColor: WidgetStateProperty.all<Color>(
                                  Colors.deepPurpleAccent
                                ),
                                shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                                  RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(30)
                                  )
                                )
                              ),
                                onPressed: (){},
                                child: Text("Schedule a Tour",style: GoogleFonts.poppins(color: Colors.white,fontSize: 12,fontWeight: FontWeight.w500),)),
                          ),
                        )
                    ),
                    Expanded(
                        child: Padding(
                          padding: EdgeInsets.only(top: 20,left: 5,right: 10),
                          child: SizedBox(
                            height: 40,
                            width: double.infinity,
                            child: ElevatedButton(
                              style: ButtonStyle(
                                backgroundColor: WidgetStateProperty.all<Color>(
                                  Color(0xffcabbff)
                                ),
                                shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                                  RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(30)
                                  )
                                )
                              ),
                                onPressed: (){},
                                child: Text("Contact",style: GoogleFonts.poppins(color: Colors.black,fontSize: 12,fontWeight: FontWeight.w500),)),
                          ),
                        )
                    ),
                  ],
                ),
                DefaultTabController(
                    length: 4,
                    child: Column(
                      children: [
                        TabBar(
                          splashBorderRadius: BorderRadius.circular(30),
                          isScrollable: true,
                          tabAlignment: TabAlignment.center,
                          labelPadding: EdgeInsets.only(right: 17,left: 17),
                          dividerColor: Colors.transparent,
                          indicatorSize: TabBarIndicatorSize.label,
                          padding: EdgeInsets.only(top: 20),
                          indicatorPadding: EdgeInsets.only(top: 20,),

                          tabs: [
                            Text("Overview",style: GoogleFonts.poppins(color: Colors.black,fontWeight: FontWeight.w400,fontSize: 16),),
                            Text("Amenities",style: GoogleFonts.poppins(color: Colors.black,fontWeight: FontWeight.w400,fontSize: 16),),
                            Text("Location",style: GoogleFonts.poppins(color: Colors.black,fontWeight: FontWeight.w400,fontSize: 16),),
                            Text("Policies",style: GoogleFonts.poppins(color: Colors.black,fontWeight: FontWeight.w400,fontSize: 16),),
                          ],
                        ),
                        SizedBox(
                          height: 300,
                          child: TabBarView(
                              children: [
                                Padding(
                                  padding:EdgeInsets.only(left: 10,right: 10,top: 10,bottom: 20),
                                  child: Card(
                                    elevation: 5,
                                    shape: RoundedRectangleBorder(
                                      side: BorderSide(
                                        color: Colors.black.withValues(alpha: 0.1),
                                        width: 1
                                      ),
                                      borderRadius: BorderRadius.circular(10)
                                    ),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding: EdgeInsets.only(left: 10,right: 10,top: 20,bottom: 5),
                                            child: Text("Property Description",style: GoogleFonts.poppins(color: Colors.black,fontSize: 17,fontWeight: FontWeight.w500),)),
                                        Padding(
                                            padding: EdgeInsets.only(left: 10,right: 10),
                                            child: Text("yeh ek bhoaht behtreen ghar hai , is ghar main bohat saare kamre hain to tum in kamroon bohat kuch kars sakte ho ...... you know what I am saying ... ? tum is ghar main bohat saari bachiyan shachiyan  ko bula sakte hoo aur tafriih kar sakte ho , isliye buy this fucking house dude !",style: GoogleFonts.poppins(color: Colors.black,fontSize: 12,fontWeight: FontWeight.w500,),textAlign: TextAlign.left,)),
                                      ],
                                    ),
                                  ),
                                ),
                                Container(),
                                Container(),
                                Container(),
                              ]
                          ),
                        )
                      ],
                    )
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
