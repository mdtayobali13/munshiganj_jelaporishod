import 'package:flutter/material.dart';

class RoundedButtonWidget extends StatelessWidget {
  final String buttonText;
  final double width;
  final double height;
  final VoidCallback onPressed;
  final Color bgColors;
  final Color border;
  final Color txtColor;

  const RoundedButtonWidget({
    super.key,
    required this.buttonText,
    required this.width,
    this.bgColors = Colors.white,
    this.border = Colors.white,
    this.txtColor = Colors.white,
    this.height = 50.0,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
    //  margin: const EdgeInsets.only(left: 3,right: 3),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(6),
        //border: Border.all(color:border),
        color: bgColors,
        // boxShadow: [
        //   BoxShadow(
        //       color: Colors.black26, offset: Offset(0, 4), blurRadius: 5.0)
        // ],
        // gradient: LinearGradient(
        //   begin: Alignment.topLeft,
        //   end: Alignment.bottomRight,
        //   stops: [0.0, 1.0],
        //   colors: [
        //     Colors.deepPurple.shade400,
        //     Colors.deepPurple.shade200,
        //   ],
        // ),
        // color: Colors.deepPurple.shade300,
        //borderRadius: BorderRadius.circular(20),
      ),
      child: ElevatedButton(
        style: ButtonStyle(
          shape: WidgetStateProperty.all<RoundedRectangleBorder>(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(6.0),
            ),
          ),
          // minimumSize: MaterialStateProperty.all(Size(width, MediaQuery.of(context).size.height* 0.05296)),
          minimumSize: WidgetStateProperty.all(Size(width, height)),
          backgroundColor: WidgetStateProperty.all(Colors.transparent),
          shadowColor: WidgetStateProperty.all(Colors.transparent),
        ),
        onPressed: onPressed,
        child: Text(
          buttonText,
          style: TextStyle(
              fontSize: MediaQuery.textScalerOf(context).scale(18),
              // fontWeight: FontWeight.w700,
              color: txtColor,
              fontFamily: 'HindSiliguri'),
        ),
      ),
    );
  }
}
