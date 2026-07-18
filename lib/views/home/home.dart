import 'package:burmic_real_state/views/home/favourites_screen.dart';
import 'package:burmic_real_state/views/home/home_screen.dart';
import 'package:burmic_real_state/views/home/map_screen.dart';
import 'package:burmic_real_state/views/home/message_screen.dart';
import 'package:burmic_real_state/views/home/profile_screen.dart';
import 'package:burmic_real_state/views/widgets/bottom_navigation_bar.dart';
import 'package:flutter/material.dart';


PageController controller = PageController(
    initialPage: 0
);

class Home extends StatefulWidget {
  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int activeIndex = 0;
  List<Widget> pages = [
        HomeScreen(),
        FavouritesScreen(),
        MapScreen(),
        MessageScreen(),
        ProfileScreen()

      ];
  // const Home({super.key});
  // Widget pageView(){
  //   return PageView(
  //     allowImplicitScrolling: false,
  //     onPageChanged: (val){
  //       activeIndex = val;
  //       setState(() {
  //
  //       });
  //     },
  //     controller: controller,
  //     children: [
  //       HomeScreen(),
  //       FavouritesScreen(),
  //       MapScreen(),
  //       MessageScreen(),
  //       ProfileScreen()
  //
  //     ],
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
        bottomNavigationBar: MeraBNB(
          onTap: (index){
            activeIndex = index;
            setState(() {

            });
          },
          curIndex: activeIndex
      ),
        body: pages[activeIndex],
    );
  }
}
