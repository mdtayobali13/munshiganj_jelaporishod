
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:market_app/app/modules/market_rent/controllers/market_rent_controller.dart';

class FilterDrawer extends StatelessWidget {
  const FilterDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(MarketRentController());
    return Drawer(

      child: ListView(
        padding: EdgeInsets.zero,
        shrinkWrap: true,
        children: <Widget>[
          const DrawerHeader(
            decoration: BoxDecoration(
              color: Colors.blue,
            ),
            child: Text(
              'Filters',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
              ),
            ),
          ),
          const SizedBox(
            height: 20,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Month *", style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
              Container(
                height: 40,
                alignment: Alignment.centerLeft,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(5),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton2<String>(
                    isExpanded: true,
                    hint: Text(
                      'Select one',
                      style: TextStyle(
                        fontSize: 10,
                        color: Theme.of(context).hintColor,
                      ),
                    ),
                    items: controller.months
                        .map((String item) => DropdownItem<String>(
                              value: item,
                              child: Text(
                                item,
                                style: const TextStyle(
                                  fontSize: 14,
                                ),
                              ),
                            ))
                        .toList(),
                    // REPLACED `value` WITH `valueListenable`
                    valueListenable: ValueNotifier<String?>(
                      controller.selectMonth.value == "" ? null : controller.selectMonth.value,
                    ),

                    onChanged: (String? value) {
                      controller.selectMonth.value = value.toString();
                      print(
                        controller.selectMonth.value,
                      );
                    },

                    dropdownStyleData: DropdownStyleData(
                      padding: const EdgeInsets.only(left: 14, right: 14),
                      decoration: const BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(14)),
                        color: Colors.white,
                      ),
                      elevation: 8,
                      direction: DropdownDirection.left,
                      scrollPadding: null,
                      maxHeight: Get.height * 0.40,
                      width: Get.width * 0.95,
                      offset: const Offset(0, 0),
                    ),
                    iconStyleData: const IconStyleData(
                      icon: Icon(Icons.arrow_drop_down),
                      iconSize: 40,
                      iconDisabledColor: Colors.red,
                    ),
                    buttonStyleData: ButtonStyleData(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5),
                        border: Border.all(
                          color: Colors.red,
                        ),
                        color: Colors.white,
                        // boxShadow: [Helpers.customBoxShadow()]
                      ),
                      elevation: 20,
                      padding: const EdgeInsets.only(left: 8, right: 8),
                    ),
                  ),
                ),
              ),

            ],
          ),
          const SizedBox(
            height: 10,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Year *", style: TextStyle(fontSize: 16, fontFamily: 'HindSiliguri', fontWeight: FontWeight.bold)),
              Container(
                height: 40,
                alignment: Alignment.centerLeft,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(5),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton2<String>(
                    isExpanded: true,
                    hint: Text(
                      'Select one',
                      style: TextStyle(
                        fontSize: 10,
                        color: Theme.of(context).hintColor,
                      ),
                    ),
                    items: controller.yearList
                        .map((String item) => DropdownItem<String>(
                              value: item,
                              child: Text(
                                item,
                                style: const TextStyle(
                                  fontSize: 14,
                                ),
                              ),
                            ))
                        .toList(),
                    valueListenable: ValueNotifier<String?>(
                      controller.selectYear.value == "" ? null : controller.selectYear.value,
                    ),

                    onChanged: (String? value) {
                      controller.selectYear.value = value.toString();
                      print(
                        controller.selectYear.value,
                      );
                    },


                    dropdownStyleData: DropdownStyleData(
                      padding: const EdgeInsets.only(left: 14, right: 14),
                      decoration: const BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(14)),
                        color: Colors.white,
                      ),
                      elevation: 8,
                      direction: DropdownDirection.left,
                      scrollPadding: null,
                      maxHeight: Get.height * 0.40,
                      width: Get.width * 0.95,
                      offset: const Offset(0, 0),
                    ),
                    iconStyleData: const IconStyleData(
                      icon: Icon(Icons.arrow_drop_down),
                      iconSize: 40,
                      iconDisabledColor: Colors.red,
                    ),
                    buttonStyleData: ButtonStyleData(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5),
                        border: Border.all(
                          color: Colors.red,
                        ),
                        color: Colors.white,
                        // boxShadow: [Helpers.customBoxShadow()]
                      ),
                      elevation: 20,
                      padding: const EdgeInsets.only(left: 8, right: 8),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(
            height: 20,
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              InkWell(
                onTap: () {
                  controller.filterMarketRent(status: controller.selectStatus.value, month: controller.selectMonth.value, year: controller.selectYear.value);
                },
                child: Container(
                  alignment: Alignment.center,
                  height: Get.height * 0.06259,
                  width: Get.width * 0.4032,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFFFC3434),
                        Color(0xFFC81E26),
                      ],
                    ),
                  ),
                  child: const Text(
                    'Search',
                    style: TextStyle(fontWeight: FontWeight.w300, fontSize: 14, color: Colors.white, shadows: [
                      Shadow(
                        offset: Offset(0.1, 0.4),
                        blurRadius: 0.5,
                        color: Colors.white,
                      )
                    ]),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              InkWell(
                onTap: (){
                  controller.clearFilter();
                },
                child: Container(
                  alignment: Alignment.center,
                  height: Get.height * 0.06259,
                  width: Get.width * 0.4032,
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), border: Border.all(color: Colors.redAccent)),
                  child: const Text(
                    'Clear',
                    style: TextStyle(fontWeight: FontWeight.w300, fontSize: 14, color: Colors.white, shadows: [
                      Shadow(
                        offset: Offset(0.1, 0.4),
                        blurRadius: 0.5,
                        color: Colors.white,
                      )
                    ]),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
