import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'default_widget.dart';
import 'main.dart';
import 'main_data.dart';

class Basicinformationwidget extends StatefulWidget {
  const Basicinformationwidget({super.key});

  @override
  State<Basicinformationwidget> createState() => _BasicinformationwidgetState();
}

class _BasicinformationwidgetState extends State<Basicinformationwidget> {
  @override
  Widget build(BuildContext context) {
    DateTime? _selectedDate;
    return Obx(() {
      return Directionality(
        textDirection: c.arabic.value?TextDirection.rtl:TextDirection.ltr,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            border: Border.all(
              color: Colors.blue,
              width: 2,
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              defaultTextHeader(
                c.arabic.value?headerTitlesData[2]!['ar']!:headerTitlesData[2]!['en']!,
              ),
              SizedBox(height: 8,),
              Row(
                children: [
                  Expanded(
                    child: dropDownList(
                      iconData: Icons.arrow_drop_down,
                        textController: c.programTitleController,
                        itemList: programTitleDataEN,
                        hintText: c.arabic.value?basicInformationData[1]!['ar']!:basicInformationData[1]!['en']!,
                        onTap: () => c.coursesName.clear(),
                        onChanged: (val) {
                          c.coursesName.clear();
                          c.fullDataBasic.value = false;
                          String s = c.programTitleController.text;
                          c.basicInformationList.forEach((val1) {
                           //  print(val1.courseName);
                            if (s == val1.programTitleBylaw) {
                              c.coursesName.add(val1.courseName);
                            }
                          });
                        }),
                  ),
                  Expanded(
                    child: DropdownMenu<String>(
                      width: MediaQuery.of(context).size.width * 0.35,
                      controller: c.courseNameController, // Controller for text input and filtering
                      enableFilter: true, // Enable filtering of items
                      requestFocusOnTap: true, // Request focus when tapped
                      label: Text(c.arabic.value?basicInformationData[2]!['ar']!:basicInformationData[2]!['en']!),
                      textStyle: TextStyle(fontWeight: FontWeight.bold),
                      inputDecorationTheme: InputDecorationTheme(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        //filled: true, // Style the input
                        //  contentPadding: EdgeInsets.symmetric(vertical: 5.0),
                      ),
                      onSelected: (String? course) {
                        c.fullDataBasic.value = true;
                        c.changeBasicInformation(course ?? '');
                      },
                      dropdownMenuEntries:
                          c.coursesName.map<DropdownMenuEntry<String>>(
                        (String course) {
                          return DropdownMenuEntry<String>(
                            value: course, // The course name
                            label: course, // Displayed text
                          );
                        },
                      ).toList(),
                    ),
                  ),
                  Expanded(
                    child: dropDownList(
                        onChanged:(val) => c.updateDate(),
                        iconData: Icons.arrow_drop_down,
                        textController: c.academicYearController,
                        itemList: academicYearData,
                        hintText: c.arabic.value?basicInformationData[4]!['ar']!:basicInformationData[4]!['en']!,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: defaultEditText(
                      onTap: () async {
                        final DateTime? picked = await showDatePicker(
                          context: context,
                          initialDate: _selectedDate ?? DateTime.now(),
                          firstDate: DateTime(2000),
                          lastDate: DateTime(2100),
                        );
                        if (picked != null) {
                          setState(() {
                            _selectedDate = picked;
                            c.course_description_approval_date_Controller.text =
                            '${picked.year}-${picked.month.toString().padLeft(2,'0')}-${picked.day.toString().padLeft(2,'0')}';
                          });
                        }
                      },
                      hintText: c.arabic.value?basicInformationData[15]!['ar']!:basicInformationData[15]!['en']!,
                      controller: c.course_description_approval_date_Controller,
                    ),
                  ),
                  Expanded(
                    child: defaultEditText(
                      hintText: c.arabic.value?basicInformationData[16]!['ar']!:basicInformationData[16]!['en']!,
                      controller: c.course_description_accreditation_body_Controller,
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 8,
              ),
              c.fullDataBasic.value
                  ? Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          // Calculate the available width and widget size
                          double widgetWidth = 300; // Width of each widget (adjust as needed)
                          int widgetsPerRow =
                              (constraints.maxWidth / widgetWidth).floor();
                          return Obx(() {
                            return Wrap(
                              spacing: 16, // Space between widgets horizontally
                              runSpacing: 16, // Space between widgets vertically
                              children: [
                                baseText(c.arabic.value?basicInformationData[13]!['ar']!:basicInformationData[13]!['en']!,
                                    c.education_system.value),
                                baseText(c.arabic.value?basicInformationData[3]!['ar']!:basicInformationData[3]!['en']!,
                                    c.courseCode.value),
                                baseText(c.arabic.value?basicInformationData[6]!['ar']!:basicInformationData[6]!['en']!,
                                    c.level.value),
                                baseText(c.arabic.value?basicInformationData[5]!['ar']!:basicInformationData[5]!['en']!,
                                    c.semester.value),
                                baseText(c.arabic.value?basicInformationData[11]!['ar']!:basicInformationData[11]!['en']!,
                                    c.dept_offering_the_course.value),
                                baseText(c.arabic.value?basicInformationData[14]!['ar']!:basicInformationData[14]!['en']!,
                                    c.course_type.value),
                                baseText(c.arabic.value?basicInformationData[12]!['ar']!:basicInformationData[12]!['en']!,
                                    '(${c.prerequisite_code}) ${c.prerequisite_name.value}'),
                                baseText(c.arabic.value?basicInformationData[7]!['ar']!:basicInformationData[7]!['en']!,
                                    c.noofcredits.value),
                                baseText(c.arabic.value?basicInformationData[8]!['ar']!:basicInformationData[8]!['en']!,
                                    c.lecture.value),
                                baseText(c.arabic.value?basicInformationData[9]!['ar']!:basicInformationData[9]!['en']!,
                                    c.tutorial.value),
                                baseText(c.arabic.value?basicInformationData[10]!['ar']!:basicInformationData[10]!['en']!,
                                    c.lab.value),
                              ].map((widget) {
                                return SizedBox(
                                  width: constraints.maxWidth / widgetsPerRow -
                                      16, // Adjust width
                                  child: widget,
                                );
                              }).toList(),
                            );
                          });
                        },
                      ),
                    )
                  : SizedBox(),
              //c.fullDataBasic.value? DynamicRowWidget():SizedBox(),
            ],
          ),
        ),
      );
    });
  }
}

Widget baseText(String s1, String s2) {
  return RichText(
    text: TextSpan(
      text: '$s1 : ', // Bold text
      style: TextStyle(
        fontWeight: FontWeight.bold,
      ),
      children: [
        TextSpan(
          text: s2, // Normal text
          style: TextStyle(
            fontWeight: FontWeight.normal,
          ),
        ),
      ],
    ),
  );
}