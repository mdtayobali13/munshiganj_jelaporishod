import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/helpers.dart';

class AdminList extends StatelessWidget {
  const AdminList({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: () => Get.back(), icon: const Icon(Icons.arrow_back_ios)),
        title: const Text('অ্যাডমিন লিস্ট'),
        centerTitle: true,
        actions: [
          Helpers.TopRightButton(title:   "Add Admin",onClick: (){
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
              content: Text("Added admin"),
            ));
          }),
          const Text(' ')
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(
            left: 5,
            right: 5,
          ),
          child: ListView.builder(
              itemCount: 3,
              scrollDirection: Axis.vertical,
              physics: const ClampingScrollPhysics(),
              shrinkWrap: true,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.all(
                    5,
                  ),
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xffD4D5D6).withValues(alpha: 0.7),
                          spreadRadius: 0,
                          blurStyle: BlurStyle.outer,
                          blurRadius: 20,
                          offset: const Offset(0, 0),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        const Row(
                          children: [
                            Text(
                              'Name: ',
                              style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold),
                            ),
                            Text(
                              'জনাব তারেকুল ইসলাম',
                              style: TextStyle(fontSize: 14, fontFamily: 'muli', fontWeight: FontWeight.w300, color: Colors.black38),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8,),
                        const Row(
                          children: [
                            Text(
                              'Email: ',
                              style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold),
                            ),
                            Text(
                              'tariqulislam@gmail.com',
                              style: TextStyle(fontSize: 14, fontFamily: 'muli', fontWeight: FontWeight.w300, color: Colors.black38),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8,),
                        const Row(
                          children: [
                            Text(
                              'Number: ',
                              style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold),
                            ),
                            Text(
                              '01720473211',
                              style: TextStyle(fontSize: 14, fontFamily: 'muli', fontWeight: FontWeight.w300, color: Colors.black38),
                            ),
                          ],
                        ),
                        SizedBox(height: 8,),
                        Row(
                          children: [
                            const Text(
                              'Status: ',
                              style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold),
                            ),
                            Container(
                              alignment: Alignment.center,
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(5),
                                  gradient: const LinearGradient(
                                    begin: Alignment.topRight,
                                    end: Alignment.bottomLeft,
                                    colors: [
                                      Color(0xffcc2b5e),
                                      Color(0xff753a88),
                                    ],
                                  ),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(0xffD4D5D6).withValues(alpha: 0.7),
                                    spreadRadius: 0,
                                    blurStyle: BlurStyle.outer,
                                    blurRadius: 20,
                                    offset: const Offset(0, 0),
                                  ),
                                ],
                              ),
                              child: const Text(
                                'Active',
                                style: TextStyle(fontSize: 14, fontFamily: 'muli', fontWeight: FontWeight.w500, color: Colors.white),
                              ),
                            )
                          ],
                        ),
                        const SizedBox(height: 8,),
                        Row(
                          children: [
                            const Text(
                              'Action: ',
                              style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold),
                            ),
                            Container(
                              padding: const EdgeInsets.only(left: 8,right: 8,bottom: 4,top: 4),
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                    begin: Alignment.topRight,
                                    end: Alignment.bottomLeft,
                                    colors: [
                                      Color(0xffde6262),
                                      Color(0xffffb88c),
                                    ],
                                  ),
                                borderRadius: BorderRadius.circular(5),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(0xffD4D5D6).withValues(alpha: 0.7),
                                    spreadRadius: 0,
                                    blurStyle: BlurStyle.outer,
                                    blurRadius: 20,
                                    offset: const Offset(0, 0),
                                  ),
                                ],
                              ),
                              child: const Text(
                                'Self',
                                style: TextStyle(fontSize: 16, fontFamily: 'muli', fontWeight: FontWeight.w500, color: Colors.white),
                              ),
                            )
                          ],
                        ),
                      ]

                    ),
                  ),
                );
              }),
        ),
      ),
    );
  }
}
