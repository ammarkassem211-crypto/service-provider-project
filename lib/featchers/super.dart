
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:service_provider/core/const/appcolors.dart';
import 'package:service_provider/featchers/entities/presentation_layer/screens/entities.dart';
import 'package:service_provider/featchers/home/presentation_layer/screens/homeScreen.dart';
import 'package:service_provider/featchers/offers/presentation_layer/screens/offers.dart';
import 'package:service_provider/featchers/provider/presentation_layer/screens/providerScreen.dart';
import 'package:service_provider/featchers/setting/presentation_layer/screens/setting.dart';

class SuperScreen extends StatefulWidget {
  const SuperScreen({super.key});

  @override
  State<SuperScreen> createState() => _SuperScreenState();
}

class _SuperScreenState extends State<SuperScreen> {
   int index = 0;

  final items = <Widget>[
    SvgPicture.asset("asset/icons/Property 1=home (1).svg", color: Colors.white ,width: 26,height: 28, ),
    SvgPicture.asset("asset/icons/Property 1=badge-percent 1.svg", color: Colors.white , width: 26 , height: 28,),
    SvgPicture.asset("asset/icons/Property 1=customer-care (1).svg", color: Colors.white, width: 26 , height: 28,),
    SvgPicture.asset("asset/icons/Property 1=government-flag.svg", color: Colors.white , width: 26 , height: 28,),
    SvgPicture.asset("asset/icons/Property 1=settings (1).svg", color: Colors.white , width: 26 , height: 28,),
  ];

  final screens = [
    Homescreen(),
    OffersScreen(),
    ServiceProvidersScreen(),
    Entities(),
    Setting()
  ];
  final List<String> _labels = ["Home".tr, "Offers".tr, "Providers".tr,"entities".tr,"Settings".tr];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Scaffold(
        extendBody: true,
        body: screens[index],
        bottomNavigationBar: Stack(
        alignment: Alignment.bottomCenter,
        children: [
         
          CurvedNavigationBar(
            index: index,
            height: 75.0,
            items: items,
            color: AppColors.darkGreen,
            buttonBackgroundColor: AppColors.primaryOrange,
            backgroundColor: Colors.transparent,
            // height: 60,
            animationCurve: Curves.easeInOut,
            animationDuration: Duration(milliseconds: 400),
            onTap: (value) {
              setState(() {
                index = value;
              });
            },
          ),

          Padding(
            padding: const EdgeInsets.only(bottom: 10), 
           
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: List.generate(_labels.length, (value) {
                return Expanded(
                  child: Container(
                    alignment: Alignment.bottomCenter,

                    child: Text(
                      index == value ? _labels[value] : "", 
                    
                      style: TextStyle(
                        color:AppColors.primaryOrange,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
        ],
      ),
      )
    );
  }
}