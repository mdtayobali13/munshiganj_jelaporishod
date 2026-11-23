import 'package:flutter/material.dart';

class customTextField extends StatelessWidget {
  const customTextField({
    super.key,
    this.textInputType = TextInputType.text,
    required this.hintText,
    required this.textController,
    this.textInputAction = TextInputAction.next,
    this.onchange,
    this.label2Text = "*",
    this.label1Text = "",
  });

  final String hintText;
  final String label1Text;
  final String label2Text;
  final TextEditingController textController;
  final TextInputType textInputType;
  final TextInputAction textInputAction;
  final Function(String)? onchange;

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            text: "$label1Text ",
            style: const TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', color: Colors.black, fontWeight: FontWeight.bold),
            children: <TextSpan>[
              TextSpan(
                text: label2Text,
                style: const TextStyle(fontFamily: 'HindSiliguri', fontSize: 16,
                    fontWeight: FontWeight.w300, color: Colors.red),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10,),
        Container(
          height: 45,
          alignment: Alignment.center,
          decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(5),
              border: Border.all(
                color: const Color(0xffBDBDBD),
              )),
          child: TextField(
            controller: textController,
            keyboardType: textInputType,
            textInputAction: textInputAction,
            onChanged: onchange,
            style: const TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold),
            decoration: InputDecoration(
              contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
              border: const OutlineInputBorder(borderSide: BorderSide.none),
              hintText: hintText,
              hintStyle: TextStyle(fontFamily: 'HindSiliguri', color: Colors.grey.shade400, fontSize: 16),
            ),
          ),
        ),
      ],
    );
  }
}
