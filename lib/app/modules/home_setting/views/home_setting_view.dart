import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:market_app/app/data/helpers.dart';

import '../../../data/models/contract_model.dart';
import '../../../global_widget/custom_textFeild.dart';
import '../controllers/home_setting_controller.dart';

class HomeSettingView extends GetView<HomeSettingController> {
  const HomeSettingView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:  Obx(()=> Text(controller.title.value.toString())),

        actions: [
          ElevatedButton(
            onPressed: () => addUserBottomSheet(controller),
            child: const Text("Add contract"),
          ),
        ],
      ),
      body: Obx(
        () => controller.isContractLoading.value
            ? const Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: DataTable(
                  headingRowColor: MaterialStateProperty.all(Colors.green[100]),
                  columnSpacing: 40,
                  decoration: const BoxDecoration(
                    border: Border(
                      right: BorderSide(
                        color: Colors.grey,
                        width: 0.5,
                      ),
                    ),
                  ),
                  columns: const [
                    DataColumn(label: Text('Designation')),
                    DataColumn(label: Text('Address')),
                    DataColumn(label: Text('Phone')),
                    DataColumn(label: Text('Email')),
                    DataColumn(label: Text('Status')),
                    DataColumn(label: Text('Action')),
                  ],
                  rows: controller.contracts.isEmpty
                      ? []
                      : controller.contracts
                          .map((team) => DataRow(
                                cells: [
                                  DataCell(
                                    Container(
                                      alignment: AlignmentDirectional.center,
                                      child: Text(
                                        team.designation.toString(),
                                        style: const TextStyle(fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                  ),
                                  DataCell(
                                    Container(
                                      alignment: AlignmentDirectional.center,
                                      child: Text(team.address.toString()),
                                    ),
                                  ),
                                  DataCell(
                                    Container(
                                      alignment: AlignmentDirectional.center,
                                      child: Text(team.phone.toString()),
                                    ),
                                  ),
                                  DataCell(
                                    Container(
                                      alignment: AlignmentDirectional.center,
                                      child: Text(team.email.toString()),
                                    ),
                                  ),
                                  DataCell(
                                    Container(
                                      alignment: AlignmentDirectional.center,
                                      child: Text(team.status == 1 ? "True" : "False"),
                                    ),
                                  ),
                                  DataCell(
                                    Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        IconButton(
                                          iconSize: 15,
                                          alignment: Alignment.center,
                                          padding: const EdgeInsets.all(0.0),
                                          onPressed: () => updateDesignation(context, controller, team),
                                          style: IconButton.styleFrom(backgroundColor: Colors.black12),
                                          icon: const Icon(
                                            Icons.edit_calendar,
                                            color: Color(0xff16e316),
                                          ),
                                        ),
                                        IconButton(
                                          iconSize: 15,
                                          alignment: Alignment.center,
                                          padding: const EdgeInsets.all(0.0),
                                          onPressed: () async {
                                            bool result = await showConfirmDialog(context);
                                            print(result);
                                            if(result){
                                              controller.deleteContract(team);
                                            }
                                          },
                                          style: IconButton.styleFrom(backgroundColor: Colors.redAccent),
                                          icon: const Icon(
                                            CupertinoIcons.delete,
                                            color: Colors.white54,
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                ],
                              ))
                          .toList(),
                ),
              ),
      ),
    );
  }

  Future<void> addUserBottomSheet(HomeSettingController controller) async {
    return Get.bottomSheet(
      StatefulBuilder(
        builder: (context, setState) {
          return Container(
            height: Get.height * 0.87,
            width: double.maxFinite,
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(topLeft: Radius.circular(10), topRight: Radius.circular(10)),
            ),
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: double.maxFinite,
                        height: 50,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(5),
                          gradient: const LinearGradient(
                            colors: [
                              Color(0xffC33764),
                              Color(0xff1D2671),
                            ],
                          ),
                          border: Border.all(
                            color: const Color(0xffBDBDBD),
                          ),
                        ),
                        child: const Text(
                          "Add Contact Form",
                          style: TextStyle(
                            fontSize: 20,
                            fontFamily: 'muli',
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      customTextField(
                        hintText: "Enter designation name",
                        textController: controller.designationController,
                        label1Text: "Designation :",
                      ),
                      customTextField(
                        hintText: "Enter Address",
                        textController: controller.addressController,
                        label1Text: "Address :",
                      ),
                      customTextField(
                        hintText: "Enter phone number",
                        textController: controller.phoneController,
                        label1Text: "Phone :",
                      ),
                      customTextField(
                        hintText: "Enter email address",
                        textController: controller.emailController,
                        label1Text: "Email :",
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      const Text("Status"),
                      Obx(() => Column(
                            children: [
                              RadioListTile<String>(
                                title: const Text("Yes"),
                                value: "Yes",
                                groupValue: controller.selectRadio.value,
                                onChanged: (String? value) {
                                  controller.selectRadio(value);
                                },
                              ),
                              RadioListTile<String>(
                                title: const Text("No"),
                                value: "No",
                                groupValue: controller.selectRadio.value,
                                onChanged: (String? value) {
                                  controller.selectRadio(value);
                                },
                              ),
                            ],
                          )),
                      Align(
                        alignment: Alignment.centerRight,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            backgroundColor: Colors.blueAccent,
                          ),
                          onPressed: () {
                            if (controller.phoneController.text.isEmpty ||
                                controller.addressController.text.isEmpty ||
                                controller.emailController.text.isEmpty ||
                                controller.designationController.text.isEmpty) {
                              Helpers.showMessage(title: "Error", message: "Every field must filled", duration: 2);
                              return;
                            }
                            controller.createContract();
                          },
                          child: const Text('Submit'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Future<void> updateDesignation(BuildContext context, HomeSettingController controller, ContractModel contractModel) {
    controller.designationController.text = contractModel.designation ?? "";
    controller.phoneController.text = contractModel.phone ?? "";
    controller.emailController.text = contractModel.email ?? "";
    controller.addressController.text = contractModel.address ?? "";
    controller.selectRadio(contractModel.status==1?"Yes":"No");
    return showGeneralDialog(
        context: context,
        barrierDismissible: true,
        barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
        barrierColor: Colors.black45,
        transitionDuration: const Duration(milliseconds: 200),
        pageBuilder: (BuildContext buildContext, Animation animation, Animation secondaryAnimation) {
          return Center(
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: Colors.white,
              ),
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: double.maxFinite,
                        height: 50,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(5),
                            gradient: const LinearGradient(colors: [
                              Color(0xffC33764),
                              Color(0xff1D2671),
                            ]),
                            border: Border.all(
                              color: const Color(0xffBDBDBD),
                            )),
                        child: const Text(
                          "Update this contract",
                          style: TextStyle(
                              fontSize: 20, fontFamily: 'muli', fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                      ),
                      customTextField(
                        hintText: "Enter designation name",
                        textController: controller.designationController,
                        label1Text: "Designation :",
                      ),
                      customTextField(
                        hintText: "Enter Address",
                        textController: controller.addressController,
                        label1Text: "Address :",
                      ),
                      customTextField(
                        hintText: "Enter phone number",
                        textController: controller.phoneController,
                        label1Text: "Phone :",
                      ),
                      customTextField(
                        hintText: "Enter email address",
                        textController: controller.emailController,
                        label1Text: "Email :",
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      const Text("Status"),
                      Obx(() => Column(
                        children: [
                          RadioListTile<String>(
                            title: const Text("Yes"),
                            value: "Yes",
                            groupValue: controller.selectRadio.value,
                            onChanged: (String? value) {
                              controller.selectRadio(value);
                            },
                          ),
                          RadioListTile<String>(
                            title: const Text("No"),
                            value: "No",
                            groupValue: controller.selectRadio.value,
                            onChanged: (String? value) {
                              controller.selectRadio(value);
                            },
                          ),
                        ],
                      )),
                      const SizedBox(
                        height: 10,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  backgroundColor: Colors.grey),
                              onPressed: () => Get.back(),
                              child: const Text(
                                'Close',
                              ),
                            ),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  backgroundColor: Colors.blueAccent),
                              onPressed: () async {
                               await controller.updateContract(contractModel);
                              },
                              child: const Text(
                                'Update',
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        });
  }

  Future<bool> showConfirmDialog(BuildContext context) async {
    bool? result = await showCupertinoDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return CupertinoAlertDialog(
          title: const Text("Delete contract"),
          content: const Text("Are you Sure you want to delete this contact??"),
          actions: <Widget>[
            CupertinoDialogAction(
              child: const Text("No"),
              onPressed: () {
                Navigator.of(context).pop(false); // This will also close the dialog
              },
            ),
            CupertinoDialogAction(
              isDefaultAction: true,
              child: const Text("Yes"),
              onPressed: () {
                Navigator.of(context).pop(true); // This will close the dialog
              },
            ),
          ],
        );
      },
    );
    return result ?? false;
  }
}
