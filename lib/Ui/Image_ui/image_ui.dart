import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ImageUi extends StatelessWidget{
  const ImageUi({super.key});

  @override
  Widget build(BuildContext context) {

    final double width = MediaQuery.sizeOf(context).width;
    final double height = MediaQuery.sizeOf(context).height;

    return Container(
      width: width*0.9,
      height: height*0.19,
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(20),
      ), child: Center(
        child: Image.asset('lib/assets/imgaes/sunrain.png',
        height: double.infinity,
        width: double.infinity,
        fit: BoxFit.cover,
            ),
      ),
    );
  }
}