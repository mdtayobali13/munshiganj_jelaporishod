import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/models/contract_model.dart';
import '../../../global_widget/custom_textFeild.dart';
import '../controllers/home_setting_controller.dart';

class MarqueeInfoView extends GetView {
  const MarqueeInfoView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(HomeSettingController());
    return Scaffold(
      appBar: AppBar(
        title: Obx(() => Text(controller.title.value.toString())),
        actions: [ElevatedButton(onPressed: () => addUserBottomSheet(controller), child: const Text("Add marque"))],
      ),
      body: Obx(
        () => controller.isMarqueLoading.value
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
                      DataColumn(label: Text('Text')),
                      DataColumn(label: Text('Url')),
                      DataColumn(label: Text('Status')),
                      DataColumn(label: Text('Action')),
                    ],
                    rows: controller.marques.isEmpty
                        ? []
                        : controller.marques
                            .map((team) => DataRow(
                                  cells: [
                                    DataCell(Container(
                                        alignment: AlignmentDirectional.center,
                                        child: Text(
                                          team.text.toString(),
                                          style: const TextStyle(fontWeight: FontWeight.bold),
                                        ))),
                                    DataCell(Container(
                                        alignment: AlignmentDirectional.center, child: Text(team.url.toString()))),
                                    DataCell(Container(
                                        alignment: AlignmentDirectional.center,
                                        child: Text(team.status == 1 ? "True" : "False"))),
                                    DataCell(Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        IconButton(
                                          iconSize: 15,
                                          alignment: Alignment.center,
                                          padding: const EdgeInsets.all(0.0),
                                          onPressed: () => updateMarque(context, controller, team),
                                          style: IconButton.styleFrom(backgroundColor: Colors.green),
                                          icon: const Icon(CupertinoIcons.create),
                                        ),
                                        IconButton(
                                          iconSize: 15,
                                          alignment: Alignment.center,
                                          padding: const EdgeInsets.all(0.0),
                                          onPressed: () async {
                                            bool result = await showConfirmDialog(context);
                                            if (result) {
                                              controller.deleteMarque(team);
                                            }
                                          },
                                          style: IconButton.styleFrom(backgroundColor: Colors.redAccent),
                                          icon: const Icon(
                                            CupertinoIcons.delete,
                                            color: Colors.white54,
                                          ),
                                        )
                                      ],
                                    )),
                                  ],
                                ))
                            .toList()),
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
                            gradient: const LinearGradient(colors: [
                              Color(0xffC33764),
                              Color(0xff1D2671),
                            ]),
                            border: Border.all(
                              color: const Color(0xffBDBDBD),
                            )),
                        child: const Text(
                          "Add Marque Form",
                          style: TextStyle(
                              fontSize: 20, fontFamily: 'muli', fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                      ),
                      customTextField(
                        hintText: "Enter name",
                        textController: controller.nameController,
                        label1Text: "Name :",
                      ),
                      customTextField(
                        hintText: "Enter text",
                        textController: controller.textController,
                        label1Text: "Text :",
                      ),
                      customTextField(
                        hintText: "Enter url",
                        textController: controller.urlController,
                        label1Text: "Url :",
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
                      Align(
                        alignment: Alignment.centerRight,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  backgroundColor: Colors.blueAccent),
                              onPressed: () {
                                controller.createMarque();
                              },
                              child: const Text(
                                'Submit',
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
        },
      ),
    );
  }

  Future<void> updateMarque(BuildContext context, HomeSettingController controller, MarqueModel contractModel) {
    controller.textController.text = contractModel.text ?? "";
    controller.urlController.text = contractModel.url ?? "";
    controller.nameController.text = contractModel.name ?? "";
    controller.selectRadio(contractModel.status == 1 ? "Yes" : "No");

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
                          "Update this marque",
                          style: TextStyle(
                              fontSize: 20, fontFamily: 'muli', fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                      ),
                      customTextField(
                        hintText: "Enter name",
                        textController: controller.nameController,
                        label1Text: "Name :",
                      ),
                      customTextField(
                        hintText: "Enter text",
                        textController: controller.textController,
                        label1Text: "Text :",
                      ),
                      customTextField(
                        hintText: "Enter url",
                        textController: controller.urlController,
                        label1Text: "Text :",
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
                                controller.updateMarque(contractModel);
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
