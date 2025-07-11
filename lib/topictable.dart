import 'package:coursespecs/default_widget.dart';
import 'package:coursespecs/main.dart';
import 'package:coursespecs/main_data.dart';
import 'package:flutter/material.dart';

class TopicTable extends StatefulWidget {
  TopicTable({super.key});

  @override
  State<TopicTable> createState() => _TopicTableState();
}

class _TopicTableState extends State<TopicTable> {
  @override
  void initState() {
    super.initState();
    // Attach listeners to the relevant controllers
    _attachListeners();
  }

  List<TextEditingController> controllers3 = [
    c.firstTableController13,
    c.firstTableController23,
    c.firstTableController33,
    c.firstTableController43,
    c.firstTableController53,
    c.firstTableController63,
    c.firstTableController73,
    c.firstTableController93,
    c.firstTableController103,
    c.firstTableController113,
    c.firstTableController123,
    c.firstTableController133,
  ];
  List<TextEditingController> controllers2 = [
    c.firstTableController12,
    c.firstTableController22,
    c.firstTableController32,
    c.firstTableController42,
    c.firstTableController52,
    c.firstTableController62,
    c.firstTableController72,
    c.firstTableController92,
    c.firstTableController102,
    c.firstTableController112,
    c.firstTableController122,
    c.firstTableController132,
  ];
  List<TextEditingController> controllers4 = [
    c.firstTableController14,
    c.firstTableController24,
    c.firstTableController34,
    c.firstTableController44,
    c.firstTableController54,
    c.firstTableController64,
    c.firstTableController74,
    c.firstTableController94,
    c.firstTableController104,
    c.firstTableController114,
    c.firstTableController124,
    c.firstTableController134,
  ];

  void _attachListeners() {
    for (var controller in controllers4) {
      controller.addListener(_calculateSum);
    }
    for (var controller in controllers3) {
      controller.addListener(_calculateSum);
    }
    for (var controller in controllers2) {
      controller.addListener(_calculateSum);
    }
  }

