import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:readmore/readmore.dart';
import 'package:badges/badges.dart' as bd;

class Home1 extends StatefulWidget {
  const Home1({super.key});

  @override
  State<Home1> createState() => _Home1State();
}

class _Home1State extends State<Home1> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        actions: [
          bd.Badge(
            position: bd.BadgePosition.topEnd(top: -10, end: -12),
            badgeAnimation: bd.BadgeAnimation.fade(
              animationDuration: Duration(seconds: 3),
            ),
            badgeStyle: bd.BadgeStyle(badgeColor: Colors.teal),
            badgeContent: Text('4'),
            child: Icon(Icons.shopping_cart_checkout),
          ),

          SizedBox(width: 20),
        ],
      ),
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Icon(Icons.home),
            // Icon(CupertinoIcons.home),
            // FaIcon(FontAwesomeIcons.searchengin),
            // FaIcon(FontAwesomeIcons.angleDown),
            // ReadMoreText(
            //   "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.",
            //   trimMode: TrimMode.Line,
            //   trimLines: 2,
            //   trimCollapsedText: 'Show all',
            //   trimExpandedText: 'show lessss',
            //   colorClickableText: Colors.pink,

            //   //moreStyle: TextStyle(color: Colors.yellow),
            //   style: TextStyle(fontSize: 15),
            // ),
            // Center(
            //   child: bd.Badge(
            //     position: bd.BadgePosition.topEnd(top: -10, end: -12),
            //     badgeContent: Text('1'),
            //     badgeAnimation: bd.BadgeAnimation.fade(
            //       animationDuration: Duration(seconds: 3),
            //     ),
            //     child: Icon(Icons.settings),
            //   ),
            // ),

            // Center(
            //   child: bd.Badge(
            //     badgeContent: Text('2'),
            //     badgeAnimation: bd.BadgeAnimation.fade(
            //       animationDuration: Duration(seconds: 32),
            //     ),
            //     child: Icon(Icons.add_shopping_cart_outlined),
            //   ),
            // ),

            // SizedBox(height: 20),
            // AnimatedTextKit(
            //   //  totalRepeatCount: 10,
            //   animatedTexts: [
            //     RotateAnimatedText(
            //       'Junaid khattak',
            //       textStyle: TextStyle(fontSize: 15),
            //     ),
            //     RotateAnimatedText(
            //       'From Nowhshera',
            //       textStyle: TextStyle(fontSize: 15),
            //     ),
            //   ],
            // ),

            //pin code
            Center(
              child: MaterialPinField(
                length: 6,
                onCompleted: (pin) => print("Pin: $pin"),
                onChanged: (value) => print("Value $value"),
                theme: MaterialPinTheme(
                  shape: MaterialPinShape.outlined,
                  cellSize: Size(40, 50),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
