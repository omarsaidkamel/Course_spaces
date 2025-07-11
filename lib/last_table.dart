
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

import 'default_widget.dart';
import 'main.dart';
import 'main_data.dart';

Widget defaultLastTableText(String s,{int angle=0,double h=130,Color c = Colors.black}){
  return Container(
    alignment: Alignment.center,
    height:h,
    padding:EdgeInsets.all(5),
    child: RotatedBox(
      quarterTurns: angle,
      child: Text(
        s,
        style: TextStyle(
          color: c,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
  );
}
Future<String> lastTable(String value, BuildContext context,String realText) async {
  TextEditingController textEditingController = TextEditingController();
  textEditingController.text = '$realText';
  String result = '';
  await showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(value),
      content: TextField(
        controller: textEditingController,
        maxLines: null,
      ),
      actions: [
        TextButton(
          onPressed: () {
            result = textEditingController.text;
            Navigator.pop(context);
          },
          child: Text('Done'),
        )
      ],
    ),
  );

  return result;
}

class CourseTopicsTableVsAll extends StatelessWidget {
  CourseTopicsTableVsAll({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: c.arabic.value?TextDirection.rtl:TextDirection.ltr,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.blue,width: 2),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Obx(
              ()=> Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              defaultTextHeader(c.arabic.value?headerTitlesData[12]!['ar']!:headerTitlesData[12]!['en']!),
              const SizedBox(height: 5,),
              Table(
                defaultVerticalAlignment: TableCellVerticalAlignment.middle,
                //border: TableBorder.all(),
                columnWidths:  {
                  0: const FlexColumnWidth(1),
                  1: const FlexColumnWidth(1),
                  2: const FlexColumnWidth(3),
                  3: const FlexColumnWidth(6),
                  4: const FlexColumnWidth(5),
                },
                children: [
                  TableRow(
                      children: [
                        SizedBox(),
                        SizedBox(),
                        defaultLastTableText(c.arabic.value?headerTitlesData[4]!['ar']!.substring(3):headerTitlesData[4]!['en']!.substring(3),h: 30,c: Colors.green),
                        defaultLastTableText(c.arabic.value?headerTitlesData[8]!['ar']!.substring(3):headerTitlesData[8]!['en']!.substring(3),h: 30,c: Colors.orange),
                        defaultLastTableText(c.arabic.value?headerTitlesData[9]!['ar']!.substring(3):headerTitlesData[9]!['en']!.substring(3),h: 30,c: Colors.blue),
                      ]
                  ),
                ],
              ),
              SizedBox(height: 5,),
              Table(
                defaultVerticalAlignment: TableCellVerticalAlignment.middle,
                border: TableBorder.all(),
                columnWidths: {
                  0: FixedColumnWidth(25), // First column has a fixed width of 50 pixels
                  1: FixedColumnWidth(100), // First column has a fixed width of 50 pixels
                  for (int i = 2; i < 20; i++) i: FlexColumnWidth(2.5), // All other columns are equal
                },
                children: [
                  // Row label
                  TableRow(
                      children: [
                        defaultLastTableText(c.arabic.value?'م':'W'),
                        defaultLastTableText(c.arabic.value?'موضوعات المقرر':'Course Topics'),
                        defaultLastTableText(c.arabic.value?courseILOsData[1]!['ar']!.substring(3):courseILOsData[1]!['en']!.substring(3),angle: 3,c: Colors.green,),
                        defaultLastTableText(c.arabic.value?courseILOsData[2]!['ar']!.substring(3):courseILOsData[2]!['en']!.substring(3),angle: 3,c: Colors.green),
                        defaultLastTableText(c.arabic.value?courseILOsData[3]!['ar']!.substring(3):courseILOsData[3]!['en']!.substring(3),angle: 3,c: Colors.green),
                        defaultLastTableText(c.arabic.value?courseILOsData[4]!['ar']!.substring(3):courseILOsData[4]!['en']!.substring(3),angle: 3,c: Colors.green),
                        defaultLastTableText(c.arabic.value?strategiesAR[0]:strategiesEN[0],angle: 3,c: Colors.orange),
                        defaultLastTableText(c.arabic.value?strategiesAR[3]:strategiesEN[3],angle: 3,c: Colors.orange),
                        defaultLastTableText(c.arabic.value?strategiesAR[6]:strategiesEN[6],angle: 3,c: Colors.orange),
                        defaultLastTableText(c.arabic.value?strategiesAR[1]:strategiesEN[1],angle: 3,c: Colors.orange),
                        defaultLastTableText(c.arabic.value?strategiesAR[4]:strategiesEN[4],angle: 3,c: Colors.orange),
                        defaultLastTableText(c.arabic.value?strategiesAR[7]:strategiesEN[7],angle: 3,c: Colors.orange),
                        defaultLastTableText(c.arabic.value?strategiesAR[2]:strategiesEN[2],angle: 3,c: Colors.orange),
                        defaultLastTableText(c.arabic.value?strategiesAR[5]:strategiesEN[5],angle: 3,c: Colors.orange),
                        defaultLastTableText(c.arabic.value?strategiesAR[8]:strategiesEN[8],angle: 3,c: Colors.orange),
                        defaultLastTableText(c.arabic.value?studentAssessmentData[1]!['ar']!:studentAssessmentData[1]!['en']!,angle: 3,c: Colors.blue),
                        defaultLastTableText(c.arabic.value?studentAssessmentData[2]!['ar']!:studentAssessmentData[2]!['en']!,angle: 3,c: Colors.blue),
                        defaultLastTableText(c.arabic.value?studentAssessmentData[3]!['ar']!:studentAssessmentData[3]!['en']!,angle: 3,c: Colors.blue),
                        defaultLastTableText(c.arabic.value?studentAssessmentData[4]!['ar']!:studentAssessmentData[4]!['en']!,angle: 3,c: Colors.blue),
                        defaultLastTableText(c.arabic.value?studentAssessmentData[5]!['ar']!:studentAssessmentData[5]!['en']!,angle: 3,c: Colors.blue),
                      ]
                  ),
                  //1
                  TableRow(
                      children: [
                        Center(child: Text('1',style: TextStyle(fontWeight: FontWeight.bold),)),
                        defaultEditText(table: true,controller: c.courseTopicsController1,textLength: 300,context: context,textplace: c.arabic.value?'موضوعات المقرر (الاسبوع الاول)':'Course Topics (Week 1)'),
                        defaultEditText(table: true,controller: c.knowledgeController1,textLength: 200,context: context,textplace: c.arabic.value?'المعارف والمفاهيم (الاسبوع الاول)':'Knowledge and understanding (Week 1)'),
                        defaultEditText(table: true,controller: c.intellectualController1,textLength: 200,context: context,textplace: c.arabic.value?'المهارات الذهنية (الاسبوع الاول)':'Intellectual skills (Week 1)'),
                        defaultEditText(table: true,controller: c.professionalController1,textLength: 200,context: context,textplace: c.arabic.value?'المهارات المهنية (الاسبوع الاول)':'Professional & Practical skills (Week 1)'),
                        defaultEditText(table: true,controller: c.generalController1,textLength: 200,context: context,textplace: c.arabic.value?'المهارات العامة (الاسبوع الاول)':'General & transferable skills (Week 1)'),
                        Center(
                          child: Checkbox(
                            value: c.direct1.value,
                            onChanged: (bool? value) {
                              c.direct1.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.active1.value,
                            onChanged: (bool? value) {
                              c.active1.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.brainstorming1.value,
                            onChanged: (bool? value) {
                              c.brainstorming1.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.distance1.value,
                            onChanged: (bool? value) {
                              c.distance1.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.problem1.value,
                            onChanged: (bool? value) {
                              c.problem1.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.critical1.value,
                            onChanged: (bool? value) {
                              c.critical1.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.collaborative1.value,
                            onChanged: (bool? value) {
                              c.collaborative1.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.self1.value,
                            onChanged: (bool? value) {
                              c.self1.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.project1.value,
                            onChanged: (bool? value) {
                              c.project1.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.assignments1.value,
                            onChanged: (bool? value) {
                              c.assignments1.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.quizzes1.value,
                            onChanged: (bool? value) {
                              c.quizzes1.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.lab1.value,
                            onChanged: (bool? value) {
                              c.lab1.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.midterm1.value,
                            onChanged: (bool? value) {
                              c.midterm1.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.finalExam1.value,
                            onChanged: (bool? value) {
                              c.finalExam1.value=value!;
                            },
                          ),
                        ),
                      ]
                  ),
                  //2
                  TableRow(
                      children: [
                        Center(child: Text('2',style: TextStyle(fontWeight: FontWeight.bold),)),
                        defaultEditText(table: true,controller: c.courseTopicsController2,textLength: 300,context: context,textplace: c.arabic.value?'موضوعات المقرر (الاسبوع الثاني)':'Course Topics (Week 2)'),
                        defaultEditText(table: true,controller: c.knowledgeController2,textLength: 200,context: context,textplace: c.arabic.value?'المعارف والمفاهيم (الاسبوع الثاني)':'Knowledge and understanding (Week 2)'),
                        defaultEditText(table: true,controller: c.intellectualController2,textLength: 200,context: context,textplace: c.arabic.value?'المهارات الذهنية (الاسبوع الثاني)':'Intellectual skills (Week 2)'),
                        defaultEditText(table: true,controller: c.professionalController2,textLength: 200,context: context,textplace: c.arabic.value?'المهارات المهنية (الاسبوع الثاني)':'Professional & Practical skills (Week 2)'),
                        defaultEditText(table: true,controller: c.generalController2,textLength: 200,context: context,textplace: c.arabic.value?'المهارات العامة (الاسبوع الثاني)':'General & transferable skills (Week 2)'),
                        Center(
                          child: Checkbox(
                            value: c.direct2.value,
                            onChanged: (bool? value) {
                              c.direct2.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.active2.value,
                            onChanged: (bool? value) {
                              c.active2.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.brainstorming2.value,
                            onChanged: (bool? value) {
                              c.brainstorming2.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.distance2.value,
                            onChanged: (bool? value) {
                              c.distance2.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.problem2.value,
                            onChanged: (bool? value) {
                              c.problem2.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.critical2.value,
                            onChanged: (bool? value) {
                              c.critical2.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.collaborative2.value,
                            onChanged: (bool? value) {
                              c.collaborative2.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.self2.value,
                            onChanged: (bool? value) {
                              c.self2.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.project2.value,
                            onChanged: (bool? value) {
                              c.project2.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.assignments2.value,
                            onChanged: (bool? value) {
                              c.assignments2.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.quizzes2.value,
                            onChanged: (bool? value) {
                              c.quizzes2.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.lab2.value,
                            onChanged: (bool? value) {
                              c.lab2.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.midterm2.value,
                            onChanged: (bool? value) {
                              c.midterm2.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.finalExam2.value,
                            onChanged: (bool? value) {
                              c.finalExam2.value=value!;
                            },
                          ),
                        ),
                      ]
                  ),
                  //3
                  TableRow(
                      children: [
                        Center(child: Text('3',style: TextStyle(fontWeight: FontWeight.bold),)),
                        defaultEditText(table: true,controller: c.courseTopicsController3,textLength: 300,context: context,textplace: c.arabic.value?'موضوعات المقرر (الاسبوع الثالث)':'Course Topics (Week 3)'),
                        defaultEditText(table: true,controller: c.knowledgeController3,textLength: 200,context: context,textplace: c.arabic.value?'المعارف والمفاهيم (الاسبوع الثالث)':'Knowledge and understanding (Week 3)'),
                        defaultEditText(table: true,controller: c.intellectualController3,textLength: 200,context: context,textplace: c.arabic.value?'المهارات الذهنية (الاسبوع الثالث)':'Intellectual skills (Week 3)'),
                        defaultEditText(table: true,controller: c.professionalController3,textLength: 200,context: context,textplace: c.arabic.value?'المهارات المهنية (الاسبوع الثالث)':'Professional & Practical skills (Week 3)'),
                        defaultEditText(table: true,controller: c.generalController3,textLength: 200,context: context,textplace: c.arabic.value?'المهارات العامة (الاسبوع الثالث)':'General & transferable skills (Week 3)'),
                        Center(
                          child: Checkbox(
                            value: c.direct3.value,
                            onChanged: (bool? value) {
                              c.direct3.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.active3.value,
                            onChanged: (bool? value) {
                              c.active3.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.brainstorming3.value,
                            onChanged: (bool? value) {
                              c.brainstorming3.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.distance3.value,
                            onChanged: (bool? value) {
                              c.distance3.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.problem3.value,
                            onChanged: (bool? value) {
                              c.problem3.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.critical3.value,
                            onChanged: (bool? value) {
                              c.critical3.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.collaborative3.value,
                            onChanged: (bool? value) {
                              c.collaborative3.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.self3.value,
                            onChanged: (bool? value) {
                              c.self3.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.project3.value,
                            onChanged: (bool? value) {
                              c.project3.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.assignments3.value,
                            onChanged: (bool? value) {
                              c.assignments3.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.quizzes3.value,
                            onChanged: (bool? value) {
                              c.quizzes3.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.lab3.value,
                            onChanged: (bool? value) {
                              c.lab3.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.midterm3.value,
                            onChanged: (bool? value) {
                              c.midterm3.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.finalExam3.value,
                            onChanged: (bool? value) {
                              c.finalExam3.value=value!;
                            },
                          ),
                        ),
                      ]
                  ),
                  // 4
                  TableRow(
                      children: [
                        Center(child: Text('4',style: TextStyle(fontWeight: FontWeight.bold),)),
                        defaultEditText(table: true,controller: c.courseTopicsController4,textLength: 300,context: context,textplace: c.arabic.value?'موضوعات المقرر (الاسبوع الرابع)':'Course Topics (Week 4)'),
                        defaultEditText(table: true,controller: c.knowledgeController4,textLength: 200,context: context,textplace: c.arabic.value?'المعارف والمفاهيم (الاسبوع الرابع)':'Knowledge and understanding (Week 4)'),
                        defaultEditText(table: true,controller: c.intellectualController4,textLength: 200,context: context,textplace: c.arabic.value?'المهارات الذهنية (الاسبوع الرابع)':'Intellectual skills (Week 4)'),
                        defaultEditText(table: true,controller: c.professionalController4,textLength: 200,context: context,textplace: c.arabic.value?'المهارات المهنية (الاسبوع الرابع)':'Professional & Practical skills (Week 4)'),
                        defaultEditText(table: true,controller: c.generalController4,textLength: 200,context: context,textplace: c.arabic.value?'المهارات العامة (الاسبوع الرابع)':'General & transferable skills (Week 4)'),
                        Center(
                          child: Checkbox(
                            value: c.direct4.value,
                            onChanged: (bool? value) {
                              c.direct4.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.active4.value,
                            onChanged: (bool? value) {
                              c.active4.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.brainstorming4.value,
                            onChanged: (bool? value) {
                              c.brainstorming4.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.distance4.value,
                            onChanged: (bool? value) {
                              c.distance4.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.problem4.value,
                            onChanged: (bool? value) {
                              c.problem4.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.critical4.value,
                            onChanged: (bool? value) {
                              c.critical4.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.collaborative4.value,
                            onChanged: (bool? value) {
                              c.collaborative4.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.self4.value,
                            onChanged: (bool? value) {
                              c.self4.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.project4.value,
                            onChanged: (bool? value) {
                              c.project4.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.assignments4.value,
                            onChanged: (bool? value) {
                              c.assignments4.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.quizzes4.value,
                            onChanged: (bool? value) {
                              c.quizzes4.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.lab4.value,
                            onChanged: (bool? value) {
                              c.lab4.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.midterm4.value,
                            onChanged: (bool? value) {
                              c.midterm4.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.finalExam4.value,
                            onChanged: (bool? value) {
                              c.finalExam4.value=value!;
                            },
                          ),
                        ),
                      ]
                  ),
                  // 5
                  TableRow(
                      children: [
                        Center(child: Text('5',style: TextStyle(fontWeight: FontWeight.bold),)),
                        defaultEditText(table: true,controller: c.courseTopicsController5,textLength: 300,context: context,textplace: c.arabic.value?'موضوعات المقرر (الاسبوع الخامس)':'Course Topics (Week 5)'),
                        defaultEditText(table: true,controller: c.knowledgeController5,textLength: 200,context: context,textplace: c.arabic.value?'المعارف والمفاهيم (الاسبوع الخامس)':'Knowledge and understanding (Week 5)'),
                        defaultEditText(table: true,controller: c.intellectualController5,textLength: 200,context: context,textplace: c.arabic.value?'المهارات الذهنية (الاسبوع الخامس)':'Intellectual skills (Week 5)'),
                        defaultEditText(table: true,controller: c.professionalController5,textLength: 200,context: context,textplace: c.arabic.value?'المهارات المهنية (الاسبوع الخامس)':'Professional & Practical skills (Week 5)'),
                        defaultEditText(table: true,controller: c.generalController5,textLength: 200,context: context,textplace: c.arabic.value?'المهارات العامة (الاسبوع الخامس)':'General & transferable skills (Week 5)'),
                        Center(
                          child: Checkbox(
                            value: c.direct5.value,
                            onChanged: (bool? value) {
                              c.direct5.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.active5.value,
                            onChanged: (bool? value) {
                              c.active5.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.brainstorming5.value,
                            onChanged: (bool? value) {
                              c.brainstorming5.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.distance5.value,
                            onChanged: (bool? value) {
                              c.distance5.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.problem5.value,
                            onChanged: (bool? value) {
                              c.problem5.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.critical5.value,
                            onChanged: (bool? value) {
                              c.critical5.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.collaborative5.value,
                            onChanged: (bool? value) {
                              c.collaborative5.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.self5.value,
                            onChanged: (bool? value) {
                              c.self5.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.project5.value,
                            onChanged: (bool? value) {
                              c.project5.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.assignments5.value,
                            onChanged: (bool? value) {
                              c.assignments5.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.quizzes5.value,
                            onChanged: (bool? value) {
                              c.quizzes5.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.lab5.value,
                            onChanged: (bool? value) {
                              c.lab5.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.midterm5.value,
                            onChanged: (bool? value) {
                              c.midterm5.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.finalExam5.value,
                            onChanged: (bool? value) {
                              c.finalExam5.value=value!;
                            },
                          ),
                        ),
                      ]
                  ),
                  // 6
                  TableRow(
                      children: [
                        Center(child: Text('6',style: TextStyle(fontWeight: FontWeight.bold),)),
                        defaultEditText(table: true,controller: c.courseTopicsController6,textLength: 300,context: context,textplace: c.arabic.value?'موضوعات المقرر (الاسبوع السادس)':'Course Topics (Week 6)'),
                        defaultEditText(table: true,controller: c.knowledgeController6,textLength: 200,context: context,textplace: c.arabic.value?'المعارف والمفاهيم (الاسبوع السادس)':'Knowledge and understanding (Week 6)'),
                        defaultEditText(table: true,controller: c.intellectualController6,textLength: 200,context: context,textplace: c.arabic.value?'المهارات الذهنية (الاسبوع السادس)':'Intellectual skills (Week 6)'),
                        defaultEditText(table: true,controller: c.professionalController6,textLength: 200,context: context,textplace: c.arabic.value?'المهارات المهنية (الاسبوع السادس)':'Professional & Practical skills (Week 6)'),
                        defaultEditText(table: true,controller: c.generalController6,textLength: 200,context: context,textplace: c.arabic.value?'المهارات العامة (الاسبوع السادس)':'General & transferable skills (Week 6)'),
                        Center(
                          child: Checkbox(
                            value: c.direct6.value,
                            onChanged: (bool? value) {
                              c.direct6.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.active6.value,
                            onChanged: (bool? value) {
                              c.active6.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.brainstorming6.value,
                            onChanged: (bool? value) {
                              c.brainstorming6.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.distance6.value,
                            onChanged: (bool? value) {
                              c.distance6.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.problem6.value,
                            onChanged: (bool? value) {
                              c.problem6.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.critical6.value,
                            onChanged: (bool? value) {
                              c.critical6.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.collaborative6.value,
                            onChanged: (bool? value) {
                              c.collaborative6.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.self6.value,
                            onChanged: (bool? value) {
                              c.self6.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.project6.value,
                            onChanged: (bool? value) {
                              c.project6.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.assignments6.value,
                            onChanged: (bool? value) {
                              c.assignments6.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.quizzes6.value,
                            onChanged: (bool? value) {
                              c.quizzes6.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.lab6.value,
                            onChanged: (bool? value) {
                              c.lab6.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.midterm6.value,
                            onChanged: (bool? value) {
                              c.midterm6.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.finalExam6.value,
                            onChanged: (bool? value) {
                              c.finalExam6.value=value!;
                            },
                          ),
                        ),
                      ]
                  ),
                  // 7
                  TableRow(
                      children: [
                        Center(child: Text('7',style: TextStyle(fontWeight: FontWeight.bold),)),
                        defaultEditText(table: true,controller: c.courseTopicsController7,textLength: 300,context: context,textplace: c.arabic.value?'موضوعات المقرر (الاسبوع السابع)':'Course Topics (Week 7)'),
                        defaultEditText(table: true,controller: c.knowledgeController7,textLength: 200,context: context,textplace: c.arabic.value?'المعارف والمفاهيم (الاسبوع السابع)':'Knowledge and understanding (Week 7)'),
                        defaultEditText(table: true,controller: c.intellectualController7,textLength: 200,context: context,textplace: c.arabic.value?'المهارات الذهنية (الاسبوع السابع)':'Intellectual skills (Week 7)'),
                        defaultEditText(table: true,controller: c.professionalController7,textLength: 200,context: context,textplace: c.arabic.value?'المهارات المهنية (الاسبوع السابع)':'Professional & Practical skills (Week 7)'),
                        defaultEditText(table: true,controller: c.generalController7,textLength: 200,context: context,textplace: c.arabic.value?'المهارات العامة (الاسبوع السابع)':'General & transferable skills (Week 7)'),
                        Center(
                          child: Checkbox(
                            value: c.direct7.value,
                            onChanged: (bool? value) {
                              c.direct7.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.active7.value,
                            onChanged: (bool? value) {
                              c.active7.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.brainstorming7.value,
                            onChanged: (bool? value) {
                              c.brainstorming7.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.distance7.value,
                            onChanged: (bool? value) {
                              c.distance7.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.problem7.value,
                            onChanged: (bool? value) {
                              c.problem7.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.critical7.value,
                            onChanged: (bool? value) {
                              c.critical7.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.collaborative7.value,
                            onChanged: (bool? value) {
                              c.collaborative7.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.self7.value,
                            onChanged: (bool? value) {
                              c.self7.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.project7.value,
                            onChanged: (bool? value) {
                              c.project7.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.assignments7.value,
                            onChanged: (bool? value) {
                              c.assignments7.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.quizzes7.value,
                            onChanged: (bool? value) {
                              c.quizzes7.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.lab7.value,
                            onChanged: (bool? value) {
                              c.lab7.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.midterm7.value,
                            onChanged: (bool? value) {
                              c.midterm7.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.finalExam7.value,
                            onChanged: (bool? value) {
                              c.finalExam7.value=value!;
                            },
                          ),
                        ),
                      ]
                  ),
                ],
              ),
              Container(
                color: Colors.grey,
                width: double.infinity, // Ensures the Table takes the full screen width
                child: Table(
                  border: TableBorder.symmetric(outside: BorderSide(width: 1)),
                  children: [
                    TableRow(
                      children: [
                        Align(
                          alignment: c.arabic.value?Alignment.centerRight:Alignment.centerLeft,
                          child: Padding(
                            padding: c.arabic.value? EdgeInsets.only(right: 5.0):EdgeInsets.only(left: 5.0),
                            child: Text(
                              '8',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                        Container(
                          width: double.infinity,
                          child: Text(
                            c.arabic.value?'إمتحان الميد ترم':'Mid-Term Exam',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Table(
                defaultVerticalAlignment: TableCellVerticalAlignment.middle,
                border: TableBorder.all(),
                columnWidths: {
                  0: FixedColumnWidth(25), // First column has a fixed width of 50 pixels
                  1: FixedColumnWidth(100), // First column has a fixed width of 50 pixels
                  for (int i = 2; i < 20; i++) i: FlexColumnWidth(2.5), // All other columns are equal
                },
                children: [
                  //9
                  TableRow(
                      children: [
                        Center(child: Text('9',style: TextStyle(fontWeight: FontWeight.bold),)),
                        defaultEditText(table: true,controller: c.courseTopicsController9,textLength: 300,context: context,textplace: c.arabic.value?'موضوعات المقرر (الاسبوع التاسع)':'Course Topics (Week 9)'),
                        defaultEditText(table: true,controller: c.knowledgeController9,textLength: 200,context: context,textplace: c.arabic.value?'المعارف والمفاهيم (الاسبوع التاسع)':'Knowledge and understanding (Week 9)'),
                        defaultEditText(table: true,controller: c.intellectualController9,textLength: 200,context: context,textplace: c.arabic.value?'المهارات الذهنية (الاسبوع التاسع)':'Intellectual skills (Week 9)'),
                        defaultEditText(table: true,controller: c.professionalController9,textLength: 200,context: context,textplace: c.arabic.value?'المهارات المهنية (الاسبوع التاسع)':'Professional & Practical skills (Week 9)'),
                        defaultEditText(table: true,controller: c.generalController9,textLength: 200,context: context,textplace: c.arabic.value?'المهارات العامة (الاسبوع التاسع)':'General & transferable skills (Week 9)'),
                        Center(
                          child: Checkbox(
                            value: c.direct9.value,
                            onChanged: (bool? value) {
                              c.direct9.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.active9.value,
                            onChanged: (bool? value) {
                              c.active9.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.brainstorming9.value,
                            onChanged: (bool? value) {
                              c.brainstorming9.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.distance9.value,
                            onChanged: (bool? value) {
                              c.distance9.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.problem9.value,
                            onChanged: (bool? value) {
                              c.problem9.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.critical9.value,
                            onChanged: (bool? value) {
                              c.critical9.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.collaborative9.value,
                            onChanged: (bool? value) {
                              c.collaborative9.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.self9.value,
                            onChanged: (bool? value) {
                              c.self9.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.project9.value,
                            onChanged: (bool? value) {
                              c.project9.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.assignments9.value,
                            onChanged: (bool? value) {
                              c.assignments9.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.quizzes9.value,
                            onChanged: (bool? value) {
                              c.quizzes9.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.lab9.value,
                            onChanged: (bool? value) {
                              c.lab9.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.midterm9.value,
                            onChanged: (bool? value) {
                              c.midterm9.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.finalExam9.value,
                            onChanged: (bool? value) {
                              c.finalExam9.value=value!;
                            },
                          ),
                        ),
                      ]
                  ),
                  //10
                  TableRow(
                      children: [
                        Center(child: Text('10',style: TextStyle(fontWeight: FontWeight.bold),)),
                        defaultEditText(table: true,controller: c.courseTopicsController10,textLength: 300,context: context,textplace: c.arabic.value?'موضوعات المقرر (الاسبوع العاشر)':'Course Topics (Week 10)'),
                        defaultEditText(table: true,controller: c.knowledgeController10,textLength: 200,context: context,textplace: c.arabic.value?'المعارف والمفاهيم (الاسبوع العاشر)':'Knowledge and understanding (Week 10)'),
                        defaultEditText(table: true,controller: c.intellectualController10,textLength: 200,context: context,textplace: c.arabic.value?'المهارات الذهنية (الاسبوع العاشر)':'Intellectual skills (Week 10)'),
                        defaultEditText(table: true,controller: c.professionalController10,textLength: 200,context: context,textplace: c.arabic.value?'المهارات المهنية (الاسبوع العاشر)':'Professional & Practical skills (Week 10)'),
                        defaultEditText(table: true,controller: c.generalController10,textLength: 200,context: context,textplace: c.arabic.value?'المهارات العامة (الاسبوع العاشر)':'General & transferable skills (Week 10)'),
                        Center(
                          child: Checkbox(
                            value: c.direct10.value,
                            onChanged: (bool? value) {
                              c.direct10.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.active10.value,
                            onChanged: (bool? value) {
                              c.active10.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.brainstorming10.value,
                            onChanged: (bool? value) {
                              c.brainstorming10.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.distance10.value,
                            onChanged: (bool? value) {
                              c.distance10.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.problem10.value,
                            onChanged: (bool? value) {
                              c.problem10.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.critical10.value,
                            onChanged: (bool? value) {
                              c.critical10.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.collaborative10.value,
                            onChanged: (bool? value) {
                              c.collaborative10.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.self10.value,
                            onChanged: (bool? value) {
                              c.self10.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.project10.value,
                            onChanged: (bool? value) {
                              c.project10.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.assignments10.value,
                            onChanged: (bool? value) {
                              c.assignments10.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.quizzes10.value,
                            onChanged: (bool? value) {
                              c.quizzes10.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.lab10.value,
                            onChanged: (bool? value) {
                              c.lab10.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.midterm10.value,
                            onChanged: (bool? value) {
                              c.midterm10.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.finalExam10.value,
                            onChanged: (bool? value) {
                              c.finalExam10.value=value!;
                            },
                          ),
                        ),
                      ]
                  ),
                  //11
                  TableRow(
                      children: [
                        Center(child: Text('11',style: TextStyle(fontWeight: FontWeight.bold),)),
                        defaultEditText(table: true,controller: c.courseTopicsController11,textLength: 300,context: context,textplace: c.arabic.value?'موضوعات المقرر (الاسبوع الحادي عشر)':'Course Topics (Week 11)'),
                        defaultEditText(table: true,controller: c.knowledgeController11,textLength: 200,context: context,textplace: c.arabic.value?'المعارف والمفاهيم (الاسبوع الحادي عشر)':'Knowledge and understanding (Week 11)'),
                        defaultEditText(table: true,controller: c.intellectualController11,textLength: 200,context: context,textplace: c.arabic.value?'المهارات الذهنية (الاسبوع الحادي عشر)':'Intellectual skills (Week 11)'),
                        defaultEditText(table: true,controller: c.professionalController11,textLength: 200,context: context,textplace: c.arabic.value?'المهارات المهنية (الاسبوع الحادي عشر)':'Professional & Practical skills (Week 11)'),
                        defaultEditText(table: true,controller: c.generalController11,textLength: 200,context: context,textplace: c.arabic.value?'المهارات العامة (الاسبوع الحادي عشر)':'General & transferable skills (Week 11)'),
                        Center(
                          child: Checkbox(
                            value: c.direct11.value,
                            onChanged: (bool? value) {
                              c.direct11.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.active11.value,
                            onChanged: (bool? value) {
                              c.active11.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.brainstorming11.value,
                            onChanged: (bool? value) {
                              c.brainstorming11.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.distance11.value,
                            onChanged: (bool? value) {
                              c.distance11.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.problem11.value,
                            onChanged: (bool? value) {
                              c.problem11.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.critical11.value,
                            onChanged: (bool? value) {
                              c.critical11.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.collaborative11.value,
                            onChanged: (bool? value) {
                              c.collaborative11.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.self11.value,
                            onChanged: (bool? value) {
                              c.self11.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.project11.value,
                            onChanged: (bool? value) {
                              c.project11.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.assignments11.value,
                            onChanged: (bool? value) {
                              c.assignments11.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.quizzes11.value,
                            onChanged: (bool? value) {
                              c.quizzes11.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.lab11.value,
                            onChanged: (bool? value) {
                              c.lab11.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.midterm11.value,
                            onChanged: (bool? value) {
                              c.midterm11.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.finalExam11.value,
                            onChanged: (bool? value) {
                              c.finalExam11.value=value!;
                            },
                          ),
                        ),
                      ]
                  ),
                  // 12
                  TableRow(
                      children: [
                        Center(child: Text('12',style: TextStyle(fontWeight: FontWeight.bold),)),
                        defaultEditText(table: true,controller: c.courseTopicsController12,textLength: 300,context: context,textplace: c.arabic.value?'موضوعات المقرر (الاسبوع الثاني عشر)':'Course Topics (Week 12)'),
                        defaultEditText(table: true,controller: c.knowledgeController12,textLength: 200,context: context,textplace: c.arabic.value?'المعارف والمفاهيم (الاسبوع الثاني عشر)':'Knowledge and understanding (Week 12)'),
                        defaultEditText(table: true,controller: c.intellectualController12,textLength: 200,context: context,textplace: c.arabic.value?'المهارات الذهنية (الاسبوع الثاني عشر)':'Intellectual skills (Week 12)'),
                        defaultEditText(table: true,controller: c.professionalController12,textLength: 200,context: context,textplace: c.arabic.value?'المهارات المهنية (الاسبوع الثاني عشر)':'Professional & Practical skills (Week 12)'),
                        defaultEditText(table: true,controller: c.generalController12,textLength: 200,context: context,textplace: c.arabic.value?'المهارات العامة (الاسبوع الثاني عشر)':'General & transferable skills (Week 12)'),
                        Center(
                          child: Checkbox(
                            value: c.direct12.value,
                            onChanged: (bool? value) {
                              c.direct12.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.active12.value,
                            onChanged: (bool? value) {
                              c.active12.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.brainstorming12.value,
                            onChanged: (bool? value) {
                              c.brainstorming12.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.distance12.value,
                            onChanged: (bool? value) {
                              c.distance12.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.problem12.value,
                            onChanged: (bool? value) {
                              c.problem12.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.critical12.value,
                            onChanged: (bool? value) {
                              c.critical12.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.collaborative12.value,
                            onChanged: (bool? value) {
                              c.collaborative12.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.self12.value,
                            onChanged: (bool? value) {
                              c.self12.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.project12.value,
                            onChanged: (bool? value) {
                              c.project12.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.assignments12.value,
                            onChanged: (bool? value) {
                              c.assignments12.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.quizzes12.value,
                            onChanged: (bool? value) {
                              c.quizzes12.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.lab12.value,
                            onChanged: (bool? value) {
                              c.lab12.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.midterm12.value,
                            onChanged: (bool? value) {
                              c.midterm12.value=value!;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.finalExam12.value,
                            onChanged: (bool? value) {
                              c.finalExam12.value=value!;
                            },
                          ),
                        ),
                      ]
                  ),
                ],
              ),
              Container(
                color: Colors.grey,
                width: double.infinity, // Ensures the Table takes the full screen width
                child: Table(
                  border: TableBorder.symmetric(outside: BorderSide(width: 1)),
                  children: [
                    TableRow(
                      children: [
                        Align(
                          alignment: c.arabic.value?Alignment.centerRight:Alignment.centerLeft,
                          child: Padding(
                            padding: c.arabic.value? EdgeInsets.only(right: 5.0):EdgeInsets.only(left: 5.0),
                            child: Text(
                              '13',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                        Container(
                          width: double.infinity,
                          child: Text(
                            c.arabic.value?'مراجعة أونلاين':'Online revision',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Table(
                defaultVerticalAlignment: TableCellVerticalAlignment.middle,
                border: TableBorder.all(),
                columnWidths: {
                  0: FixedColumnWidth(25), // First column has a fixed width of 50 pixels
                  1: FixedColumnWidth(100), // First column has a fixed width of 50 pixels
                  for (int i = 2; i < 20; i++) i: FlexColumnWidth(2.5), // All other columns are equal
                },
                children: [
                  TableRow(
                      children: [
                        Center(child: Text('*',style: TextStyle(fontWeight: FontWeight.bold),)),
                        Container(alignment: Alignment.center,child: Text(c.arabic.value?'اختر الكل':'Select All'),width: 30,height: 30,),
                        Container(color: Colors.grey,width: 30,height: 30,),
                        Container(color: Colors.grey,width: 30,height: 30,),
                        Container(color: Colors.grey,width: 30,height: 30,),
                        Container(color: Colors.grey,width: 30,height: 30,),
                        Center(
                          child: Checkbox(
                            value: c.allDirect.value,
                            onChanged: (bool? value) {
                              c.allDirect.value=value!;
                              c.direct1.value=value;
                              c.direct2.value=value;
                              c.direct3.value=value;
                              c.direct4.value=value;
                              c.direct5.value=value;
                              c.direct6.value=value;
                              c.direct7.value=value;
                              c.direct9.value=value;
                              c.direct10.value=value;
                              c.direct11.value=value;
                              c.direct12.value=value;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.allActive.value,
                            onChanged: (bool? value) {
                              c.allActive.value=value!;
                              c.active1.value=value;
                              c.active2.value=value;
                              c.active3.value=value;
                              c.active4.value=value;
                              c.active5.value=value;
                              c.active6.value=value;
                              c.active7.value=value;
                              c.active9.value=value;
                              c.active10.value=value;
                              c.active11.value=value;
                              c.active12.value=value;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.allBrainstorming.value,
                            onChanged: (bool? value) {
                              c.allBrainstorming.value=value!;
                              c.brainstorming1.value=value;
                              c.brainstorming2.value=value;
                              c.brainstorming3.value=value;
                              c.brainstorming4.value=value;
                              c.brainstorming5.value=value;
                              c.brainstorming6.value=value;
                              c.brainstorming7.value=value;
                              c.brainstorming9.value=value;
                              c.brainstorming10.value=value;
                              c.brainstorming11.value=value;
                              c.brainstorming12.value=value;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.allDistance.value,
                            onChanged: (bool? value) {
                              c.allDistance.value=value!;
                              c.distance1.value=value!;
                              c.distance2.value=value;
                              c.distance3.value=value;
                              c.distance4.value=value;
                              c.distance5.value=value;
                              c.distance6.value=value;
                              c.distance7.value=value;
                              c.distance9.value=value;
                              c.distance10.value=value;
                              c.distance11.value=value;
                              c.distance12.value=value;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.allProblem.value,
                            onChanged: (bool? value) {
                              c.allProblem.value=value!;
                              c.problem1.value=value!;
                              c.problem2.value=value;
                              c.problem3.value=value;
                              c.problem4.value=value;
                              c.problem5.value=value;
                              c.problem6.value=value;
                              c.problem7.value=value;
                              c.problem9.value=value;
                              c.problem10.value=value;
                              c.problem11.value=value;
                              c.problem12.value=value;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.allCritical.value,
                            onChanged: (bool? value) {
                              c.allCritical.value=value!;
                              c.critical1.value=value;
                              c.critical2.value=value;
                              c.critical3.value=value;
                              c.critical4.value=value;
                              c.critical5.value=value;
                              c.critical6.value=value;
                              c.critical7.value=value;
                              c.critical9.value=value;
                              c.critical10.value=value;
                              c.critical11.value=value;
                              c.critical12.value=value;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.allCollaborative.value,
                            onChanged: (bool? value) {
                              c.allCollaborative.value=value!;
                              c.collaborative1.value=value;
                              c.collaborative2.value=value;
                              c.collaborative3.value=value;
                              c.collaborative4.value=value;
                              c.collaborative5.value=value;
                              c.collaborative6.value=value;
                              c.collaborative7.value=value;
                              c.collaborative9.value=value;
                              c.collaborative10.value=value;
                              c.collaborative11.value=value;
                              c.collaborative12.value=value;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.allSelf.value,
                            onChanged: (bool? value) {
                              c.allSelf.value=value!;
                              c.self1.value=value;
                              c.self2.value=value;
                              c.self3.value=value;
                              c.self4.value=value;
                              c.self5.value=value;
                              c.self6.value=value;
                              c.self7.value=value;
                              c.self9.value=value;
                              c.self10.value=value;
                              c.self11.value=value;
                              c.self12.value=value;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.allProject.value,
                            onChanged: (bool? value) {
                              c.allProject.value=value!;
                              c.project1.value=value;
                              c.project2.value=value;
                              c.project3.value=value;
                              c.project4.value=value;
                              c.project5.value=value;
                              c.project6.value=value;
                              c.project7.value=value;
                              c.project9.value=value;
                              c.project10.value=value;
                              c.project11.value=value;
                              c.project12.value=value;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.allAssignments.value,
                            onChanged: (bool? value) {
                              c.allAssignments.value=value!;
                              c.assignments1.value=value;
                              c.assignments2.value=value;
                              c.assignments3.value=value;
                              c.assignments4.value=value;
                              c.assignments5.value=value;
                              c.assignments6.value=value;
                              c.assignments7.value=value;
                              c.assignments9.value=value;
                              c.assignments10.value=value;
                              c.assignments11.value=value;
                              c.assignments12.value=value;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.allQuizzes.value,
                            onChanged: (bool? value) {
                              c.allQuizzes.value=value!;
                              c.quizzes1.value=value;
                              c.quizzes2.value=value;
                              c.quizzes3.value=value;
                              c.quizzes4.value=value;
                              c.quizzes5.value=value;
                              c.quizzes6.value=value;
                              c.quizzes7.value=value;
                              c.quizzes9.value=value;
                              c.quizzes10.value=value;
                              c.quizzes11.value=value;
                              c.quizzes12.value=value;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.allLab.value,
                            onChanged: (bool? value) {
                              c.allLab.value=value!;
                              c.lab1.value=value;
                              c.lab2.value=value;
                              c.lab3.value=value;
                              c.lab4.value=value;
                              c.lab5.value=value;
                              c.lab6.value=value;
                              c.lab7.value=value;
                              c.lab9.value=value;
                              c.lab10.value=value;
                              c.lab11.value=value;
                              c.lab12.value=value;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.allMidterm.value,
                            onChanged: (bool? value) {
                              c.allMidterm.value=value!;
                              c.midterm1.value=value;
                              c.midterm2.value=value;
                              c.midterm3.value=value;
                              c.midterm4.value=value;
                              c.midterm5.value=value;
                              c.midterm6.value=value;
                              c.midterm7.value=value;
                              c.midterm9.value=value;
                              c.midterm10.value=value;
                              c.midterm11.value=value;
                              c.midterm12.value=value;
                            },
                          ),
                        ),
                        Center(
                          child: Checkbox(
                            value: c.allFinalExam.value,
                            onChanged: (bool? value) {
                              c.allFinalExam.value=value!;
                              c.finalExam1.value=value;
                              c.finalExam2.value=value;
                              c.finalExam3.value=value;
                              c.finalExam4.value=value;
                              c.finalExam5.value=value;
                              c.finalExam6.value=value;
                              c.finalExam7.value=value;
                              c.finalExam9.value=value;
                              c.finalExam10.value=value;
                              c.finalExam11.value=value;
                              c.finalExam12.value=value;
                            },
                          ),
                        ),
                      ]
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}