import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:Text('Home Screen'),
        centerTitle: true,
      ),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
             IconButton(
              onPressed: (){}, 
              icon: Icon(Icons.arrow_back),
              color: Colors.red,
              ),
            SizedBox(width:20),
           SvgPicture.asset(
      'assets/images/oriamo.svg',
      width: 24,
      height: 24,
      colorFilter: ColorFilter.mode(
    Colors.red,       
    BlendMode.srcIn,    
  ),
    ),
          ],
          ),
        ),
    );
  }

}