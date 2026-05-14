import 'package:esc/src/dashboard_core/admin/controller/Fees_controller/fee_structure_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class ManageFeeStructureScreen
    extends StatelessWidget {
  ManageFeeStructureScreen({super.key});

  final AdminFeeController c =
      Get.put(AdminFeeController());


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        elevation: 0,
        title: const Text(
          "Fee Structure Management",
        ),
      ),

      floatingActionButton:
          FloatingActionButton.extended(
        onPressed: () {
          openFeeDialog();
        },

        icon: const Icon(Icons.add),

        label: const Text("Add Fee"),
      ),

      body: Obx(() {
        if (c.loading.value &&
            c.feeStructures.isEmpty) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        if (c.feeStructures.isEmpty) {
          return const Center(
            child: Text(
              "No Fee Structure Found",
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: () async {
            await c.fetchFeeStructures();
          },

          child: ListView.builder(
            padding: const EdgeInsets.all(14),

            itemCount:
                c.feeStructures.length,

            itemBuilder: (_, index) {
              final fee =
                  c.feeStructures[index];

              return Container(
                margin:
                    const EdgeInsets.only(
                  bottom: 16,
                ),

                padding:
                    const EdgeInsets.all(
                  16,
                ),

                decoration: BoxDecoration(
                  color: Colors.white,

                  borderRadius:
                      BorderRadius.circular(
                    20,
                  ),

                  boxShadow: [
                    BoxShadow(
                      color:
                          Colors.black12,
                      blurRadius: 8,
                      offset:
                          const Offset(
                        0,
                        4,
                      ),
                    )
                  ],
                ),

                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment
                          .start,

                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 20,

                          child: Flexible(
                            child: Center(
                              child: 
                              Icon(Icons.wb_iridescent_outlined)
                             //Tex(fee["classId"].toString(),),
                            ),
                          ),
                        ),

                        const SizedBox(
                          width: 12,
                        ),

                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment
                                    .start,

                            children: [
                              Text(
                                " ${fee["classId"]}",

                                style:
                                    const TextStyle(
                                  fontSize:
                                      18,

                                  fontWeight:
                                      FontWeight
                                          .bold,
                                ),
                              ),

                              Text(
                                fee["planType"] ??
                                    "",

                                style:
                                    TextStyle(
                                  color: Colors
                                      .grey
                                      .shade700,
                                ),
                              ),
                            ],
                          ),
                        ),

                        PopupMenuButton(
                          itemBuilder: (_) =>
                              [
                            PopupMenuItem(
                              onTap: () {
                                Future.delayed(
                                  Duration.zero,
                                  () {
                                    openFeeDialog(
                                      isEdit:
                                          true,

                                      fee:
                                          fee,
                                    );
                                  },
                                );
                              },

                              child:
                                  const Text(
                                "Edit",
                              ),
                            ),

                            PopupMenuItem(
                              onTap: () {
                                c.deleteFeeStructure(
                                  fee["id"],
                                );
                              },

                              child:
                                  const Text(
                                "Delete",
                              ),
                            ),
                          ],
                        )
                      ],
                    ),

                    const Divider(
                      height: 30,
                    ),

                    buildFeeRow(
                      "Tuition Fee",
                      fee["tuitionFee"],
                    ),

                    buildFeeRow(
                      "Exam Fee",
                      fee["examFee"],
                    ),

                    buildFeeRow(
                      "Transport Fee",
                      fee["transportFee"],
                    ),

                    buildFeeRow(
                      "Hostel Fee",
                      fee["hostelFee"],
                    ),

                    buildFeeRow(
                      "Library Fee",
                      fee["libraryFee"],
                    ),

                    buildFeeRow(
                      "Admission Fee",
                      fee["admissionFee"],
                    ),
                  ],
                ),
              );
            },
          ),
        );
      }),
    );
  }

  /// =========================
  /// FEE ROW
  /// =========================

  Widget buildFeeRow(
    String title,
    dynamic amount,
  ) {
    return Padding(
      padding:
          const EdgeInsets.only(bottom: 10),

      child: Row(
        mainAxisAlignment:
            MainAxisAlignment.spaceBetween,

        children: [
          Text(
            title,

            style: const TextStyle(
              fontWeight: FontWeight.w500,
            ),
          ),

          Text(
            "₹ ${amount ?? 0}",

            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  /// =========================
  /// OPEN DIALOG
  /// =========================

  void openFeeDialog({
  bool isEdit = false,
  Map<String, dynamic>? fee,
}) {

  final tuition =
      TextEditingController(
    text:
        fee?["tuitionFee"]
            ?.toString() ??
        "",
  );

  final exam =
      TextEditingController(
    text:
        fee?["examFee"]
            ?.toString() ??
        "",
  );

  final transport =
      TextEditingController(
    text:
        fee?["transportFee"]
            ?.toString() ??
        "",
  );

  final hostel =
      TextEditingController(
    text:
        fee?["hostelFee"]
            ?.toString() ??
        "",
  );

  final library =
      TextEditingController(
    text:
        fee?["libraryFee"]
            ?.toString() ??
        "",
  );

  final admission =
      TextEditingController(
    text:
        fee?["admissionFee"]
            ?.toString() ??
        "",
  );

  final RxString selectedPlan =
      RxString(
    fee?["planType"] ?? "Monthly",
  );

  final RxString selectedClass =
      RxString(
    fee?["classId"] ?? "",
  );

  Get.bottomSheet(
    SafeArea(
      child: Container(
        padding:
            const EdgeInsets.all(20),

        height: Get.height * .88,

        decoration:
            const BoxDecoration(
          color: Colors.white,

          borderRadius:
              BorderRadius.vertical(
            top: Radius.circular(30),
          ),
        ),

        child: SingleChildScrollView(
          child: Column(
            children: [

              /// TITLE
              Text(
                isEdit
                    ? "Update Fee Structure"
                    : "Create Fee Structure",

                style: const TextStyle(
                  fontSize: 22,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              /// CLASS DROPDOWN
              StreamBuilder<
                  List<String>>(
                stream: c.getClasses(),

                builder:
                    (context, snapshot) {

                  if (!snapshot
                      .hasData) {
                    return const Center(
                      child:
                          CircularProgressIndicator(),
                    );
                  }

                  final classes =
                      snapshot.data!;

                  if (classes
                          .isNotEmpty &&
                      selectedClass
                          .value
                          .isEmpty) {
                    selectedClass
                        .value = classes
                            .first;
                  }

                  return Obx(
                    () =>
                        DropdownButtonFormField<
                            String>(
                      value:
                          selectedClass
                              .value,

                      decoration:
                          InputDecoration(
                        labelText:
                            "Select Class",

                        prefixIcon:
                            const Icon(
                          Icons.class_,
                        ),

                        filled: true,

                        fillColor:
                            Colors.grey
                                .shade100,

                        border:
                            OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(
                            14,
                          ),

                          borderSide:
                              BorderSide.none,
                        ),
                      ),

                      items: classes
                          .map(
                            (e) =>
                                DropdownMenuItem(
                              value: e,

                              child:
                                  Text(
                                e,
                              ),
                            ),
                          )
                          .toList(),

                      onChanged: (v) {
                        selectedClass
                            .value = v!;
                      },
                    ),
                  );
                },
              ),

              const SizedBox(height: 16),

              buildField(
                tuition,
                "Tuition Fee",
                Icons.currency_rupee,
              ),

              buildField(
                exam,
                "Exam Fee",
                Icons.receipt,
              ),

              buildField(
                transport,
                "Transport Fee",
                Icons.directions_bus,
              ),

              buildField(
                hostel,
                "Hostel Fee",
                Icons.home,
              ),

              buildField(
                library,
                "Library Fee",
                Icons.library_books,
              ),

              buildField(
                admission,
                "Admission Fee",
                Icons
                    .app_registration,
              ),

              const SizedBox(height: 20),

              /// PLAN DROPDOWN
              Obx(
                () =>
                    DropdownButtonFormField<
                        String>(
                  value:
                      selectedPlan.value,

                  decoration:
                      InputDecoration(
                    filled: true,

                    fillColor: Colors
                        .grey.shade100,

                    border:
                        OutlineInputBorder(
                      borderRadius:
                          BorderRadius.circular(
                        14,
                      ),

                      borderSide:
                          BorderSide.none,
                    ),
                  ),

                  items: const [

                    DropdownMenuItem(
                      value: "Monthly",
                      child: Text(
                        "Monthly",
                      ),
                    ),

                    DropdownMenuItem(
                      value:
                          "Quarterly",

                      child: Text(
                        "Quarterly",
                      ),
                    ),

                    DropdownMenuItem(
                      value: "Yearly",

                      child: Text(
                        "Yearly",
                      ),
                    ),
                  ],

                  onChanged: (v) {
                    selectedPlan
                        .value = v!;
                  },
                ),
              ),

              const SizedBox(height: 30),

              /// BUTTON
              SizedBox(
                width: double.infinity,
                height: 55,

                child: ElevatedButton(
                  onPressed:
                      () async {

                    if (selectedClass
                        .value
                        .isEmpty) {
                      Get.snackbar(
                        "Error",
                        "Select Class",
                      );

                      return;
                    }

                    if (isEdit) {

                      await c
                          .updateFeeStructure(
                        docId:
                            fee!["id"],

                        classId:
                            selectedClass
                                .value,

                        tuitionFee:
                            double.tryParse(
                                  tuition
                                      .text,
                                ) ??
                                0,

                        examFee:
                            double.tryParse(
                                  exam.text,
                                ) ??
                                0,

                        transportFee:
                            double.tryParse(
                                  transport
                                      .text,
                                ) ??
                                0,

                        hostelFee:
                            double.tryParse(
                                  hostel
                                      .text,
                                ) ??
                                0,

                        libraryFee:
                            double.tryParse(
                                  library
                                      .text,
                                ) ??
                                0,

                        admissionFee:
                            double.tryParse(
                                  admission
                                      .text,
                                ) ??
                                0,

                        planType:
                            selectedPlan
                                .value,
                      );
                    } else {

                      await c
                          .createFeeStructure(
                        classId:
                            selectedClass
                                .value,

                        tuitionFee:
                            double.tryParse(
                                  tuition
                                      .text,
                                ) ??
                                0,

                        examFee:
                            double.tryParse(
                                  exam.text,
                                ) ??
                                0,

                        transportFee:
                            double.tryParse(
                                  transport
                                      .text,
                                ) ??
                                0,

                        hostelFee:
                            double.tryParse(
                                  hostel
                                      .text,
                                ) ??
                                0,

                        libraryFee:
                            double.tryParse(
                                  library
                                      .text,
                                ) ??
                                0,

                        admissionFee:
                            double.tryParse(
                                  admission
                                      .text,
                                ) ??
                                0,

                        planType:
                            selectedPlan
                                .value,
                      );
                    }

                    Get.back();
                  },

                  child: Text(
                    isEdit
                        ? "Update Fee"
                        : "Save Fee",
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    ),

    isScrollControlled: true,

    backgroundColor:
        Colors.transparent,
  );
}

  /// =========================
  /// COMMON FIELD
  /// =========================

  Widget buildField(
    TextEditingController controller,
    String label,
    IconData icon, {
    bool isNumber = true,
  }) {
    return Padding(
      padding:
          const EdgeInsets.only(bottom: 16),

      child: TextField(
        controller: controller,

        keyboardType: isNumber
            ? TextInputType.number
            : TextInputType.text,

        decoration: InputDecoration(
          labelText: label,

          prefixIcon: Icon(icon),

          filled: true,

          fillColor:
              Colors.grey.shade100,

          border: OutlineInputBorder(
            borderRadius:
                BorderRadius.circular(
              14,
            ),

            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}