  void _calculateSum() {
    double sum3 = 0.0;
    double sum2 = 0.0;
    double sum4 = 0.0;

    for (var controller in controllers4) {
      if (controller.text.isNotEmpty) {
        double value = double.tryParse(controller.text) ?? 0;
        sum4 += value;
      }
    }
    c.firstTableController144.text = sum4.toString();
    for (var controller in controllers3) {
      if (controller.text.isNotEmpty) {
        double value = double.tryParse(controller.text) ?? 0;
        sum3 += value;
      }
    }
    c.firstTableController143.text = sum3.toString();

    for (var controller in controllers2) {
      if (controller.text.isNotEmpty) {
        double value = double.tryParse(controller.text) ?? 0;
        sum2 += value;
      }
    }
    c.firstTableController142.text = sum2.toString();
  }

/*
  @override
  void dispose() {
    // Dispose of all controllers
    List<TextEditingController> controllers = [
      c.firstTableController11,
      c.firstTableController12,
      c.firstTableController13,
      c.firstTableController21,
      c.firstTableController22,
      c.firstTableController23,
      c.firstTableController31,
      c.firstTableController32,
      c.firstTableController33,
      c.firstTableController41,
      c.firstTableController42,
      c.firstTableController43,
      c.firstTableController51,
      c.firstTableController52,
      c.firstTableController53,
      c.firstTableController61,
      c.firstTableController62,
      c.firstTableController63,
      c.firstTableController71,
      c.firstTableController72,
      c.firstTableController73,
      c.firstTableController91,
      c.firstTableController92,
      c.firstTableController93,
      c.firstTableController101,
      c.firstTableController102,
      c.firstTableController103,
      c.firstTableController111,
      c.firstTableController112,
      c.firstTableController113,
      c.firstTableController121,
      c.firstTableController122,
      c.firstTableController123,
      c.firstTableController132,
      c.firstTableController133,
      c.firstTableController142,
      c.firstTableController143,
    ];

    for (var controller in controllers) {
      controller.dispose();
    }
    super.dispose();
  }
*/
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: c.arabic.value ? TextDirection.rtl : TextDirection.ltr,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.blue, width: 2),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            defaultTextHeader(c.arabic.value
                ? headerTitlesData[7]!['ar']!
                : headerTitlesData[7]!['en']!),
            const SizedBox(
              height: 15,
            ),
            Table(
              defaultVerticalAlignment: TableCellVerticalAlignment.middle,
              columnWidths: {
                1: const FlexColumnWidth(6),
                5: const FlexColumnWidth(6),
              },
              border: TableBorder.all(),
              children: List.generate(15, (index) {
                if (index == 0) {
                  return TableRow(
                    children: List.generate(6, (columnIndex) {
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          c.arabic.value
                              ? [
                            'الأسبوع',
                            'موضوعات المقرر',
                           // 'اجمالي الساعات',
                            'تدريس نظري (محاضرات, ... )',
                            'تدريب (عملي, ... )',
                            'تعليم ذاتي (عملي ,تكليفات , ... )',
                            'اخري'
                          ][columnIndex] :
                          [
                            'Week',
                            'Course Topics',
                           // 'Total Hours',
                            'Theoretical Teaching (Lectures, ... )',
                            'Training (Practical, ... )',
                            'Self-Learning (Practical, Assignments, ... )',
                            'Other'
                          ][columnIndex],
                          style: const TextStyle(fontWeight: FontWeight.bold),
                          textAlign: TextAlign.center,
                        ),
                      );
                    }),
                  );
                }
                if (index == 1) {
                  return TableRow(
                    children: [
                      Container(
                        alignment: Alignment.center,
                        height: 30,
                        child: Text('$index'), // Column 0 (week number)
                      ),
                      defaultEditText(table: true, controller: c.firstTableController11),
                      dropDownList(
                          table: true,
                          textController: c.firstTableController12,
                          itemList: countList),
                      dropDownList(
                          table: true,
                          textController: c.firstTableController13,
                          itemList: countList),
                      dropDownList(
                          table: true,
                          textController: c.firstTableController14,
                          itemList: countList),
                      defaultEditText(table: true, controller: c.labTableController11),
                    ],
                  );
                }
                if (index == 2) {
                  return TableRow(
                    children: [
                      Container(
                        alignment: Alignment.center,
                        height: 30,
                        child: Text('$index'), // Column 0 (week number)
                      ),
                      defaultEditText(table: true, controller: c.firstTableController21),
                      dropDownList(
                          table: true,
                          textController: c.firstTableController22,
                          itemList: countList),
                      dropDownList(
                          table: true,
                          textController: c.firstTableController23,
                          itemList: countList),
                      dropDownList(
                          table: true,
                          textController: c.firstTableController24,
                          itemList: countList),
                      defaultEditText(table: true, controller: c.labTableController21),
                    ],
                  );
                }
                if (index == 3) {
                  return TableRow(
                    children: [
                      Container(
                        alignment: Alignment.center,
                        height: 30,
                        child: Text('$index'), // Column 0 (week number)
                      ),
                      defaultEditText(table: true, controller: c.firstTableController31),
                      dropDownList(
                          table: true,
                          textController: c.firstTableController32,
                          itemList: countList),
                      dropDownList(
                          table: true,
                          textController: c.firstTableController33,
                          itemList: countList),
                      dropDownList(
                          table: true,
                          textController: c.firstTableController34,
                          itemList: countList),
                      defaultEditText(table: true, controller: c.labTableController31),
                    ],
                  );
                }
                if (index == 4) {
                  return TableRow(
                    children: [
                      Container(
                        alignment: Alignment.center,
                        height: 30,
                        child: Text('$index'), // Column 0 (week number)
                      ),
                      defaultEditText(table: true, controller: c.firstTableController41),
                      dropDownList(
                          table: true,
                          textController: c.firstTableController42,
                          itemList: countList),
                      dropDownList(
                          table: true,
                          textController: c.firstTableController43,
                          itemList: countList),
                      dropDownList(
                          table: true,
                          textController: c.firstTableController44,
                          itemList: countList),
                      defaultEditText(table: true, controller: c.labTableController41),
                    ],
                  );
                }
                if (index == 5) {
                  return TableRow(
                    children: [
                      Container(
                        alignment: Alignment.center,
                        height: 30,
                        child: Text('$index'), // Column 0 (week number)
                      ),
                      defaultEditText(
                          table: true, controller: c.firstTableController51),
                      dropDownList(
                          table: true,
                          textController: c.firstTableController52,
                          itemList: countList),
                      dropDownList(
                          table: true,
                          textController: c.firstTableController53,
                          itemList: countList),
                      dropDownList(
                          table: true,
                          textController: c.firstTableController54,
                          itemList: countList),
                      defaultEditText(table: true, controller: c.labTableController51),
                    ],
                  );
                }
                if (index == 6) {
                  return TableRow(
                    children: [
                      Container(
                        alignment: Alignment.center,
                        height: 30,
                        child: Text('$index'), // Column 0 (week number)
                      ),
                      defaultEditText(
                          table: true, controller: c.firstTableController61),
                      dropDownList(
                          table: true,
                          textController: c.firstTableController62,
                          itemList: countList),
                      dropDownList(
                          table: true,
                          textController: c.firstTableController63,
                          itemList: countList),
                      dropDownList(
                          table: true,
                          textController: c.firstTableController64,
                          itemList: countList),
                      defaultEditText(table: true, controller: c.labTableController61),
                    ],
                  );
                }
                if (index == 7) {
                  return TableRow(
                    children: [
                      Container(
                        alignment: Alignment.center,
                        height: 30,
                        child: Text('$index'), // Column 0 (week number)
                      ),
                      defaultEditText(table: true, controller: c.firstTableController71),
                      dropDownList(
                          table: true,
                          textController: c.firstTableController72,
                          itemList: countList),
                      dropDownList(
                          table: true,
                          textController: c.firstTableController73,
                          itemList: countList),
                      dropDownList(
                          table: true,
                          textController: c.firstTableController74,
                          itemList: countList),
                      defaultEditText(table: true, controller: c.labTableController71),
                    ],
                  );
                }
                if (index == 8) {
                  return TableRow(
                    children: [
                      Container(
                        alignment: Alignment.center,
                        height: 30,
                        child: Text('$index'),
                      ),
                      TableCell(
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.black26,
                            border: Border.all(
                                color: Colors.transparent), // Remove border
                          ),
                          alignment: Alignment.center,
                          height: 50,
                          child: Text(
                            c.arabic.value
                                ? studentAssessmentData[4]!['ar']!
                                : studentAssessmentData[4]!['en']!,
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),
                      Container(
                        color: Colors.black26,
                        height: 50,
                      ),
                      Container(
                        color: Colors.black26,
                        height: 50,
                      ),
                      Container(
                        color: Colors.black26,
                        height: 50,
                      ),
                      Container(
                        color: Colors.black26,
                        height: 50,
                      ),
                    ],
                  );
                }
                if (index == 9) {
                  return TableRow(
                    children: [
                      Container(
                        alignment: Alignment.center,
                        height: 30,
                        child: Text('$index'), // Column 0 (week number)
                      ),
                      defaultEditText(table: true, controller: c.firstTableController91),
                      dropDownList(
                          table: true,
                          textController: c.firstTableController92,
                          itemList: countList),
                      dropDownList(
                          table: true,
                          textController: c.firstTableController93,
                          itemList: countList),
                      dropDownList(
                          table: true,
                          textController: c.firstTableController94,
                          itemList: countList),
                      defaultEditText(table: true, controller: c.labTableController81),
                    ],
                  );
                }
                if (index == 10) {
                  return TableRow(
                    children: [
                      Container(
                        alignment: Alignment.center,
                        height: 30,
                        child: Text('$index'), // Column 0 (week number)
                      ),
                      defaultEditText(
                          table: true, controller: c.firstTableController101),
                      dropDownList(
                          table: true,
                          textController: c.firstTableController102,
                          itemList: countList),
                      dropDownList(
                          table: true,
                          textController: c.firstTableController103,
                          itemList: countList),
                      dropDownList(
                          table: true,
                          textController: c.firstTableController104,
                          itemList: countList),
                      defaultEditText(table: true, controller: c.labTableController91),
                    ],
                  );
                }
                if (index == 11) {
                  return TableRow(
                    children: [
                      Container(
                        alignment: Alignment.center,
                        height: 30,
                        child: Text('$index'),
                      ),
                      defaultEditText(
                          table: true, controller: c.firstTableController111),
                      dropDownList(
                          table: true,
                          textController: c.firstTableController112,
                          itemList: countList),
                      dropDownList(
                          table: true,
                          textController: c.firstTableController113,
                          itemList: countList),
                      dropDownList(
                          table: true,
                          textController: c.firstTableController114,
                          itemList: countList),
                      defaultEditText(table: true, controller: c.labTableController101),
                    ],
                  );
                }
                if (index == 12) {
                  return TableRow(
                    children: [
                      Container(
                        alignment: Alignment.center,
                        height: 30,
                        child: Text('$index'), // Column 0 (week number)
                      ),
                      defaultEditText(table: true, controller: c.firstTableController121),
                      dropDownList(
                          table: true,
                          textController: c.firstTableController122,
                          itemList: countList),
                      dropDownList(
                          table: true,
                          textController: c.firstTableController123,
                          itemList: countList),
                      dropDownList(
                          table: true,
                          textController: c.firstTableController124,
                          itemList: countList),
                      defaultEditText(table: true, controller: c.labTableController111),
                    ],
                  );
                }
                if (index == 13) {
                  return TableRow(
                    children: [
                      Container(
                        alignment: Alignment.center,
                        height: 30,
                        child: Text('$index'), // Column 0 (week number)
                      ),
                      TableCell(
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.black26,
                            border: Border.all(
                                color: Colors.transparent), // Remove border
                          ),
                          alignment: Alignment.center,
                          height: 55,
                          child: Text(
                            c.arabic.value
                                ? 'مراجعة عامة  (online)'
                                : 'Online Revision',
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),
                      dropDownList(
                          table: true,
                          textController: c.firstTableController132,
                          itemList: countList),
                      dropDownList(
                          table: true,
                          textController: c.firstTableController133,
                          itemList: countList),
                      dropDownList(
                          table: true,
                          textController: c.firstTableController134,
                          itemList: countList),
                      TableCell(
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.black26,
                            border: Border.all(
                                color: Colors.transparent), // Remove border
                          ),
                          alignment: Alignment.center,
                          height: 55,
                          child: Text(
                            c.arabic.value
                                ? 'مراجعة عامة  (online)'
                                : 'Online Revision',
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                }
                else {
                  return TableRow(
                    children: [
                      Container(
                        height: 55,
                        color: Colors.black26, // Column 0 (week number)
                      ),
                      TableCell(
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.black26,
                            border: Border.all(
                                color: Colors.transparent), // Remove border
                          ),
                          alignment: Alignment.center,
                          height: 55,
                          child: Text(
                            c.arabic.value
                                ? 'إجمالى الساعات'
                                : 'Total number of credits',
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),

                      defaultEditText(
                          table: true,
                          controller: c.firstTableController142,
                          readOnly: true),
                      defaultEditText(
                          table: true,
                          controller: c.firstTableController143,
                          readOnly: true),
                      defaultEditText(
                          table: true,
                          controller: c.firstTableController144,
                          readOnly: true),
                      Container(
                        height: 55,
                        color: Colors.black26, // Column 0 (week number)
                      ),
                    ],
                  );
                }
              }),
            ),
          ],
        ),
      ),
    );
  }
}