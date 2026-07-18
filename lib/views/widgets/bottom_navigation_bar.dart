import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:burmic_real_state/views/home/home.dart';

class MeraBNB extends StatelessWidget {
  int curIndex;
  void Function(int) onTap;
  MeraBNB({required this.onTap,required this.curIndex});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 25,left: 10,right: 10),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(30),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 4,sigmaY: 4),
          child: Container(
            height: 60,
            width: double.infinity,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                color: Colors.black.withValues(alpha: 0.1),
                border: Border.all(color: Colors.black.withValues(alpha: 0.03))
            ),
            child: Padding(
              padding: EdgeInsets.only(left: 10,right: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                      onTap: (){
                        // controller.animateToPage(0, duration:  Duration(microseconds: 100), curve: Curves.linear);
                        onTap(0);
                      },
                      child: _buildBNBItem(Icons.home_outlined, curIndex == 0,"Home",)
                  ),
                  GestureDetector(
                      onTap: (){
                        // controller.animateToPage(1, duration:  Duration(microseconds: 100), curve: Curves.linear);
                        onTap(1);
                      },
                      child: _buildBNBItem(Icons.favorite_outline, curIndex == 1,"Favourites",)),
                  GestureDetector(
                      onTap: (){
                        // controller.animateToPage(2, duration:  Duration(microseconds: 100), curve: Curves.linear);
                        onTap(2);
                      },
                      child: _buildBNBItem(Icons.location_on_outlined, curIndex == 2,"Map")),
                  GestureDetector(
                      onTap: (){
                        // controller.animateToPage(3, duration:  Duration(microseconds: 100), curve: Curves.linear);
                        onTap(3);
                      },
                      child: _buildBNBItem(Icons.messenger_outline, curIndex == 3,"Message",)),
                  GestureDetector(
                      onTap: (){
                        // controller.animateToPage(4, duration:  Duration(microseconds: 100), curve: Curves.linear);
                        onTap(4);
                      },
                      child: _buildBNBItem(Icons.person_2_outlined, curIndex == 4,"Profile")),
                ],
              ),
            ),
          ),
        ),
      ),
    );


}}

  Widget _buildBNBItem(IconData icon , bool isSelected,String label,){
    return Container(
      padding: isSelected?EdgeInsets.symmetric(horizontal: 20,vertical: 17):EdgeInsets.all(10),
      // margin: EdgeInsets.only(left: 1,right: 5),
      decoration: BoxDecoration(
          shape: isSelected?BoxShape.rectangle:BoxShape.circle,
          color: isSelected?Color(0xff8845fd):Colors.blueGrey.withValues(alpha: 0.1),
          border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
          borderRadius: isSelected?BorderRadius.circular(30):null
      ),
      child: isSelected?Text(label,style: GoogleFonts.poppins(color: Colors.white,fontSize: 10,fontWeight: FontWeight.w500),):Icon(icon,color: Colors.white,size: 18,),
    );
  }
