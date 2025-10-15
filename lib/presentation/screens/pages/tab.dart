import 'package:flutter/material.dart';
import 'package:revbankapp/presentation/screens/pages/history.dart';
import 'package:revbankapp/presentation/screens/pages/profile.dart';
import 'package:revbankapp/presentation/screens/pages/tabscreen_provider.dart';
import 'package:provider/provider.dart';
import 'package:revbankapp/presentation/widget/tab_bottom_nav.dart';

import 'homepage.dart';

class TabScreen extends StatefulWidget {
  const TabScreen({super.key});

  @override
  State<TabScreen> createState() => _TabScreenState();

}

class _TabScreenState extends State<TabScreen> {
  

  List<Widget> pageList = [
    const HomeScreen(),
    const HistoryScreen(),
    const ProfileScreen(),
 
     
  ];

 
  @override
  Widget build(BuildContext context) {
    return Consumer<TabScreenNotifier>(builder: ((context, value, child) {
      return Scaffold(
        extendBody: false,
        //extendBodyBehindAppBar: true,
          body: pageList[value.cpageIndex],
         

          
        bottomNavigationBar: const TabBottomNav(),
      );
    }));
  }
}