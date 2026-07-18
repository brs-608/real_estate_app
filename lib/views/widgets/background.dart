import 'dart:ui';

import 'package:flutter/material.dart';

class Background extends StatelessWidget {
  const Background({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [

        Positioned(
          left: -30,
          top: -5,
          child: Container(
            height: 200,
            width: 200,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
             gradient: RadialGradient(
                 colors: [
                   Color(0xffe634f4).withValues(alpha: 0.21),
                   Color(0xffe3b0e6).withValues(alpha: 0.12),
                 ]
             )
            ),
          ),
        ),
        ClipRRect(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaY: 20,sigmaX: 20),
            child: SizedBox(width: double.infinity,height: double.infinity,),
          ),
        ),
      ],
    );
  }
}
