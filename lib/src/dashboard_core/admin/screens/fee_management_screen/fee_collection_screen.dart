import 'package:esc/src/dashboard_core/admin/controller/Fees_controller/fee_collection_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FeeCollectionScreen extends StatelessWidget {

  FeeCollectionScreen({super.key});

  final FeeCollectionController c =
      Get.put(FeeCollectionController());

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
          Colors.grey.shade100,

      appBar: AppBar(

        elevation: 0,

        backgroundColor:
            Colors.white,

        surfaceTintColor:
            Colors.white,

        title: const Text(

          "Fee Collection",

          style: TextStyle(
            fontWeight:
                FontWeight.bold,
            color: Colors.black,
          ),
        ),

        centerTitle: true,
      ),

      body: Column(
        children: [

          /// =========================
          /// SEARCH + FILTER
          /// =========================

          Container(

            padding:
                const EdgeInsets.all(16),

            decoration: const BoxDecoration(

              color: Colors.white,

              borderRadius:
                  BorderRadius.only(

                bottomLeft:
                    Radius.circular(20),

                bottomRight:
                    Radius.circular(20),
              ),
            ),

            child: Column(
              children: [

                /// SEARCH
                TextField(

                  controller:
                      c.searchController,

                  onChanged: (v) {
                    c.students.refresh();
                  },

                  decoration:
                      InputDecoration(

                    hintText:
                        "Search Student",

                    prefixIcon:
                        const Icon(
                      Icons.search,
                    ),

                    filled: true,

                    fillColor:
                        Colors.grey.shade100,

                    contentPadding:
                        const EdgeInsets.symmetric(
                      vertical: 16,
                    ),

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
                ),

                const SizedBox(height: 14),

                /// CLASS FILTER
                Obx(
                  () =>
                      DropdownButtonFormField<
                          String>(

                    value: c
                            .selectedClass
                            .value
                            .isEmpty
                        ? null
                        : c
                            .selectedClass
                            .value,

                    decoration:
                        InputDecoration(

                      hintText:
                          "Select Class",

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

                    items: c.classes
                        .map(
                          (e) =>
                              DropdownMenuItem(

                            value: e,

                            child: Text(e),
                          ),
                        )
                        .toList(),

                    onChanged:
                        (v) async {

                      c.selectedClass
                          .value = v!;

                      await c.fetchStudents();
                    },
                  ),
                ),
              ],
            ),
          ),

          /// =========================
          /// STUDENTS LIST
          /// =========================

          Expanded(
            child: Obx(() {

              if (c.loading.value) {

                return const Center(
                  child:
                      CircularProgressIndicator(),
                );
              }

              if (c.filteredStudents
                  .isEmpty) {

                return const Center(
                  child: Text(
                    "No Students Found",
                  ),
                );
              }

              return ListView.builder(

                padding:
                    const EdgeInsets.all(16),

                itemCount:
                    c.filteredStudents.length,

                itemBuilder:
                    (_, index) {

                  final student =
                      c.filteredStudents[index];

                  final data =
                      student.data();

                  final total =
                      (data["totalFee"] ?? 0)
                          .toDouble();

                  final paid =
                      (data["paidFee"] ?? 0)
                          .toDouble();

                  final due =
                      total - paid;

                  final amountController =
                      TextEditingController();

                  RxString paymentMode =
                      "Cash".obs;

                  return Container(

                    margin:
                        const EdgeInsets.only(
                      bottom: 18,
                    ),

                    padding:
                        const EdgeInsets.all(18),

                    decoration:
                        BoxDecoration(

                      color: Colors.white,

                      borderRadius:
                          BorderRadius.circular(
                        22,
                      ),

                      boxShadow: [

                        BoxShadow(

                          color: Colors.black
                              .withOpacity(0.05),

                          blurRadius: 10,

                          offset:
                              const Offset(0, 4),
                        )
                      ],
                    ),

                    child: Column(

                      crossAxisAlignment:
                          CrossAxisAlignment
                              .start,

                      children: [

                        /// ======================
                        /// HEADER
                        /// ======================

                        Row(
                          children: [

                            CircleAvatar(

                              radius: 28,

                              backgroundColor:
                                  Colors.blue.shade100,

                              child: Text(

                                data["fullName"]
                                    .toString()[0]
                                    .toUpperCase(),

                                style: const TextStyle(

                                  fontSize: 22,

                                  fontWeight:
                                      FontWeight.bold,
                                ),
                              ),
                            ),

                            const SizedBox(width: 14),

                            Expanded(
                              child: Column(

                                crossAxisAlignment:
                                    CrossAxisAlignment
                                        .start,

                                children: [

                                  Text(

                                    data["fullName"],

                                    maxLines: 1,

                                    overflow:
                                        TextOverflow
                                            .ellipsis,

                                    style:
                                        const TextStyle(

                                      fontSize: 18,

                                      fontWeight:
                                          FontWeight.bold,
                                    ),
                                  ),

                                  const SizedBox(
                                    height: 4,
                                  ),

                                  Text(

                                    "Class ${data["classId"]}",

                                    style:
                                        TextStyle(
                                      color: Colors
                                          .grey.shade700,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            /// NOTICE
                            Container(

                              decoration:
                                  BoxDecoration(

                                color: Colors.orange
                                    .shade50,

                                borderRadius:
                                    BorderRadius.circular(
                                  12,
                                ),
                              ),

                              child: IconButton(

                                onPressed:
                                    () async {

                                  await c.sendFeeNotice(

                                    studentId:
                                        student.id,

                                    studentName:
                                        data["fullName"],

                                    due: due,
                                  );
                                },

                                icon: Icon(

                                  Icons
                                      .notifications_active,

                                  color:
                                      Colors.orange
                                          .shade700,
                                ),
                              ),
                            ),

                            const SizedBox(width: 8),

                            /// DOWNLOAD
                            Container(

                              decoration:
                                  BoxDecoration(

                                color:
                                    Colors.green
                                        .shade50,

                                borderRadius:
                                    BorderRadius.circular(
                                  12,
                                ),
                              ),

                              child: IconButton(

                                onPressed:
                                    () async {

                                  await c
                                      .downloadStudentReport(

                                    studentName:
                                        data["fullName"],
                                  );
                                },

                                icon: Icon(

                                  Icons.download,

                                  color:
                                      Colors.green
                                          .shade700,
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 22),

                        /// ======================
                        /// FEE DETAILS
                        /// ======================

                        feeRow(
                          "Total Fee",
                          "₹$total",
                          Colors.blue,
                        ),

                        feeRow(
                          "Paid",
                          "₹$paid",
                          Colors.green,
                        ),

                        feeRow(
                          "Due",
                          "₹$due",
                          Colors.red,
                        ),

                        const SizedBox(height: 20),

                        /// ======================
                        /// AMOUNT FIELD
                        /// ======================

                        TextField(

                          controller:
                              amountController,

                          keyboardType:
                              TextInputType.number,

                          decoration:
                              InputDecoration(

                            hintText:
                                "Fee To Collect",

                            prefixIcon:
                                const Icon(
                              Icons.currency_rupee,
                            ),

                            filled: true,

                            fillColor:
                                Colors.grey.shade100,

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
                        ),

                        const SizedBox(height: 14),

                        /// ======================
                        /// PAYMENT MODE
                        /// ======================

                        Obx(
                          () =>
                              DropdownButtonFormField<
                                  String>(

                            value:
                                paymentMode.value,

                            decoration:
                                InputDecoration(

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

                            items: const [

                              DropdownMenuItem(
                                value: "Cash",
                                child: Text("Cash"),
                              ),

                              DropdownMenuItem(
                                value: "UPI",
                                child: Text("UPI"),
                              ),

                              DropdownMenuItem(
                                value: "Card",
                                child: Text("Card"),
                              ),

                              DropdownMenuItem(
                                value:
                                    "Net Banking",

                                child: Text(
                                  "Net Banking",
                                ),
                              ),
                            ],

                            onChanged: (v) {

                              paymentMode.value =
                                  v!;
                            },
                          ),
                        ),

                        const SizedBox(height: 20),

                        /// ======================
                        /// COLLECT BUTTON
                        /// ======================

                        SizedBox(

                          width:
                              double.infinity,

                          height: 52,

                          child:
                              ElevatedButton(

                            onPressed:
                                () async {

                              final amount =
                                  double.tryParse(
                                        amountController
                                            .text,
                                      ) ??
                                      0;

                              await c.collectFee(

                                studentId:
                                    student.id,

                                studentName:
                                    data["fullName"],

                                amount:
                                    amount,

                                totalFee:
                                    total,

                                paidFee:
                                    paid,

                                paymentMode:
                                    paymentMode
                                        .value,
                              );

                              amountController
                                  .clear();
                            },

                            style:
                                ElevatedButton.styleFrom(

                              backgroundColor:
                                  Colors.blue,

                              elevation: 0,

                              shape:
                                  RoundedRectangleBorder(

                                borderRadius:
                                    BorderRadius.circular(
                                  14,
                                ),
                              ),
                            ),

                            child:
                                const Text(

                              "Collect Fee",

                              style: TextStyle(

                                fontSize: 16,

                                color: Colors.white,

                                fontWeight:
                                    FontWeight.bold,
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget feeRow(

    String title,

    String value,

    Color color,

  ) {

    return Padding(

      padding:
          const EdgeInsets.symmetric(
        vertical: 7,
      ),

      child: Row(

        mainAxisAlignment:
            MainAxisAlignment.spaceBetween,

        children: [

          Text(

            title,

            style: TextStyle(
              color:
                  Colors.grey.shade700,
              fontSize: 15,
            ),
          ),

          Text(

            value,

            style: TextStyle(

              fontWeight:
                  FontWeight.bold,

              fontSize: 16,

              color: color,
            ),
          ),
        ],
      ),
    );
  }
}