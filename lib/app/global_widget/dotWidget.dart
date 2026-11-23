import 'package:flutter/material.dart';

class DotWidget extends StatelessWidget {
  const DotWidget({
    super.key,
  });
  @override
  Widget build(BuildContext context) {
    int count =  (MediaQuery.of(context).size.width * 0.125).toInt();
    return Row(
      children: List.generate(count, (index) {
        return Padding(
          padding: const EdgeInsets.only(left: 6.0),
          child: Container(height: 1, width: 1, color: Colors.grey.shade500),
        );
      }),
    );
  }
}

class DotWidget2 extends StatelessWidget {
  const DotWidget2({
    super.key,
  });
  @override
  Widget build(BuildContext context) {
     int count =  (MediaQuery.of(context).size.width * 0.138888).toInt();
    return Row(
      children: List.generate(count, (index) {
        return Padding(
          padding: const EdgeInsets.only(left: 2.0,top: 6,bottom: 6),
          child: Container(height: 1, width: 1, color: Colors.grey.shade500),
        );
      }),
    );
  }
}
