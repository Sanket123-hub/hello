  import 'package:flutter/material.dart';
  import 'package:get/get.dart';
  import 'account/controller/dropdown_controller.dart';
  import 'account/models/district_model.dart';
  import 'account/models/dropdown_model.dart';
  import 'account/models/talika_model.dart';
  import 'account/models/village_model.dart';

  class DropdownScreen extends StatefulWidget {
    const DropdownScreen({super.key});

    @override
    State<DropdownScreen> createState() => _DropdownScreenState();
  }

  class _DropdownScreenState extends State<DropdownScreen> {
    DropDownController controller = Get.put(DropDownController());

    @override
    void initState() {
      super.initState();
      controller.StateMethod(context: context);
    }

    @override
    Widget build(BuildContext context) {
      final stateList = controller.getseStateList;
      final districtList = controller.getseDistrictList;
      final talukaList = controller.getseTalukatList;
      final villageList = controller.getseVillageList;

      return Scaffold(
        appBar: AppBar(
          title: Text(' Dropdown Tutorial'),
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [


            SizedBox(height: 50),

            Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.all(12.0),
                    child: SizedBox(
                      height: 50,
                      child: Container(
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.black)),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            hint: Padding(padding: EdgeInsets.symmetric(horizontal: 10),
                              child: Text('State'),
                            ),
                            focusColor: Colors.white,
                            isExpanded: true,
                            icon: Icon(Icons.keyboard_arrow_down),
                            iconSize: 30,
                            value: stateList.any((e) => e.gu == controller.selectedStateValue)
                                ? controller.selectedStateValue
                                : null,
                            items: stateList.map<DropdownMenuItem<String>>(
                                  (DropDownModel value) => DropdownMenuItem<String>(
                                value: value.gu,
                                child: Padding(
                                  padding:  EdgeInsets.symmetric(
                                      horizontal: 8.0),
                                  child: Text(value.gu),
                                ),
                              ),
                            ).toList(),
                            onChanged: controller.isScreenLoading
                                ? null
                                : (String? newValue) async {
                              setState(() {
                                controller.selectedStateValue = newValue;
                                controller.selectedDistrictValue = null;
                                controller.selectTalukaValue = null;
                                controller.selectVillageValue = null;
                              });
                              if (newValue != null) {
                                final selectedState = stateList.firstWhere((value) => value.gu == newValue);
                                await controller.districtMethod(
                                  context: context,
                                  stateId: selectedState.id.toString(),
                                );
                              }
                              setState(() {});
                            },
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                SizedBox(width: 10),

                Expanded(
                  child: Padding(
                    padding:  EdgeInsets.all(12.0),
                    child: SizedBox(
                      height: 50,
                      child: Container(
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.black)),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            hint: Padding(padding: EdgeInsets.symmetric(horizontal: 10),
                              child: Text('District'),
                            ),
                            focusColor: Colors.white,
                            isExpanded: true,
                            icon: Icon(Icons.keyboard_arrow_down),
                            iconSize: 30,
                            value: controller.selectedDistrictValue,
                            items: districtList.map<DropdownMenuItem<String>>(
                                  (DistrictModel value) => DropdownMenuItem<String>(
                                value: value.gu,
                                child: Padding(
                                  padding:  EdgeInsets.symmetric(
                                      horizontal: 8.0),
                                  child: Text(value.gu),
                                ),
                              ),
                            ).toList(),
                            onChanged:controller.selectedStateValue == null || districtList.isEmpty
                                ? null
                                : (String? newValue) async {
                              setState(() {
                                controller.selectedDistrictValue = newValue;
                                controller.selectTalukaValue = null;
                                controller.selectVillageValue = null;
                              });
                              if (newValue != null) {
                                final selectedDistrict = districtList.firstWhere((value) => value.gu == newValue);
                                await controller.talukaMethod(
                                  context: context,
                                  districtId: selectedDistrict.id.toString(),
                                );
                              }
                              setState(() {});
                            },
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

              ],
            ),



            SizedBox(height: 30),

            Row(
              children: [
                Expanded(
                  child: Padding(
                    padding:  EdgeInsets.all(12.0),
                    child: SizedBox(
                      height: 50,
                      child: Container(
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.black)),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            hint: Padding(padding: EdgeInsets.symmetric(horizontal: 10),
                              child: Text('Taluka'),
                            ),
                            focusColor: Colors.white,
                            isExpanded: true,
                            icon: Icon(Icons.keyboard_arrow_down),
                            iconSize: 30,
                            value: controller.selectTalukaValue,
                            items: talukaList.map<DropdownMenuItem<String>>(
                                  (TalukaModel value) => DropdownMenuItem<String>(
                                value: value.gu,
                                child: Padding(
                                  padding:  EdgeInsets.symmetric(
                                      horizontal: 8.0),
                                  child: Text(value.gu.toString()),
                                ),
                              ),
                            ).toList(),
                            onChanged: controller.selectedDistrictValue == null
                                ? null
                                : (String? newValue) async {
                              setState(() {
                                controller.selectTalukaValue = newValue;
                                controller.selectVillageValue = null;
                              });
                              if (newValue != null) {
                                final selectedTaluka = talukaList.firstWhere((value) => value.gu == newValue);
                                await controller.villageMethod(
                                  context: context,
                                  talukaId: selectedTaluka.id.toString(),
                                );
                              }
                              setState(() {});
                            },
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                SizedBox(width: 10),

                Expanded(
                  child: Padding(
                    padding:  EdgeInsets.all(12.0),
                    child: SizedBox(
                      height: 50,
                      child: Container(
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.black)),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            hint: Padding(padding: EdgeInsets.symmetric(horizontal: 10),
                              child: Text('Village'),
                            ),
                            focusColor: Colors.white,
                            isExpanded: true,
                            icon: Icon(Icons.keyboard_arrow_down),
                            iconSize: 30,
                            value: controller.selectVillageValue,
                            items: villageList.map<DropdownMenuItem<String>>(
                                  (VillageModel value) => DropdownMenuItem<String>(
                                value: value.gu,
                                child: Padding(
                                  padding:  EdgeInsets.symmetric(
                                      horizontal: 8.0),
                                  child: Text(value.gu.toString()),
                                ),
                              ),
                            ).toList(),
                            onChanged: controller.selectTalukaValue == null
                                ? null
                                : (String? newValue) {
                              setState(() {
                                controller.selectVillageValue = newValue;
                              });
                            },
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    }
  }
