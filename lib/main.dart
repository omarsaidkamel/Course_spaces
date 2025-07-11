import 'package:coursespecs/default_widget.dart';
import 'package:coursespecs/g_s_data.dart';
import 'package:coursespecs/main_data.dart';
import 'package:coursespecs/topictable.dart';
import 'package:coursespecs/word_en.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

import 'basic_information_model.dart';
import 'basic_information_widget.dart';
import 'controller.dart';
import 'form_class.dart';
import 'form_list.dart';
import 'last_table.dart';

void main() {
  runApp(const CourseFormApp());
}

class CourseFormApp extends StatelessWidget {
  const CourseFormApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      home: CourseFormScreen(),
    );
  }
}

final Controller c = Get.put(Controller());

class CourseFormScreen extends StatefulWidget {
  CourseFormScreen({super.key});

  @override
  State<CourseFormScreen> createState() => _CourseFormScreenState();
}

class _CourseFormScreenState extends State<CourseFormScreen> {
  late Map<String,String> s;
  bool submit = false;
  List<CourseForm> courses=[];
  final _formKey = GlobalKey<FormState>();
  String connectPath = 'https://obourinstitutes.com/courses/connect.php';
  //'http://localhost:8080//connect.php';
  String basicInformationPath = 'https://obourinstitutes.com/courses/basicinformation.php';
//'http://localhost:8080//basicinformation.php';
  String ctVSAllPath = 'https://obourinstitutes.com/courses/ctVSAlll.php';
  String ctVSAllPath1 = 'https://obourinstitutes.com/courses/ctVSAll1.php';
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    fetchCourses(basicInformationPath).then((val) {
      c.basicInformationList =
          val!.map((json) => BasicInformation.fromJson(json)).toList();
      for (var val in c.basicInformationList) {
        if (!programTitleDataEN.contains(val.programTitleBylaw)) {
          programTitleDataEN.add(val.programTitleBylaw);
        }
      }
    }).catchError((e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('basicInformationPath $e')),
      );
    });
    fetchCourses(connectPath).then((val1){
      setState(() {
        courses =  val1!.map((json) => CourseForm.fromJson(json)).toList();
      });
    }).catchError((e){
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('connectPath $e')),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    TextEditingController controller = TextEditingController();
    return Obx(() {
      return Scaffold(
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: c.listPage.value,
          onTap: (val) {
            if(val==1){
              if(c.listPage.value==0){
                showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return AlertDialog(
                      title: Text('Enter Your Code'),
                      content: Container(
                          width: 150,
                          child: defaultEditText(
                            hintText: 'Code',
                            controller: controller,
                          ),
                      ),
                      actions: [
                        TextButton(
                          onPressed: () {
                            if(controller.text.isNotEmpty){
                              for(var x in usersData){
                                if(controller.text.trim() == x['code']){
                                  s=x;
                                  c.listPage.value = 1;
                                }
                              }
                            }
                            Navigator.of(context).pop(); // Close the dialog
                          },
                          child: Text("OK"),
                        ),
                      ],
                    );
                  },
                );
              }
            }
            else {
              c.listPage.value=0;
            }
          },
          items: [
            BottomNavigationBarItem(
                icon: Icon(Icons.medical_information_outlined),
                label: c.arabic.value ? 'انشاء مادة' : 'Course Form'),
            BottomNavigationBarItem(
                icon: Icon(Icons.list),
                label: c.arabic.value ? 'قائمة المواد' : 'Course List'),
          ],
        ),
        appBar: AppBar(
          title: defaultTextHeader(
            color: Colors.black,
            c.listPage.value == 0
                ? c.arabic.value
                    ? '${c.courseSpecsYear} ${headerTitlesData[1]!['ar']!}'
                    : '${headerTitlesData[1]!['en']} ${c.courseSpecsYear}'
                : c.arabic.value
                    ? 'قائمة المواد'
                    : 'Cources List',
          ),
          actions: [
            c.listPage.value == 0
                ? TextButton(
                    onPressed: () {
                      c.arabic.value = !c.arabic.value;
                    },
                    child: Text(c.arabic.value ? 'EN' : 'AR'))
                : SizedBox(),
          ],
          centerTitle: true,
        ),
        body: c.listPage.value == 1
            ? CourseListPage(item:s)
            : SingleChildScrollView(
                padding: EdgeInsets.only(
                    left: MediaQuery.of(context).size.width * 0.02,
                    right: MediaQuery.of(context).size.width * 0.02,
                    bottom: 50),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Basicinformationwidget(),
                      const SizedBox(height: 10),
                      courseContentWidget(context),
                      /*const SizedBox(height: 10),
                      courseAimsWidget(context),*/
                      const SizedBox(height: 10),
                      courseILOSWidget(context),
                      const SizedBox(height: 10),
                    TopicTable(),
                    /*  CourseOutlineTable(),
                      /* CourseTopicsTable(),*/
                      (c.number(c.lab.value) + c.number(c.tutorial.value) > 0)
                          ? Column(
                              children: [
                                const SizedBox(height: 10),
                                labTable(),
                              ],
                            )
                          : SizedBox(),
*/
                      /* CourseTopicsTable(),*/
                      const SizedBox(height: 10),
                      TeachingStrategiesTable(),
                      const SizedBox(height: 10),
                      AssessmntTable(),
                      const SizedBox(height: 10),
                      textBooksAndReferencesWidget(context),
                     /* const SizedBox(height: 10),
                      CourseTopicsTableVsAll(),*/
                      const SizedBox(height: 10),
                      Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              width: 320,
                              child: defaultEditText(
                                controller: c.courseLecturerController,
                                hintText: c.arabic.value
                                    ? 'أستاذ المقرر'
                                    : 'Course Lecturer',
                              ),
                            ),
                            SizedBox(
                              height: 5,
                            ),
                            c.arabic.value
                                ? Text(
                                    'رئيس البرنامج: ${c.director}',
                                    textDirection: TextDirection.rtl,
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  )
                                : Text(
                                    'Head of Program (HOP): ${c.director}',
                                    style:
                                        TextStyle(fontWeight: FontWeight.bold),
                                  ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                      Center(
                        child: submit==false ? ElevatedButton(
                          onPressed: () {
                            setState(() {
                            submit=true;
                            });
                            if (_formKey.currentState!.validate() && c.cheekBox.value != 0 && c.courseCode.value != '') {
                              if(c.insert.value==true){
                                  final String year   = c.academicYearController.text.trim();
                                  final String code   = c.courseCode.value.trim();
                                  final String name   = c.courseNameController.text.trim();
                                  final alreadyThere = courses.any((course) =>
                                  course.academicyear == year &&
                                      course.courseCode     == code &&
                                      course.courseName     == name
                                  );

                                  if (alreadyThere) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(content: Text('هذا المقرر موجود بالفعل للعام الدراسي والكود والاسم المدخلين'))
                                    );
                                  } else {
                                    try{
                                      addAllData(ctVSAllPath,ctVSAllPath1,connectPath).then((val){
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(content: Text('All Data Submitted Successfully')),
                                        );
                                        setState(() {
                                          submit=false;
                                        });
                                      });
                                    }
                                    catch(e){
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(content: Text('ALLInsert- $e')),
                                      );
                                      setState(() {
                                        submit=false;
                                      });
                                    }
                                  }
                               /*try{

                                 addCTvsAll(ctVSAllPath).then((val) {
                                   addCTvsAll1(ctVSAllPath1).then((val) {
                                     addCourse(connectPath).then((val) {

                                       ScaffoldMessenger.of(context).showSnackBar(
                                         SnackBar(
                                             content: Text(c.arabic.value
                                                 ? 'تمت العملية بنجاح'
                                                 : 'Form submitted successfully!')),
                                       );
                                     }).catchError((e) {
                                       ScaffoldMessenger.of(context).showSnackBar(
                                         SnackBar(
                                             content: Text('main addcourse $e')),
                                       );
                                     });
                                   }).catchError((e) {
                                     ScaffoldMessenger.of(context).showSnackBar(
                                       SnackBar(content: Text('main addctv1$e')),
                                     );
                                   });
                                 }).catchError((e) {
                                   ScaffoldMessenger.of(context).showSnackBar(
                                     SnackBar(content: Text('main addctv$e')),
                                   );
                                 });
                               }
                               catch(e){
                                 ScaffoldMessenger.of(context).showSnackBar(
                                   SnackBar(content: Text('ALL- $e')),
                                 );
                               }*/
                              }
                              else{
                                  updateAllData(ctVSAllPath,ctVSAllPath1,connectPath).then((val){
                                    setState(() {
                                      submit=false;
                                    });
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(content: Text('The Data submitted successfully')),
                                    );
                                  }).catchError((e){
                                    setState(() {
                                      submit=false;
                                    });
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(content: Text('ALLUpdate- $e')),
                                    );
                                  });
                              }
                            }
                            else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                    content: Text(
                                        textDirection: c.arabic.value
                                            ? TextDirection.rtl
                                            : TextDirection.ltr,
                                        c.arabic.value
                                            ? 'يوجد بيانات جيب ملئها'
                                            : 'There are data missing !')),
                              );
                              setState(() {
                                submit=false;
                              });
                            }
                          },
                          child: const Text('Submit'),
                        ): CircularProgressIndicator(),
                      ),
                    ],
                  ),
                ),
              ),
      );
    });
  }
}

class TeachingStrategiesTable extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Obx(() {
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
                  ? headerTitlesData[8]!['ar']!
                  : headerTitlesData[8]!['en']!),
              const SizedBox(
                height: 15,
              ),
              Table(
                border: TableBorder.all(),
                children: List.generate(3, (index) {
                  if (index == 0) {
                    return TableRow(children: [
                      CheckboxListTile(
                        value: c.c1.value,
                        onChanged: (bool? value) {
                          c.c1.value = value!;
                          if (c.c1.value) {
                            c.cheekBox.value++;
                          } else {
                            c.cheekBox.value--;
                          }
                        },
                        title: defaultTextTeachingStrategiesTable(
                            c.arabic.value ? strategiesAR[0] : strategiesEN[0]),
                      ),
                      CheckboxListTile(
                        value: c.c2.value,
                        onChanged: (bool? value) {
                          c.c2.value = value!;
                          if (c.c2.value) {
                            c.cheekBox.value++;
                          } else {
                            c.cheekBox.value--;
                          }
                        },
                        title: defaultTextTeachingStrategiesTable(
                            c.arabic.value ? strategiesAR[1] : strategiesEN[1]),
                      ),
                      CheckboxListTile(
                        value: c.c3.value,
                        onChanged: (bool? value) {
                          c.c3.value = value!;
                          if (c.c3.value) {
                            c.cheekBox.value++;
                          } else {
                            c.cheekBox.value--;
                          }
                        },
                        title: defaultTextTeachingStrategiesTable(
                            c.arabic.value ? strategiesAR[2] : strategiesEN[2]),
                      ),
                    ]);
                  }
                  if (index == 1) {
                    return TableRow(children: [
                      CheckboxListTile(
                        value: c.c4.value,
                        onChanged: (bool? value) {
                          c.c4.value = value!;
                          if (c.c4.value) {
                            c.cheekBox.value++;
                          } else {
                            c.cheekBox.value--;
                          }
                        },
                        title: defaultTextTeachingStrategiesTable(
                            c.arabic.value ? strategiesAR[3] : strategiesEN[3]),
                      ),
                      CheckboxListTile(
                        value: c.c5.value,
                        onChanged: (bool? value) {
                          c.c5.value = value!;
                          if (c.c5.value) {
                            c.cheekBox.value++;
                          } else {
                            c.cheekBox.value--;
                          }
                        },
                        title: defaultTextTeachingStrategiesTable(
                            c.arabic.value ? strategiesAR[4] : strategiesEN[4]),
                      ),
                      CheckboxListTile(
                        value: c.c6.value,
                        onChanged: (bool? value) {
                          c.c6.value = value!;
                          if (c.c6.value) {
                            c.cheekBox.value++;
                          } else {
                            c.cheekBox.value--;
                          }
                        },
                        title: defaultTextTeachingStrategiesTable(
                            c.arabic.value ? strategiesAR[5] : strategiesEN[5]),
                      ),
                    ]);
                  } else {
                    return TableRow(children: [
                      CheckboxListTile(
                        value: c.c7.value,
                        onChanged: (bool? value) {
                          c.c7.value = value!;
                          if (c.c7.value) {
                            c.cheekBox.value++;
                          } else {
                            c.cheekBox.value--;
                          }
                        },
                        title: defaultTextTeachingStrategiesTable(
                            c.arabic.value ? strategiesAR[6] : strategiesEN[6]),
                      ),
                      CheckboxListTile(
                        value: c.c8.value,
                        onChanged: (bool? value) {
                          c.c8.value = value!;
                          if (c.c8.value) {
                            c.cheekBox.value++;
                          } else {
                            c.cheekBox.value--;
                          }
                        },
                        title: defaultTextTeachingStrategiesTable(
                            c.arabic.value ? strategiesAR[7] : strategiesEN[7]),
                      ),
                      CheckboxListTile(
                        value: c.c9.value,
                        onChanged: (bool? value) {
                          c.c9.value = value!;
                          if (c.c9.value) {
                            c.cheekBox.value++;
                          } else {
                            c.cheekBox.value--;
                          }
                        },
                        title: defaultTextTeachingStrategiesTable(
                            c.arabic.value ? strategiesAR[8] : strategiesEN[8]),
                      ),
                    ]);
                  }
                }),
              ),
              // const SizedBox(height: 5,),
              // Opacity(opacity:c.cheekBox.value>0?1:0,child: Text(c.arabic.value?'يجب اختيار واحدة علي الاقل':'At least select one',style: const TextStyle(color: Colors.red,),)),
            ],
          ),
        ),
      );
    });
  }
}

Widget courseAimsWidget(BuildContext context) {
  return Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      border: Border.all(
        color: Colors.blue,
        width: 2,
      ),
      borderRadius: BorderRadius.circular(12),
    ),
    child: Column(
      crossAxisAlignment:
          c.arabic.value ? CrossAxisAlignment.end : CrossAxisAlignment.start,
      children: [
        defaultTextHeader(
          c.arabic.value
              ? headerTitlesData[3]!['ar']!
              : headerTitlesData[3]!['en']!,
        ),
        Row(
          children: [
            const SizedBox(),
            bigTextField(
                '-',
                '(فضلاً التأكد من ربط أهداف المقرر بمحتوى المقرر فى موضوعات التدريس)',
                context,
                c.courseAimsController),
          ],
        ),
      ],
    ),
  );
}

class BulletFormatter extends TextInputFormatter {
  String s;
  BulletFormatter(this.s);
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    // Check if Enter key (newline) is pressed
    if (newValue.text.endsWith('\n')) {
      // Append bullet and newline to the text
      String updatedText = newValue.text;
      if (s == '-') {
        updatedText = '${newValue.text}- ';
      } else if (s != '') {
        updatedText = '${newValue.text}$s${c.length2.value + 1}- ';
      }
      return TextEditingValue(
        text: updatedText,
        selection: TextSelection.collapsed(offset: updatedText.length),
      );
    }
    return newValue;
  }
}

Widget bigTextField(String insideText, String hintText, BuildContext context,
    TextEditingController controller) {
  FocusNode focusNode = FocusNode();
  return Expanded(
    child: Directionality(
        textDirection: c.arabic.value ? TextDirection.rtl : TextDirection.ltr,
        child: Obx(() {
          return Padding(
            padding: const EdgeInsets.all(5.0),
            child: TextFormField(
              onTap: () {
                c.length2.value = controller.text.split('\n').length;
                if (controller.text == '' && insideText == '-')
                  controller.text = insideText;
                if (controller.text == '' &&
                    insideText != '-' &&
                    insideText != '') controller.text = '${insideText}1- ';
              },
              focusNode: focusNode,
              controller: controller,
              keyboardType: TextInputType.multiline,
              maxLines: null, // Allow unlimited lines
              textInputAction: TextInputAction.newline,
              decoration: InputDecoration(
                label: Text(
                  hintText,
                  textDirection:
                      c.arabic.value ? TextDirection.rtl : TextDirection.ltr,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15.0),
                ),
                suffixIcon: IconButton(
                  onPressed: () {
                    controller.clear();
                  },
                  icon: const Icon(Icons.cancel_outlined),
                ),
              ),
              inputFormatters: [
                BulletFormatter(
                    insideText), // Custom Formatter to handle Enter Key
              ],
              onChanged: (text) {
                c.length2.value = text.split('\n').length;
              },
              onFieldSubmitted: (val) {
                focusNode.hasFocus;
              },
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return c.arabic.value
                      ? 'الرجاء ادخال البيانات'
                      : 'Fill The Empty Data';
                }
                return null;
              },
            ),
          );
        })),
  );
}

Widget courseILOSWidget(BuildContext context) {
  return Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      border: Border.all(
        color: Colors.blue,
        width: 2,
      ),
      borderRadius: BorderRadius.circular(12),
    ),
    child: Column(
      crossAxisAlignment:
          c.arabic.value ? CrossAxisAlignment.end : CrossAxisAlignment.start,
      children: [
        defaultTextHeader(
          c.arabic.value
              ? headerTitlesData[4]!['ar']!
              : headerTitlesData[4]!['en']!,
        ),
        Padding(
          padding: const EdgeInsets.all(10.0),
          child: Text(
            c.arabic.value
                ? headerTitlesData[5]!['ar']!
                : headerTitlesData[5]!['en']!,
          ),
        ),
        Row(
          children: [
            bigTextField(
                'a',
                c.arabic.value
                    ? courseILOsData[1]!['ar']!
                    : courseILOsData[1]!['en']!,
                context,
                c.knowledgeAndUnderstandingController),
            //defaultEditText(lines: 3,hintText: c.arabic.value?courseILOsData[1]!['ar']!:courseILOsData[1]!['en']!),
            const SizedBox(),
          ],
        ),
        Row(
          children: [
            bigTextField(
                'b',
                c.arabic.value
                    ? courseILOsData[2]!['ar']!
                    : courseILOsData[2]!['en']!,
                context,
                c.intellectualSkillsController),
            //defaultEditText(lines: 3,hintText: c.arabic.value?courseILOsData[2]!['ar']!:courseILOsData[2]!['en']!),
            const SizedBox(),
          ],
        ),
        Row(
          children: [
            bigTextField(
                'c',
                c.arabic.value
                    ? courseILOsData[3]!['ar']!
                    : courseILOsData[3]!['en']!,
                context,
                c.professionalPracticalSkillsController),
            //defaultEditText(lines: 3,hintText: c.arabic.value?courseILOsData[3]!['ar']!:courseILOsData[3]!['en']!),
            const SizedBox(),
          ],
        ),
        Row(
          children: [
            bigTextField(
                'd',
                c.arabic.value
                    ? courseILOsData[4]!['ar']!
                    : courseILOsData[4]!['en']!,
                context,
                c.generalTransferableSkillsController),
            // defaultEditText(lines: 3,hintText: c.arabic.value?courseILOsData[4]!['ar']!:courseILOsData[4]!['en']!),
            const SizedBox(),
          ],
        ),
      ],
    ),
  );
}

Widget courseContentWidget(BuildContext context) {
  return Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      border: Border.all(
        color: Colors.blue,
        width: 2,
      ),
      borderRadius: BorderRadius.circular(12),
    ),
    child: Column(
      crossAxisAlignment:
          c.arabic.value ? CrossAxisAlignment.end : CrossAxisAlignment.start,
      children: [
        defaultTextHeader(
          c.arabic.value
              ? headerTitlesData[6]!['ar']!
              : headerTitlesData[6]!['en']!,
        ),
        Row(
          children: [
            const SizedBox(),
            bigTextField(
                '',
                '(يُنقل نصاً من اللائحة المعتمدة - ويضاف محتوى التطبيقي / العملى إن كان للمقرر التطبيقي / عملى)',
                context,
                c.courseContentController),
            // defaultEditText(hintText: ' (يُنقل نصاً من اللائحة المعتمدة)',lines: 5),
          ],
        ),
      ],
    ),
  );
}

Widget defaultTextTeachingStrategiesTable(String data) {
  return Text(
    data,
    textDirection: c.arabic.value ? TextDirection.rtl : TextDirection.ltr,
  );
}

class AssessmntTable extends StatefulWidget {
  const AssessmntTable({super.key});

  @override
  State<AssessmntTable> createState() => _AssessmntTableState();
}

class _AssessmntTableState extends State<AssessmntTable> {
  @override
  void initState() {
    super.initState();
    _attachListeners();
    c.secondTableController81.addListener(_calculatePercentage);
  }

  void _attachListeners() {
  /*  List<TextEditingController> controllers3 = [
      c.secondTableController13,
      c.secondTableController23,
      c.secondTableController43,
      c.secondTableController53,
      c.secondTableController63,
      c.secondTableController73,
    ];*/
    List<TextEditingController> controllers2 = [
      c.secondTableController12,
      c.secondTableController22,
      c.secondTableController42,
      c.secondTableController52,
      c.secondTableController62,
      c.secondTableController72,
    ];
    List<TextEditingController> controllers1 = [
      c.secondTableController11,
      c.secondTableController21,
      c.secondTableController41,
      c.secondTableController51,
      c.secondTableController61,
      c.secondTableController71,
    ];

   /* for (var controller in controllers3) {
      controller.addListener(_calculateSum);
    }*/
    for (var controller in controllers2) {
      controller.addListener(_calculateSum);
    }
    for (var controller in controllers1) {
      controller.addListener(_calculateSum);
    }
  }

  void _calculateSum() {
    //double sum3 = 0.0;
    double sum2 = 0.0;
    double sum1 = 0.0;
  /*  List<TextEditingController> controllers3 = [
      c.secondTableController13,
      c.secondTableController23,
      c.secondTableController43,
      c.secondTableController53,
      c.secondTableController63,
      c.secondTableController73,
    ];*/
    List<TextEditingController> controllers2 = [
      c.secondTableController12,
      c.secondTableController22,
      c.secondTableController42,
      c.secondTableController52,
      c.secondTableController62,
      c.secondTableController72,
    ];
    List<TextEditingController> controllers1 = [
      c.secondTableController11,
      c.secondTableController21,
      c.secondTableController41,
      c.secondTableController51,
      c.secondTableController61,
      c.secondTableController71,
    ];

  /*  for (var controller in controllers3) {
      if (controller.text.isNotEmpty) {
        double value = double.tryParse(controller.text) ?? 0;
        sum3 += value;
      }
    }
    c.secondTableController83.text = sum3.toString();*/

    for (var controller in controllers1) {
      if (controller.text.isNotEmpty) {
        double value = double.tryParse(controller.text) ?? 0;
        sum1 += value;
      }
    }
    c.secondTableController81.text = sum1.toString();

    for (var controller in controllers2) {
      if (controller.text.isNotEmpty) {
        double value = double.tryParse(controller.text) ?? 0;
        sum2 += value;
      }
    }
    c.secondTableController82.text = sum2.toString();
  }

  void _calculatePercentage() {
    List<TextEditingController> controllers2 = [
      c.secondTableController12,
      c.secondTableController22,
      c.secondTableController42,
      c.secondTableController52,
      c.secondTableController62,
      c.secondTableController72,
    ];
    List<TextEditingController> controllers1 = [
      c.secondTableController11,
      c.secondTableController21,
      c.secondTableController41,
      c.secondTableController51,
      c.secondTableController61,
      c.secondTableController71,
    ];

    for (int i = 0; i < controllers1.length; i++) {
      if (controllers1[i].text.isNotEmpty) {
        controllers2[i].text = '${(c.number(controllers1[i].text) /
            c.number(c.secondTableController81.text)) * 100}';
      }
    }
  }

/*
  @override
  void dispose() {
    // Dispose of all controllers
    List<TextEditingController> controllers = [
      c.secondTableController11,
      c.secondTableController12,
      c.secondTableController13,
      c.secondTableController21,
      c.secondTableController22,
      c.secondTableController23,
      c.secondTableController41,
      c.secondTableController42,
      c.secondTableController43,
      c.secondTableController51,
      c.secondTableController52,
      c.secondTableController53,
      c.secondTableController61,
      c.secondTableController62,
      c.secondTableController63,
      c.secondTableController71,
      c.secondTableController72,
      c.secondTableController73,
      c.secondTableController81,
      c.secondTableController82,
      c.secondTableController83,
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
                ? headerTitlesData[9]!['ar']!
                : headerTitlesData[9]!['en']!),
            const SizedBox(
              height: 15,
            ),
            Table(
              defaultVerticalAlignment: TableCellVerticalAlignment.middle,
              columnWidths: {
                0: const FlexColumnWidth(6),
              },
              border: TableBorder.all(),
              children: List.generate(8, (index) {
                if (index == 0) {
                  return TableRow(
                    children: List.generate(4, (columnIndex) {
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          c.arabic.value
                              ? [
                                  'أساليب التقويم',
                                  'الدرجة',
                                  'النسبة ٪',
                                  'الإسبوع'
                                ][columnIndex]
                              : [
                                  'Methods used',
                                  'Mark',
                                  'Percentage (%)',
                                  'Week'
                                ][columnIndex],
                          style: const TextStyle(fontWeight: FontWeight.bold),
                          textAlign: TextAlign.center,
                        ),
                      );
                    }),
                  );
                }
                if (index == 5) {
                  return TableRow(
                    children: [
                      Container(
                        alignment: Alignment.center,
                        height: 30,
                        child: Text(
                            c.arabic.value
                                ? studentAssessmentData[4]!['ar']!
                                : studentAssessmentData[4]!['en']!,
                            style: TextStyle(
                                fontWeight:
                                    FontWeight.bold)), // Column 0 (week number)
                      ),
                      defaultEditText(
                        controller: c.secondTableController11,
                        table: true,
                      ),
                      defaultEditText(
                          controller: c.secondTableController12,
                          table: true,
                          readOnly: true),
                      //dropDownList(table:true,textController: c.secondTableController12, itemList: countList),
                      dropDownList(
                          table: true,
                          textController: c.secondTableController13,
                          itemList: countList),
                      // dropDownList(table:true,textController: c.firstTableController14, itemList: countList),
                    ],
                  );
                }
                if (index == 6) {
                  return TableRow(
                    children: [
                      Container(
                        alignment: Alignment.center,
                        height: 30,
                        child: Text(
                          c.arabic.value
                              ? studentAssessmentData[5]!['ar']!
                              : studentAssessmentData[5]!['en']!,
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ), // Column 0 (week number)
                      ),
                      defaultEditText(
                          controller: c.secondTableController21, table: true),
                      //dropDownList(table:true,textController: c.secondTableController21, itemList: countList),
                      defaultEditText(
                          controller: c.secondTableController22,
                          table: true,
                          readOnly: true),
                      //dropDownList(table:true,textController: c.secondTableController22, itemList: countList),
                      dropDownList(
                          table: true,
                          textController: c.secondTableController23,
                          itemList: countList),
                    ],
                  );
                }
                /* if (index == 3) {
                  if(c.arabic.value){
                    return TableRow(
                      children: [
                        Container(color: Colors.black26,height: 50,),
                        Container(color: Colors.black26,height: 50,),
                        Container(color: Colors.black26,height: 50,),
                        TableCell(
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.black26,
                              border: Border.all(color: Colors.transparent), // Remove border
                            ),
                            alignment: Alignment.center,
                            height: 50,
                            child: const Text(
                              ': أعمال السنة مقسمة كالتالى',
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

                  return  TableRow(
                    children: [
                      TableCell(
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.black26,
                            border: Border.all(color: Colors.transparent), // Remove border
                          ),
                          alignment: Alignment.center,
                          height: 50,
                          child: const Text(
                            'Course Work divided as follows:',
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),
                      Container(color: Colors.black26,height: 50,),
                      Container(color: Colors.black26,height: 50,),
                      Container(color: Colors.black26,height: 50,),
                    ],
                  );
                }*/
                if (index == 1) {
                  return TableRow(
                    children: [
                      Container(
                        alignment: Alignment.center,
                        height: 30,
                        child: Text(
                          c.arabic.value
                              ? studentAssessmentData[6]!['ar']!
                              : studentAssessmentData[6]!['en']!,
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ), // Column 0 (week number)
                      ),
                      defaultEditText(
                          table: true, controller: c.secondTableController41),
                      //dropDownList(table:true,textController: c.secondTableController21, itemList: countList),
                      defaultEditText(
                          table: true,
                          controller: c.secondTableController42,
                          readOnly: true),
                      //dropDownList(table:true,textController: c.secondTableController42, itemList: countList),
                      dropDownList(
                          table: true,
                          textController: c.secondTableController43,
                          itemList: countList),
                    ],
                  );
                }
                if (index == 2) {
                  return TableRow(
                    children: [
                      Container(
                        alignment: Alignment.center,
                        height: 30,
                        child: Text(
                          c.arabic.value
                              ? studentAssessmentData[1]!['ar']!
                              : studentAssessmentData[1]!['en']!,
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ), // Column 0 (week number)
                      ),
                      defaultEditText(
                          table: true, controller: c.secondTableController51),
                      //dropDownList(table:true,textController: c.secondTableController21, itemList: countList),
                      defaultEditText(
                          table: true,
                          controller: c.secondTableController52,
                          readOnly: true),
                      //dropDownList(table:true,textController: c.secondTableController52, itemList: countList),
                      dropDownList(
                          table: true,
                          textController: c.secondTableController53,
                          itemList: countList),
                    ],
                  );
                }
                if (index == 3) {
                  return TableRow(
                    children: [
                      Container(
                        alignment: Alignment.center,
                        height: 30,
                        child: Text(
                          c.arabic.value
                              ? studentAssessmentData[2]!['ar']!
                              : studentAssessmentData[2]!['en']!,
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ), // Column 0 (week number)
                      ),
                      defaultEditText(
                          table: true, controller: c.secondTableController61),
                      //dropDownList(table:true,textController: c.secondTableController21, itemList: countList),
                      defaultEditText(
                          table: true,
                          controller: c.secondTableController62,
                          readOnly: true),
                      // dropDownList(table:true,textController: c.secondTableController62, itemList: countList),
                      dropDownList(
                          table: true,
                          textController: c.secondTableController63,
                          itemList: countList),
                    ],
                  );
                }
                if (index == 4) {
                  return TableRow(
                    children: [
                      Container(
                        alignment: Alignment.center,
                        height: 30,
                        child: Text(
                          c.arabic.value
                              ? studentAssessmentData[3]!['ar']!
                              : studentAssessmentData[3]!['en']!,
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ), // Column 0 (week number)
                      ),
                      defaultEditText(
                          table: true, controller: c.secondTableController71),
                      //dropDownList(table:true,textController: c.secondTableController21, itemList: countList),
                      defaultEditText(
                          table: true,
                          controller: c.secondTableController72,
                          readOnly: true),
                      //dropDownList(table:true,textController: c.secondTableController72, itemList: countList),
                      dropDownList(
                          table: true,
                          textController: c.secondTableController73,
                          itemList: countList),
                    ],
                  );
                } else {
                  return TableRow(
                    children: [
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
                            c.arabic.value ? 'الاجمالي' : 'Total',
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
                          controller: c.secondTableController81,
                          readOnly: true),
                      defaultEditText(
                          table: true,
                          controller: c.secondTableController82,
                          readOnly: true),
                      Container(
                        color: Colors.black26,
                        height: 55,
                      ),
                      //defaultEditText(table:true,controller: c.secondTableController83,readOnly: true),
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

Widget textBooksAndReferencesWidget(BuildContext context) {
  return Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      border: Border.all(
        color: Colors.blue,
        width: 2,
      ),
      borderRadius: BorderRadius.circular(12),
    ),
    child: Column(
      crossAxisAlignment:
          c.arabic.value ? CrossAxisAlignment.end : CrossAxisAlignment.start,
      children: [
        defaultTextHeader(
          c.arabic.value
              ? headerTitlesData[10]!['ar']!
              : headerTitlesData[10]!['en']!,
        ),
        Column(
          children: [
            Row(
              children: [
                const SizedBox(),
                bigTextField(
                    '',
                    c.arabic.value
                        ? textBooksAndReferencesData[1]!['ar']!
                        : textBooksAndReferencesData[1]!['en']!,
                    context,
                    c.notesController),
              ],
            ),
            Row(
              children: [
                const SizedBox(),
                bigTextField(
                    '',
                    c.arabic.value
                        ? textBooksAndReferencesData[2]!['ar']!
                        : textBooksAndReferencesData[2]!['en']!,
                    context,
                    c.textBooksController),
              ],
            ),
            Row(
              children: [
                const SizedBox(),
                bigTextField(
                    '',
                    c.arabic.value
                        ? textBooksAndReferencesData[3]!['ar']!
                        : textBooksAndReferencesData[3]!['en']!,
                    context,
                    c.recommendedBooksController),
              ],
            ),
            Row(
              children: [
                const SizedBox(),
                bigTextField(
                    '',
                    c.arabic.value
                        ? textBooksAndReferencesData[4]!['ar']!
                        : textBooksAndReferencesData[4]!['en']!,
                    context,
                    c.periodicalsController),
              ],
            ),
          ],
        ),
      ],
    ),
  );
}

class CourseOutlineTable extends StatefulWidget {
  CourseOutlineTable({super.key});

  @override
  State<CourseOutlineTable> createState() => _CourseOutlineTableState();
}

class _CourseOutlineTableState extends State<CourseOutlineTable> {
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

  void _attachListeners() {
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
              },
              border: TableBorder.all(),
              children: List.generate(15, (index) {
                if (index == 0) {
                  return TableRow(
                    children: List.generate(4, (columnIndex) {
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          c.arabic.value
                              ? [
                                  'الأسبوع',
                                  'موضوعات المقرر ',
                                  'محاضرة',
                                  'تطبيقي'
                                ][columnIndex]
                              : [
                                  'Week',
                                  'Course Topics',
                                  'Lectures',
                                  'Tutorial'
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
                      defaultEditText(
                          table: true, controller: c.firstTableController11),
                      dropDownList(
                          table: true,
                          textController: c.firstTableController12,
                          itemList: countList),
                      dropDownList(
                          table: true,
                          textController: c.firstTableController13,
                          itemList: countList),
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
                      defaultEditText(
                          table: true, controller: c.firstTableController21),
                      dropDownList(
                          table: true,
                          textController: c.firstTableController22,
                          itemList: countList),
                      dropDownList(
                          table: true,
                          textController: c.firstTableController23,
                          itemList: countList),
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
                      defaultEditText(
                          table: true, controller: c.firstTableController31),
                      dropDownList(
                          table: true,
                          textController: c.firstTableController32,
                          itemList: countList),
                      dropDownList(
                          table: true,
                          textController: c.firstTableController33,
                          itemList: countList),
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
                      defaultEditText(
                          table: true, controller: c.firstTableController41),
                      dropDownList(
                          table: true,
                          textController: c.firstTableController42,
                          itemList: countList),
                      dropDownList(
                          table: true,
                          textController: c.firstTableController43,
                          itemList: countList),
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
                      defaultEditText(
                          table: true, controller: c.firstTableController71),
                      dropDownList(
                          table: true,
                          textController: c.firstTableController72,
                          itemList: countList),
                      dropDownList(
                          table: true,
                          textController: c.firstTableController73,
                          itemList: countList),
                    ],
                  );
                }
                if (index == 8) {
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
                      defaultEditText(
                          table: true, controller: c.firstTableController91),
                      dropDownList(
                          table: true,
                          textController: c.firstTableController92,
                          itemList: countList),
                      dropDownList(
                          table: true,
                          textController: c.firstTableController93,
                          itemList: countList),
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
                      defaultEditText(
                          table: true, controller: c.firstTableController121),
                      dropDownList(
                          table: true,
                          textController: c.firstTableController122,
                          itemList: countList),
                      dropDownList(
                          table: true,
                          textController: c.firstTableController123,
                          itemList: countList),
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
                    ],
                  );
                } else {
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

class labTable extends StatefulWidget {
  labTable({super.key});

  @override
  State<labTable> createState() => _labTableState();
}

class _labTableState extends State<labTable> {
  @override
  void initState() {
    super.initState();
    // Attach listeners to the relevant controllers
    _attachListeners();
  }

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
  }

  void _calculateSum() {
    double sum4 = 0.0;

    for (var controller in controllers4) {
      if (controller.text.isNotEmpty) {
        double value = double.tryParse(controller.text) ?? 0;
        sum4 += value;
      }
    }
    c.firstTableController144.text = sum4.toString();
  }

  /* @override
  void dispose() {
    List<TextEditingController> controllers = [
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
      c.firstTableController144,
      c.labTableController11,
      c.labTableController21,
      c.labTableController31,
      c.labTableController41,
      c.labTableController51,
      c.labTableController61,
      c.labTableController71,
      c.labTableController81,
      c.labTableController91,
      c.labTableController101,
      c.labTableController111,
    ];

    for (var controller in controllers) {
      controller.dispose();
    }
    super.dispose();
  }*/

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
                ? headerTitlesData[11]!['ar']!
                : headerTitlesData[11]!['en']!),
            const SizedBox(
              height: 15,
            ),
            Table(
              defaultVerticalAlignment: TableCellVerticalAlignment.middle,
              columnWidths: {
                1: const FlexColumnWidth(6),
              },
              border: TableBorder.all(),
              children: List.generate(15, (index) {
                if (index == 0) {
                  return TableRow(
                    children: List.generate(3, (columnIndex) {
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          c.arabic.value
                              ? [
                                  'الأسبوع',
                                  'موضوعات العملي ',
                                  'الساعات'
                                ][columnIndex]
                              : [
                                  'Week',
                                  'Tutorial / Lab. Topics',
                                  'Hours'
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
                      defaultEditText(
                          table: true, controller: c.labTableController21),
                      dropDownList(
                          table: true,
                          textController: c.firstTableController24,
                          itemList: countList),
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
                      defaultEditText(
                          table: true, controller: c.labTableController31),
                      dropDownList(
                          table: true,
                          textController: c.firstTableController34,
                          itemList: countList),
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
                      defaultEditText(table: true, controller: c.labTableController41),
                      dropDownList(
                          table: true,
                          textController: c.firstTableController44,
                          itemList: countList),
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
                      defaultEditText(table: true, controller: c.labTableController51),
                      dropDownList(
                          table: true,
                          textController: c.firstTableController54,
                          itemList: countList),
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
                          table: true, controller: c.labTableController61),
                      dropDownList(
                          table: true,
                          textController: c.firstTableController64,
                          itemList: countList),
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
                      defaultEditText(table: true, controller: c.labTableController71),
                      dropDownList(
                          table: true,
                          textController: c.firstTableController74,
                          itemList: countList),
                    ],
                  );
                }
                if (index == 8) {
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
                      defaultEditText(table: true, controller: c.labTableController81),
                      dropDownList(
                          table: true,
                          textController: c.firstTableController94,
                          itemList: countList),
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
                      defaultEditText(table: true, controller: c.labTableController91),
                      dropDownList(
                          table: true,
                          textController: c.firstTableController104,
                          itemList: countList),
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
                      defaultEditText(table: true, controller: c.labTableController101),
                      dropDownList(
                          table: true,
                          textController: c.firstTableController114,
                          itemList: countList),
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
                      defaultEditText(table: true, controller: c.labTableController111),
                      dropDownList(
                          table: true,
                          textController: c.firstTableController124,
                          itemList: countList),
                      // Empty to simulate span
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
                          textController: c.firstTableController134,
                          itemList: countList),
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
                          controller: c.firstTableController144,
                          readOnly: true),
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

Future<void> addCourse(String s,CourseForm form) async {
  final payload = form.toJson();
  try {
    final response = await http
        .post(
      Uri.parse(s),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(payload),
    )
        .catchError((e) {
      print(e);
      return e;
    });
    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      if (body['success'] == true) {
        print("Course saved successfully.");
        return; // No exception here since it's successful
      } else {
        throw Exception("Failed to save course: ${response.body}");
      }
    } else {
      throw Exception("Server responded with status: ${response.statusCode}");
    }
  } catch (e) {
    print('Error: $e');
    throw e;
  }
}

Future<void> addCTvsAll(String s) async {
    try {
      final response = await http
          .post(
        Uri.parse(s),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          // Basic Information
          'v1': c.courseTopicsController1.text.isEmpty
              ? empty
              : c.courseTopicsController1.text,
          'v20': c.courseTopicsController2.text.isEmpty
              ? empty
              : c.courseTopicsController2.text,
          'v39': c.courseTopicsController3.text.isEmpty
              ? empty
              : c.courseTopicsController3.text,
          'v58': c.courseTopicsController4.text.isEmpty
              ? empty
              : c.courseTopicsController4.text,
          'v77': c.courseTopicsController5.text.isEmpty
              ? empty
              : c.courseTopicsController5.text,
          'v96': c.courseTopicsController6.text.isEmpty
              ? empty
              : c.courseTopicsController6.text,
          'v115': c.courseTopicsController7.text.isEmpty
              ? empty
              : c.courseTopicsController7.text,
          'v134': c.courseTopicsController9.text.isEmpty
              ? empty
              : c.courseTopicsController9.text,
          'v153': c.courseTopicsController10.text.isEmpty
              ? empty
              : c.courseTopicsController10.text,
          'v172': c.courseTopicsController11.text.isEmpty
              ? empty
              : c.courseTopicsController11.text,
          'v191': c.courseTopicsController12.text.isEmpty
              ? empty
              : c.courseTopicsController12.text,

          'v2': c.knowledgeController1.text.isEmpty
              ? empty
              : c.knowledgeController1.text,
          'v21': c.knowledgeController2.text.isEmpty
              ? empty
              : c.knowledgeController2.text,
          'v40': c.knowledgeController3.text.isEmpty
              ? empty
              : c.knowledgeController3.text,
          'v59': c.knowledgeController4.text.isEmpty
              ? empty
              : c.knowledgeController4.text,
          'v78': c.knowledgeController5.text.isEmpty
              ? empty
              : c.knowledgeController5.text,
          'v97': c.knowledgeController6.text.isEmpty
              ? empty
              : c.knowledgeController6.text,
          'v116': c.knowledgeController7.text.isEmpty
              ? empty
              : c.knowledgeController7.text,
          'v135': c.knowledgeController9.text.isEmpty
              ? empty
              : c.knowledgeController9.text,
          'v154': c.knowledgeController10.text.isEmpty
              ? empty
              : c.knowledgeController10.text,
          'v173': c.knowledgeController11.text.isEmpty
              ? empty
              : c.knowledgeController11.text,
          'v192': c.knowledgeController12.text.isEmpty
              ? empty
              : c.knowledgeController12.text,

          'v3': c.intellectualController1.text.isEmpty
              ? empty
              : c.intellectualController1.text,
          'v22': c.intellectualController2.text.isEmpty
              ? empty
              : c.intellectualController2.text,
          'v41': c.intellectualController3.text.isEmpty
              ? empty
              : c.intellectualController3.text,
          'v60': c.intellectualController4.text.isEmpty
              ? empty
              : c.intellectualController4.text,
          'v79': c.intellectualController5.text.isEmpty
              ? empty
              : c.intellectualController5.text,
          'v98': c.intellectualController6.text.isEmpty
              ? empty
              : c.intellectualController6.text,
          'v117': c.intellectualController7.text.isEmpty
              ? empty
              : c.intellectualController7.text,
          'v136': c.intellectualController9.text.isEmpty
              ? empty
              : c.intellectualController9.text,
          'v155': c.intellectualController10.text.isEmpty
              ? empty
              : c.intellectualController10.text,
          'v174': c.intellectualController11.text.isEmpty
              ? empty
              : c.intellectualController11.text,
          'v193': c.intellectualController12.text.isEmpty
              ? empty
              : c.intellectualController12.text,

          'v4': c.professionalController1.text.isEmpty
              ? empty
              : c.professionalController1.text,
          'v23': c.professionalController2.text.isEmpty
              ? empty
              : c.professionalController2.text,
          'v42': c.professionalController3.text.isEmpty
              ? empty
              : c.professionalController3.text,
          'v61': c.professionalController4.text.isEmpty
              ? empty
              : c.professionalController4.text,
          'v80': c.professionalController5.text.isEmpty
              ? empty
              : c.professionalController5.text,
          'v99': c.professionalController6.text.isEmpty
              ? empty
              : c.professionalController6.text,
          'v118': c.professionalController7.text.isEmpty
              ? empty
              : c.professionalController7.text,
          'v137': c.professionalController9.text.isEmpty
              ? empty
              : c.professionalController9.text,
          'v156': c.professionalController10.text.isEmpty
              ? empty
              : c.professionalController10.text,
          'v175': c.professionalController11.text.isEmpty
              ? empty
              : c.professionalController11.text,
          'v194': c.professionalController12.text.isEmpty
              ? empty
              : c.professionalController12.text,

          'v5': c.generalController1.text.isEmpty
              ? empty
              : c.generalController1.text,
          'v24': c.generalController2.text.isEmpty
              ? empty
              : c.generalController2.text,
          'v43': c.generalController3.text.isEmpty
              ? empty
              : c.generalController3.text,
          'v62': c.generalController4.text.isEmpty
              ? empty
              : c.generalController4.text,
          'v81': c.generalController5.text.isEmpty
              ? empty
              : c.generalController5.text,
          'v100': c.generalController6.text.isEmpty
              ? empty
              : c.generalController6.text,
          'v119': c.generalController7.text.isEmpty
              ? empty
              : c.generalController7.text,
          'v138': c.generalController9.text.isEmpty
              ? empty
              : c.generalController9.text,
          'v157': c.generalController10.text.isEmpty
              ? empty
              : c.generalController10.text,
          'v176': c.generalController11.text.isEmpty
              ? empty
              : c.generalController11.text,
          'v195': c.generalController12.text.isEmpty
              ? empty
              : c.generalController12.text,

          'v6': '${c.direct1.value}',
          'v25': '${c.direct2.value}',
          'v44': '${c.direct3.value}',
          'v63': '${c.direct4.value}',
          'v82': '${c.direct5.value}',
          'v101': '${c.direct6.value}',
          'v120': '${c.direct7.value}',
          'v139': '${c.direct9.value}',
          'v158': '${c.direct10.value}',
          'v177': '${c.direct11.value}',
          'v196': '${c.direct12.value}',

          'v7': '${c.active1.value}',
          'v26': '${c.active2.value}',
          'v45': '${c.active3.value}',
          'v64': '${c.active4.value}',
          'v83': '${c.active5.value}',
          'v102': '${c.active6.value}',
          'v121': '${c.active7.value}',
          'v140': '${c.active9.value}',
          'v159': '${c.active10.value}',
          'v178': '${c.active11.value}',
          'v197': '${c.active12.value}',

          'v8': '${c.brainstorming1.value}',
          'v27': '${c.brainstorming2.value}',
          'v46': '${c.brainstorming3.value}',
          'v65': '${c.brainstorming4.value}',
          'v84': '${c.brainstorming5.value}',
          'v103': '${c.brainstorming6.value}',
          'v122': '${c.brainstorming7.value}',
          'v141': '${c.brainstorming9.value}',
          'v160': '${c.brainstorming10.value}',
          'v179': '${c.brainstorming11.value}',
          'v198': '${c.brainstorming12.value}',

          'v9': '${c.distance1.value}',
          'v28': '${c.distance2.value}',
          'v47': '${c.distance3.value}',
          'v66': '${c.distance4.value}',
          'v85': '${c.distance5.value}',
          'v104': '${c.distance6.value}',
          'v123': '${c.distance7.value}',
          'v142': '${c.distance9.value}',
          'v161': '${c.distance10.value}',
          'v180': '${c.distance11.value}',
          'v199': '${c.distance12.value}',
        }),
      )
          .catchError((e) {
        print(e);
        return e;
      });
      if (response.statusCode == 200) {
        final body = jsonDecode(response.body);
        if (body['success'] == true) {
          print("addCTvsAll saved successfully.");
          return; // No exception here since it's successful
        } else {
          throw Exception("Failed to save course: ${response.body}");
        }
      } else {
        throw Exception("Server responded with status: ${response.statusCode}");
      }
    } catch (e) {
      print('Error: $e');
      throw e;
    }
  }

Future<void> addCTvsAll1(String s) async {
  try {
    final response = await http
        .post(
      Uri.parse(s),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        // Basic Information
        'v210': c.courseLecturerController.text.isEmpty
            ? empty
            : c.courseLecturerController.text,

        'v10': '${c.problem1.value}',
        'v29': '${c.problem2.value}',
        'v48': '${c.problem3.value}',
        'v67': '${c.problem4.value}',
        'v86': '${c.problem5.value}',
        'v105': '${c.problem6.value}',
        'v124': '${c.problem7.value}',
        'v143': '${c.problem9.value}',
        'v162': '${c.problem10.value}',
        'v181': '${c.problem11.value}',
        'v200': '${c.problem12.value}',

        'v11': '${c.critical1.value}',
        'v30': '${c.critical2.value}',
        'v49': '${c.critical3.value}',
        'v68': '${c.critical4.value}',
        'v87': '${c.critical5.value}',
        'v106': '${c.critical6.value}',
        'v125': '${c.critical7.value}',
        'v144': '${c.critical9.value}',
        'v163': '${c.critical10.value}',
        'v182': '${c.critical11.value}',
        'v201': '${c.critical12.value}',

        'v12': '${c.collaborative1.value}',
        'v31': '${c.collaborative2.value}',
        'v50': '${c.collaborative3.value}',
        'v69': '${c.collaborative4.value}',
        'v88': '${c.collaborative5.value}',
        'v107': '${c.collaborative6.value}',
        'v126': '${c.collaborative7.value}',
        'v145': '${c.collaborative9.value}',
        'v164': '${c.collaborative10.value}',
        'v183': '${c.collaborative11.value}',
        'v202': '${c.collaborative12.value}',

        'v13': '${c.self1.value}',
        'v32': '${c.self2.value}',
        'v51': '${c.self3.value}',
        'v70': '${c.self4.value}',
        'v89': '${c.self5.value}',
        'v108': '${c.self6.value}',
        'v127': '${c.self7.value}',
        'v146': '${c.self9.value}',
        'v165': '${c.self10.value}',
        'v184': '${c.self11.value}',
        'v203': '${c.self12.value}',

        'v14': '${c.project1.value}',
        'v33': '${c.project2.value}',
        'v52': '${c.project3.value}',
        'v71': '${c.project4.value}',
        'v90': '${c.project5.value}',
        'v109': '${c.project6.value}',
        'v128': '${c.project7.value}',
        'v147': '${c.project9.value}',
        'v166': '${c.project10.value}',
        'v185': '${c.project11.value}',
        'v204': '${c.project12.value}',

        'v15': '${c.assignments1.value}',
        'v34': '${c.assignments2.value}',
        'v53': '${c.assignments3.value}',
        'v72': '${c.assignments4.value}',
        'v91': '${c.assignments5.value}',
        'v110': '${c.assignments6.value}',
        'v129': '${c.assignments7.value}',
        'v148': '${c.assignments9.value}',
        'v167': '${c.assignments10.value}',
        'v186': '${c.assignments11.value}',
        'v205': '${c.assignments12.value}',

        'v16': '${c.quizzes1.value}',
        'v35': '${c.quizzes2.value}',
        'v54': '${c.quizzes3.value}',
        'v73': '${c.quizzes4.value}',
        'v92': '${c.quizzes5.value}',
        'v111': '${c.quizzes6.value}',
        'v130': '${c.quizzes7.value}',
        'v149': '${c.quizzes9.value}',
        'v168': '${c.quizzes10.value}',
        'v187': '${c.quizzes11.value}',
        'v206': '${c.quizzes12.value}',

        'v17': '${c.lab1.value}',
        'v36': '${c.lab2.value}',
        'v55': '${c.lab3.value}',
        'v74': '${c.lab4.value}',
        'v93': '${c.lab5.value}',
        'v112': '${c.lab6.value}',
        'v131': '${c.lab7.value}',
        'v150': '${c.lab9.value}',
        'v169': '${c.lab10.value}',
        'v188': '${c.lab11.value}',
        'v207': '${c.lab12.value}',

        'v18': '${c.midterm1.value}',
        'v37': '${c.midterm2.value}',
        'v56': '${c.midterm3.value}',
        'v75': '${c.midterm4.value}',
        'v94': '${c.midterm5.value}',
        'v113': '${c.midterm6.value}',
        'v132': '${c.midterm7.value}',
        'v151': '${c.midterm9.value}',
        'v170': '${c.midterm10.value}',
        'v189': '${c.midterm11.value}',
        'v208': '${c.midterm12.value}',

        'v19': '${c.finalExam1.value}',
        'v38': '${c.finalExam2.value}',
        'v57': '${c.finalExam3.value}',
        'v76': '${c.finalExam4.value}',
        'v95': '${c.finalExam5.value}',
        'v114': '${c.finalExam6.value}',
        'v133': '${c.finalExam7.value}',
        'v152': '${c.finalExam9.value}',
        'v171': '${c.finalExam10.value}',
        'v190': '${c.finalExam11.value}',
        'v209': '${c.finalExam12.value}',
      }),
    )
        .catchError((e) {
      print(e);
      return e;
    });
    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      if (body['success'] == true) {
        print("addCTvsAll1 saved successfully.");
        return; // No exception here since it's successful
      } else {
        throw Exception("Failed to save course: ${response.body}");
      }
    } else {
      throw Exception("Server responded with status: ${response.statusCode}");
    }
  } catch (e) {
    print('Error: $e');
    throw e;
  }
}

Future<List<dynamic>?> fetchCourses(String s) async {
  final response = await http.get(Uri.parse(s));

  if (response.statusCode == 200) {
    // Decode response bytes using UTF-8
    final decodedBody = utf8.decode(response.bodyBytes);

    // Convert JSON string to Dart object (decodes Unicode sequences automatically)
    final List<dynamic> jsonData = json.decode(decodedBody);

    // print(jsonData); // Should print Arabic characters correctly

    return jsonData;
  } else {
    print('Failed to fetch courses: ${response.statusCode}');
  }
  return null;
}


Future<void> updateCourse(String url, String courseId,CourseForm form) async {
  final payload = form.toJson();
  payload['id'] = courseId;
  try {
    final response = await http.put(
      Uri.parse('$url/$courseId'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(payload),
    );

    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      if (body['success'] == true) {
        print("Course updated successfully.");
        return;
      } else {
        throw Exception("Failed to update course: ${response.body}");
      }
    } else {
      throw Exception("Server responded with status: ${response.statusCode}");
    }
  } catch (e) {
    print('Error: $e');
    throw e;
  }
}

Future<void> updateCTvsAll(String url, String courseId) async {
  try {
    final response = await http.put(
      Uri.parse('$url/$courseId'), // Ensure courseId is included in the endpoint
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        // Basic Information
        'id':'${courseId}',
        'v1': c.courseTopicsController1.text.isEmpty
            ? empty
            : c.courseTopicsController1.text,
        'v20': c.courseTopicsController2.text.isEmpty
            ? empty
            : c.courseTopicsController2.text,
        'v39': c.courseTopicsController3.text.isEmpty
            ? empty
            : c.courseTopicsController3.text,
        'v58': c.courseTopicsController4.text.isEmpty
            ? empty
            : c.courseTopicsController4.text,
        'v77': c.courseTopicsController5.text.isEmpty
            ? empty
            : c.courseTopicsController5.text,
        'v96': c.courseTopicsController6.text.isEmpty
            ? empty
            : c.courseTopicsController6.text,
        'v115': c.courseTopicsController7.text.isEmpty
            ? empty
            : c.courseTopicsController7.text,
        'v134': c.courseTopicsController9.text.isEmpty
            ? empty
            : c.courseTopicsController9.text,
        'v153': c.courseTopicsController10.text.isEmpty
            ? empty
            : c.courseTopicsController10.text,
        'v172': c.courseTopicsController11.text.isEmpty
            ? empty
            : c.courseTopicsController11.text,
        'v191': c.courseTopicsController12.text.isEmpty
            ? empty
            : c.courseTopicsController12.text,

        'v2': c.knowledgeController1.text.isEmpty
            ? empty
            : c.knowledgeController1.text,
        'v21': c.knowledgeController2.text.isEmpty
            ? empty
            : c.knowledgeController2.text,
        'v40': c.knowledgeController3.text.isEmpty
            ? empty
            : c.knowledgeController3.text,
        'v59': c.knowledgeController4.text.isEmpty
            ? empty
            : c.knowledgeController4.text,
        'v78': c.knowledgeController5.text.isEmpty
            ? empty
            : c.knowledgeController5.text,
        'v97': c.knowledgeController6.text.isEmpty
            ? empty
            : c.knowledgeController6.text,
        'v116': c.knowledgeController7.text.isEmpty
            ? empty
            : c.knowledgeController7.text,
        'v135': c.knowledgeController9.text.isEmpty
            ? empty
            : c.knowledgeController9.text,
        'v154': c.knowledgeController10.text.isEmpty
            ? empty
            : c.knowledgeController10.text,
        'v173': c.knowledgeController11.text.isEmpty
            ? empty
            : c.knowledgeController11.text,
        'v192': c.knowledgeController12.text.isEmpty
            ? empty
            : c.knowledgeController12.text,

        'v3': c.intellectualController1.text.isEmpty
            ? empty
            : c.intellectualController1.text,
        'v22': c.intellectualController2.text.isEmpty
            ? empty
            : c.intellectualController2.text,
        'v41': c.intellectualController3.text.isEmpty
            ? empty
            : c.intellectualController3.text,
        'v60': c.intellectualController4.text.isEmpty
            ? empty
            : c.intellectualController4.text,
        'v79': c.intellectualController5.text.isEmpty
            ? empty
            : c.intellectualController5.text,
        'v98': c.intellectualController6.text.isEmpty
            ? empty
            : c.intellectualController6.text,
        'v117': c.intellectualController7.text.isEmpty
            ? empty
            : c.intellectualController7.text,
        'v136': c.intellectualController9.text.isEmpty
            ? empty
            : c.intellectualController9.text,
        'v155': c.intellectualController10.text.isEmpty
            ? empty
            : c.intellectualController10.text,
        'v174': c.intellectualController11.text.isEmpty
            ? empty
            : c.intellectualController11.text,
        'v193': c.intellectualController12.text.isEmpty
            ? empty
            : c.intellectualController12.text,

        'v4': c.professionalController1.text.isEmpty
            ? empty
            : c.professionalController1.text,
        'v23': c.professionalController2.text.isEmpty
            ? empty
            : c.professionalController2.text,
        'v42': c.professionalController3.text.isEmpty
            ? empty
            : c.professionalController3.text,
        'v61': c.professionalController4.text.isEmpty
            ? empty
            : c.professionalController4.text,
        'v80': c.professionalController5.text.isEmpty
            ? empty
            : c.professionalController5.text,
        'v99': c.professionalController6.text.isEmpty
            ? empty
            : c.professionalController6.text,
        'v118': c.professionalController7.text.isEmpty
            ? empty
            : c.professionalController7.text,
        'v137': c.professionalController9.text.isEmpty
            ? empty
            : c.professionalController9.text,
        'v156': c.professionalController10.text.isEmpty
            ? empty
            : c.professionalController10.text,
        'v175': c.professionalController11.text.isEmpty
            ? empty
            : c.professionalController11.text,
        'v194': c.professionalController12.text.isEmpty
            ? empty
            : c.professionalController12.text,

        'v5': c.generalController1.text.isEmpty
            ? empty
            : c.generalController1.text,
        'v24': c.generalController2.text.isEmpty
            ? empty
            : c.generalController2.text,
        'v43': c.generalController3.text.isEmpty
            ? empty
            : c.generalController3.text,
        'v62': c.generalController4.text.isEmpty
            ? empty
            : c.generalController4.text,
        'v81': c.generalController5.text.isEmpty
            ? empty
            : c.generalController5.text,
        'v100': c.generalController6.text.isEmpty
            ? empty
            : c.generalController6.text,
        'v119': c.generalController7.text.isEmpty
            ? empty
            : c.generalController7.text,
        'v138': c.generalController9.text.isEmpty
            ? empty
            : c.generalController9.text,
        'v157': c.generalController10.text.isEmpty
            ? empty
            : c.generalController10.text,
        'v176': c.generalController11.text.isEmpty
            ? empty
            : c.generalController11.text,
        'v195': c.generalController12.text.isEmpty
            ? empty
            : c.generalController12.text,

        'v6': '${c.direct1.value}',
        'v25': '${c.direct2.value}',
        'v44': '${c.direct3.value}',
        'v63': '${c.direct4.value}',
        'v82': '${c.direct5.value}',
        'v101': '${c.direct6.value}',
        'v120': '${c.direct7.value}',
        'v139': '${c.direct9.value}',
        'v158': '${c.direct10.value}',
        'v177': '${c.direct11.value}',
        'v196': '${c.direct12.value}',

        'v7': '${c.active1.value}',
        'v26': '${c.active2.value}',
        'v45': '${c.active3.value}',
        'v64': '${c.active4.value}',
        'v83': '${c.active5.value}',
        'v102': '${c.active6.value}',
        'v121': '${c.active7.value}',
        'v140': '${c.active9.value}',
        'v159': '${c.active10.value}',
        'v178': '${c.active11.value}',
        'v197': '${c.active12.value}',

        'v8': '${c.brainstorming1.value}',
        'v27': '${c.brainstorming2.value}',
        'v46': '${c.brainstorming3.value}',
        'v65': '${c.brainstorming4.value}',
        'v84': '${c.brainstorming5.value}',
        'v103': '${c.brainstorming6.value}',
        'v122': '${c.brainstorming7.value}',
        'v141': '${c.brainstorming9.value}',
        'v160': '${c.brainstorming10.value}',
        'v179': '${c.brainstorming11.value}',
        'v198': '${c.brainstorming12.value}',

        'v9': '${c.distance1.value}',
        'v28': '${c.distance2.value}',
        'v47': '${c.distance3.value}',
        'v66': '${c.distance4.value}',
        'v85': '${c.distance5.value}',
        'v104': '${c.distance6.value}',
        'v123': '${c.distance7.value}',
        'v142': '${c.distance9.value}',
        'v161': '${c.distance10.value}',
        'v180': '${c.distance11.value}',
        'v199': '${c.distance12.value}',
      }),
    ).catchError((e) {
      print(e);
      return e;
    });

    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      if (body['success'] == true) {
        print("updateCTvsAll updated successfully.");
        return;
      } else {
        throw Exception("Failed to update course: ${response.body}");
      }
    } else {
      throw Exception("Server responded with status: ${response.statusCode}");
    }
  } catch (e) {
    print('Error: $e');
    throw e;
  }
}

Future<void> updateCTvsAll1(String url, String courseId) async {
  try {
    final response = await http.put(
      Uri.parse('$url/$courseId'), // Ensure courseId is included in the endpoint
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'id':'${courseId}',
        // Basic Information
        'v210': c.courseLecturerController.text.isEmpty
            ? empty
            : c.courseLecturerController.text,

        'v10': '${c.problem1.value}',
        'v29': '${c.problem2.value}',
        'v48': '${c.problem3.value}',
        'v67': '${c.problem4.value}',
        'v86': '${c.problem5.value}',
        'v105': '${c.problem6.value}',
        'v124': '${c.problem7.value}',
        'v143': '${c.problem9.value}',
        'v162': '${c.problem10.value}',
        'v181': '${c.problem11.value}',
        'v200': '${c.problem12.value}',

        'v11': '${c.critical1.value}',
        'v30': '${c.critical2.value}',
        'v49': '${c.critical3.value}',
        'v68': '${c.critical4.value}',
        'v87': '${c.critical5.value}',
        'v106': '${c.critical6.value}',
        'v125': '${c.critical7.value}',
        'v144': '${c.critical9.value}',
        'v163': '${c.critical10.value}',
        'v182': '${c.critical11.value}',
        'v201': '${c.critical12.value}',

        'v12': '${c.collaborative1.value}',
        'v31': '${c.collaborative2.value}',
        'v50': '${c.collaborative3.value}',
        'v69': '${c.collaborative4.value}',
        'v88': '${c.collaborative5.value}',
        'v107': '${c.collaborative6.value}',
        'v126': '${c.collaborative7.value}',
        'v145': '${c.collaborative9.value}',
        'v164': '${c.collaborative10.value}',
        'v183': '${c.collaborative11.value}',
        'v202': '${c.collaborative12.value}',

        'v13': '${c.self1.value}',
        'v32': '${c.self2.value}',
        'v51': '${c.self3.value}',
        'v70': '${c.self4.value}',
        'v89': '${c.self5.value}',
        'v108': '${c.self6.value}',
        'v127': '${c.self7.value}',
        'v146': '${c.self9.value}',
        'v165': '${c.self10.value}',
        'v184': '${c.self11.value}',
        'v203': '${c.self12.value}',

        'v14': '${c.project1.value}',
        'v33': '${c.project2.value}',
        'v52': '${c.project3.value}',
        'v71': '${c.project4.value}',
        'v90': '${c.project5.value}',
        'v109': '${c.project6.value}',
        'v128': '${c.project7.value}',
        'v147': '${c.project9.value}',
        'v166': '${c.project10.value}',
        'v185': '${c.project11.value}',
        'v204': '${c.project12.value}',

        'v15': '${c.assignments1.value}',
        'v34': '${c.assignments2.value}',
        'v53': '${c.assignments3.value}',
        'v72': '${c.assignments4.value}',
        'v91': '${c.assignments5.value}',
        'v110': '${c.assignments6.value}',
        'v129': '${c.assignments7.value}',
        'v148': '${c.assignments9.value}',
        'v167': '${c.assignments10.value}',
        'v186': '${c.assignments11.value}',
        'v205': '${c.assignments12.value}',

        'v16': '${c.quizzes1.value}',
        'v35': '${c.quizzes2.value}',
        'v54': '${c.quizzes3.value}',
        'v73': '${c.quizzes4.value}',
        'v92': '${c.quizzes5.value}',
        'v111': '${c.quizzes6.value}',
        'v130': '${c.quizzes7.value}',
        'v149': '${c.quizzes9.value}',
        'v168': '${c.quizzes10.value}',
        'v187': '${c.quizzes11.value}',
        'v206': '${c.quizzes12.value}',

        'v17': '${c.lab1.value}',
        'v36': '${c.lab2.value}',
        'v55': '${c.lab3.value}',
        'v74': '${c.lab4.value}',
        'v93': '${c.lab5.value}',
        'v112': '${c.lab6.value}',
        'v131': '${c.lab7.value}',
        'v150': '${c.lab9.value}',
        'v169': '${c.lab10.value}',
        'v188': '${c.lab11.value}',
        'v207': '${c.lab12.value}',

        'v18': '${c.midterm1.value}',
        'v37': '${c.midterm2.value}',
        'v56': '${c.midterm3.value}',
        'v75': '${c.midterm4.value}',
        'v94': '${c.midterm5.value}',
        'v113': '${c.midterm6.value}',
        'v132': '${c.midterm7.value}',
        'v151': '${c.midterm9.value}',
        'v170': '${c.midterm10.value}',
        'v189': '${c.midterm11.value}',
        'v208': '${c.midterm12.value}',

        'v19': '${c.finalExam1.value}',
        'v38': '${c.finalExam2.value}',
        'v57': '${c.finalExam3.value}',
        'v76': '${c.finalExam4.value}',
        'v95': '${c.finalExam5.value}',
        'v114': '${c.finalExam6.value}',
        'v133': '${c.finalExam7.value}',
        'v152': '${c.finalExam9.value}',
        'v171': '${c.finalExam10.value}',
        'v190': '${c.finalExam11.value}',
        'v209': '${c.finalExam12.value}',
      }),
    ).catchError((e) {
      print(e);
      return e;
    });

    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      if (body['success'] == true) {
        print("updateCTvsAll updated successfully.");
        return;
      } else {
        throw Exception("Failed to update course: ${response.body}");
      }
    } else {
      throw Exception("Server responded with status: ${response.statusCode}");
    }
  } catch (e) {
    print('Error: $e');
    throw e;
  }
}

Future<void> addAllData(ctVSAllPath,ctVSAllPath1,connectPath) async {
  try {
    await addCTvsAll(ctVSAllPath);
    await addCTvsAll1(ctVSAllPath1);
    await addCourse(connectPath,setCourseForm());
   /* c.courseLecturerController.clear();
    c.courseTopicsController1.clear();
    c.courseTopicsController2.clear();
    c.courseTopicsController3.clear();
    c.courseTopicsController4.clear();
    c.courseTopicsController5.clear();
    c.courseTopicsController6.clear();
    c.courseTopicsController7.clear();
    c.courseTopicsController9.clear();
    c.courseTopicsController10.clear();
    c.courseTopicsController11.clear();
    c.courseTopicsController12.clear();
    c.courseTopicsController12.clear();

    c.knowledgeController1.clear();
    c.knowledgeController2.clear();
    c.knowledgeController3.clear();
    c.knowledgeController4.clear();
    c.knowledgeController5.clear();
    c.knowledgeController6.clear();
    c.knowledgeController7.clear();
    c.knowledgeController9.clear();
    c.knowledgeController10.clear();
    c.knowledgeController11.clear();
    c.knowledgeController12.clear();

    c.intellectualController1.clear();
    c.intellectualController2.clear();
    c.intellectualController3.clear();
    c.intellectualController4.clear();
    c.intellectualController5.clear();
    c.intellectualController6.clear();
    c.intellectualController7.clear();
    c.intellectualController9.clear();
    c.intellectualController10.clear();
    c.intellectualController11.clear();
    c.intellectualController12.clear();

    c.professionalController1.clear();
    c.professionalController2.clear();
    c.professionalController3.clear();
    c.professionalController4.clear();
    c.professionalController5.clear();
    c.professionalController6.clear();
    c.professionalController7.clear();
    c.professionalController9.clear();
    c.professionalController10.clear();
    c.professionalController11.clear();
    c.professionalController12.clear();

    c.generalController1.clear();
    c.generalController2.clear();
    c.generalController3.clear();
    c.generalController4.clear();
    c.generalController5.clear();
    c.generalController6.clear();
    c.generalController7.clear();
    c.generalController9.clear();
    c.generalController10.clear();
    c.generalController11.clear();
    c.generalController12.clear();

    c.direct1.value = false;
    c.direct2.value = false;
    c.direct3.value = false;
    c.direct4.value = false;
    c.direct5.value = false;
    c.direct6.value = false;
    c.direct7.value = false;
    c.direct9.value = false;
    c.direct10.value = false;
    c.direct11.value = false;
    c.direct12.value = false;

    c.active1.value = false;
    c.active2.value = false;
    c.active3.value = false;
    c.active4.value = false;
    c.active5.value = false;
    c.active6.value = false;
    c.active7.value = false;
    c.active9.value = false;
    c.active10.value = false;
    c.active11.value = false;
    c.active12.value = false;

    c.brainstorming1.value = false;
    c.brainstorming2.value = false;
    c.brainstorming3.value = false;
    c.brainstorming4.value = false;
    c.brainstorming5.value = false;
    c.brainstorming6.value = false;
    c.brainstorming7.value = false;
    c.brainstorming9.value = false;
    c.brainstorming10.value = false;
    c.brainstorming11.value = false;
    c.brainstorming12.value = false;

    c.distance1.value = false;
    c.distance2.value = false;
    c.distance3.value = false;
    c.distance4.value = false;
    c.distance5.value = false;
    c.distance6.value = false;
    c.distance7.value = false;
    c.distance9.value = false;
    c.distance10.value = false;
    c.distance11.value = false;
    c.distance12.value = false;

    c.problem1.value = false;
    c.problem2.value = false;
    c.problem3.value = false;
    c.problem4.value = false;
    c.problem5.value = false;
    c.problem6.value = false;
    c.problem7.value = false;
    c.problem9.value = false;
    c.problem10.value = false;
    c.problem11.value = false;
    c.problem12.value = false;

    c.critical1.value = false;
    c.critical2.value = false;
    c.critical3.value = false;
    c.critical4.value = false;
    c.critical5.value = false;
    c.critical6.value = false;
    c.critical7.value = false;
    c.critical9.value = false;
    c.critical10.value = false;
    c.critical11.value = false;
    c.critical12.value = false;

    c.collaborative1.value = false;
    c.collaborative2.value = false;
    c.collaborative3.value = false;
    c.collaborative4.value = false;
    c.collaborative5.value = false;
    c.collaborative6.value = false;
    c.collaborative7.value = false;
    c.collaborative9.value = false;
    c.collaborative10.value = false;
    c.collaborative11.value = false;
    c.collaborative12.value = false;

    c.self1.value = false;
    c.self2.value = false;
    c.self3.value = false;
    c.self4.value = false;
    c.self5.value = false;
    c.self6.value = false;
    c.self7.value = false;
    c.self9.value = false;
    c.self10.value = false;
    c.self11.value = false;
    c.self12.value = false;

    c.project1.value = false;
    c.project2.value = false;
    c.project3.value = false;
    c.project4.value = false;
    c.project5.value = false;
    c.project6.value = false;
    c.project7.value = false;
    c.project9.value = false;
    c.project10.value = false;
    c.project11.value = false;
    c.project12.value = false;

    ////////////////////////////////

    c.assignments1.value = false;
    c.assignments2.value = false;
    c.assignments3.value = false;
    c.assignments4.value = false;
    c.assignments5.value = false;
    c.assignments6.value = false;
    c.assignments7.value = false;
    c.assignments9.value = false;
    c.assignments10.value = false;
    c.assignments11.value = false;
    c.assignments12.value = false;

    c.quizzes1.value = false;
    c.quizzes2.value = false;
    c.quizzes3.value = false;
    c.quizzes4.value = false;
    c.quizzes5.value = false;
    c.quizzes6.value = false;
    c.quizzes7.value = false;
    c.quizzes9.value = false;
    c.quizzes10.value = false;
    c.quizzes11.value = false;
    c.quizzes12.value = false;

    c.lab1.value = false;
    c.lab2.value = false;
    c.lab3.value = false;
    c.lab4.value = false;
    c.lab5.value = false;
    c.lab6.value = false;
    c.lab7.value = false;
    c.lab9.value = false;
    c.lab10.value = false;
    c.lab11.value = false;
    c.lab12.value = false;

    c.midterm1.value = false;
    c.midterm2.value = false;
    c.midterm3.value = false;
    c.midterm4.value = false;
    c.midterm5.value = false;
    c.midterm6.value = false;
    c.midterm7.value = false;
    c.midterm9.value = false;
    c.midterm10.value = false;
    c.midterm11.value = false;
    c.midterm12.value = false;

    c.finalExam1.value = false;
    c.finalExam2.value = false;
    c.finalExam3.value = false;
    c.finalExam4.value = false;
    c.finalExam5.value = false;
    c.finalExam6.value = false;
    c.finalExam7.value = false;
    c.finalExam9.value = false;
    c.finalExam10.value = false;
    c.finalExam11.value = false;
    c.finalExam12.value = false;

    ///////////////////////////////////
    // print('done1');
    c.programTitleController.clear();
    c.courseNameController.clear();
    c.courseCode.value = '';
    c.semester.value = '';
    c.level.value = '';
    c.noofcredits.value = '';
    c.lecture.value = '';
    c.tutorial.value = '';
    c.lab.value = '';
    c.course_type.value = '';
    c.prerequisite_code.value = '';
    c.prerequisite_name.value = '';
    c.education_system.value = '';
    c.dept_offering_the_course.value = '';
    c.academicYearController.clear();
    c.fullDataBasic.value = false;

    //Course Aim
    c.courseAimsController.clear();

    //courseILOSWidget
    c.knowledgeAndUnderstandingController
        .clear();
    c.intellectualSkillsController.clear();
    c.professionalPracticalSkillsController
        .clear();
    c.generalTransferableSkillsController
        .clear();

    //courseContentWidget
    c.courseContentController.clear();

    //textBooksAndReferencesData
    c.notesController.clear();
    c.textBooksController.clear();
    c.recommendedBooksController.clear();
    c.periodicalsController.clear();

    //AssessmntTable
    c.secondTableController11.clear();
    c.secondTableController12.clear();
    c.secondTableController13.clear();
    c.secondTableController21.clear();
    c.secondTableController22.clear();
    c.secondTableController23.clear();
    c.secondTableController41.clear();
    c.secondTableController42.clear();
    c.secondTableController43.clear();
    c.secondTableController51.clear();
    c.secondTableController52.clear();
    c.secondTableController53.clear();
    c.secondTableController61.clear();
    c.secondTableController62.clear();
    c.secondTableController63.clear();
    c.secondTableController71.clear();
    c.secondTableController72.clear();
    c.secondTableController73.clear();
    c.secondTableController81.clear();
    c.secondTableController82.clear();

    //Lab
    c.labTableController11.clear();
    c.labTableController21.clear();
    c.labTableController31.clear();
    c.labTableController41.clear();
    c.labTableController41.clear();
    c.labTableController51.clear();
    c.labTableController61.clear();
    c.labTableController71.clear();
    c.labTableController81.clear();
    c.labTableController91.clear();
    c.labTableController101.clear();
    c.labTableController111.clear();

    //TeachingStrategiesTable
    c.c1.value = false;
    c.c2.value = false;
    c.c3.value = false;
    c.c4.value = false;
    c.c5.value = false;
    c.c6.value = false;
    c.c7.value = false;
    c.c8.value = false;
    c.c9.value = false;
    c.cheekBox.value = 0;
    c.director.value = '';
    //CourseTopicsTable
    c.firstTableController11.clear();

    c.firstTableController12.clear();

    c.firstTableController13.clear();

    c.firstTableController14.clear();

    c.firstTableController21.clear();

    c.firstTableController22.clear();

    c.firstTableController23.clear();

    c.firstTableController24.clear();

    c.firstTableController31.clear();

    c.firstTableController32.clear();

    c.firstTableController33.clear();

    c.firstTableController34.clear();

    c.firstTableController41.clear();

    c.firstTableController42.clear();

    c.firstTableController43.clear();

    c.firstTableController44.clear();

    c.firstTableController51.clear();

    c.firstTableController52.clear();

    c.firstTableController53.clear();

    c.firstTableController54.clear();

    c.firstTableController61.clear();

    c.firstTableController62.clear();

    c.firstTableController63.clear();

    c.firstTableController64.clear();

    c.firstTableController71.clear();

    c.firstTableController72.clear();

    c.firstTableController73.clear();

    c.firstTableController74.clear();

    c.firstTableController91.clear();

    c.firstTableController92.clear();

    c.firstTableController93.clear();

    c.firstTableController94.clear();

    c.firstTableController101.clear();

    c.firstTableController102.clear();

    c.firstTableController103.clear();

    c.firstTableController104.clear();

    c.firstTableController111.clear();

    c.firstTableController112.clear();

    c.firstTableController113.clear();

    c.firstTableController114.clear();

    c.firstTableController121.clear();

    c.firstTableController122.clear();

    c.firstTableController123.clear();

    c.firstTableController124.clear();

    c.firstTableController132.clear();

    c.firstTableController133.clear();

    c.firstTableController134.clear();

    c.firstTableController142.clear();

    c.firstTableController143.clear();
    c.firstTableController144.clear();*/
    print("All data added successfully.");
  } catch (e) {
    print("Error occurred: $e");
    // Handle rollback if necessary
    throw Exception("Transaction failed: Rolling back changes.");
  }
}

Future<void> updateAllData(ctVSAllPath,ctVSAllPath1,connectPath) async {
  try {
    await updateCTvsAll(ctVSAllPath,'${c.idctvsall.value}');
    await updateCTvsAll1(ctVSAllPath1,'${c.idctvsall1.value}');
    await updateCourse(connectPath,'${c.idform.value}',setCourseForm());
    c.insert.value = true;
   /* c.courseLecturerController.clear();
    c.courseTopicsController1.clear();
    c.courseTopicsController2.clear();
    c.courseTopicsController3.clear();
    c.courseTopicsController4.clear();
    c.courseTopicsController5.clear();
    c.courseTopicsController6.clear();
    c.courseTopicsController7.clear();
    c.courseTopicsController9.clear();
    c.courseTopicsController10.clear();
    c.courseTopicsController11.clear();
    c.courseTopicsController12.clear();
    c.courseTopicsController12.clear();

    c.knowledgeController1.clear();
    c.knowledgeController2.clear();
    c.knowledgeController3.clear();
    c.knowledgeController4.clear();
    c.knowledgeController5.clear();
    c.knowledgeController6.clear();
    c.knowledgeController7.clear();
    c.knowledgeController9.clear();
    c.knowledgeController10.clear();
    c.knowledgeController11.clear();
    c.knowledgeController12.clear();

    c.intellectualController1.clear();
    c.intellectualController2.clear();
    c.intellectualController3.clear();
    c.intellectualController4.clear();
    c.intellectualController5.clear();
    c.intellectualController6.clear();
    c.intellectualController7.clear();
    c.intellectualController9.clear();
    c.intellectualController10.clear();
    c.intellectualController11.clear();
    c.intellectualController12.clear();

    c.professionalController1.clear();
    c.professionalController2.clear();
    c.professionalController3.clear();
    c.professionalController4.clear();
    c.professionalController5.clear();
    c.professionalController6.clear();
    c.professionalController7.clear();
    c.professionalController9.clear();
    c.professionalController10.clear();
    c.professionalController11.clear();
    c.professionalController12.clear();

    c.generalController1.clear();
    c.generalController2.clear();
    c.generalController3.clear();
    c.generalController4.clear();
    c.generalController5.clear();
    c.generalController6.clear();
    c.generalController7.clear();
    c.generalController9.clear();
    c.generalController10.clear();
    c.generalController11.clear();
    c.generalController12.clear();

    c.direct1.value = false;
    c.direct2.value = false;
    c.direct3.value = false;
    c.direct4.value = false;
    c.direct5.value = false;
    c.direct6.value = false;
    c.direct7.value = false;
    c.direct9.value = false;
    c.direct10.value = false;
    c.direct11.value = false;
    c.direct12.value = false;

    c.active1.value = false;
    c.active2.value = false;
    c.active3.value = false;
    c.active4.value = false;
    c.active5.value = false;
    c.active6.value = false;
    c.active7.value = false;
    c.active9.value = false;
    c.active10.value = false;
    c.active11.value = false;
    c.active12.value = false;

    c.brainstorming1.value = false;
    c.brainstorming2.value = false;
    c.brainstorming3.value = false;
    c.brainstorming4.value = false;
    c.brainstorming5.value = false;
    c.brainstorming6.value = false;
    c.brainstorming7.value = false;
    c.brainstorming9.value = false;
    c.brainstorming10.value = false;
    c.brainstorming11.value = false;
    c.brainstorming12.value = false;

    c.distance1.value = false;
    c.distance2.value = false;
    c.distance3.value = false;
    c.distance4.value = false;
    c.distance5.value = false;
    c.distance6.value = false;
    c.distance7.value = false;
    c.distance9.value = false;
    c.distance10.value = false;
    c.distance11.value = false;
    c.distance12.value = false;

    c.problem1.value = false;
    c.problem2.value = false;
    c.problem3.value = false;
    c.problem4.value = false;
    c.problem5.value = false;
    c.problem6.value = false;
    c.problem7.value = false;
    c.problem9.value = false;
    c.problem10.value = false;
    c.problem11.value = false;
    c.problem12.value = false;

    c.critical1.value = false;
    c.critical2.value = false;
    c.critical3.value = false;
    c.critical4.value = false;
    c.critical5.value = false;
    c.critical6.value = false;
    c.critical7.value = false;
    c.critical9.value = false;
    c.critical10.value = false;
    c.critical11.value = false;
    c.critical12.value = false;

    c.collaborative1.value = false;
    c.collaborative2.value = false;
    c.collaborative3.value = false;
    c.collaborative4.value = false;
    c.collaborative5.value = false;
    c.collaborative6.value = false;
    c.collaborative7.value = false;
    c.collaborative9.value = false;
    c.collaborative10.value = false;
    c.collaborative11.value = false;
    c.collaborative12.value = false;

    c.self1.value = false;
    c.self2.value = false;
    c.self3.value = false;
    c.self4.value = false;
    c.self5.value = false;
    c.self6.value = false;
    c.self7.value = false;
    c.self9.value = false;
    c.self10.value = false;
    c.self11.value = false;
    c.self12.value = false;

    c.project1.value = false;
    c.project2.value = false;
    c.project3.value = false;
    c.project4.value = false;
    c.project5.value = false;
    c.project6.value = false;
    c.project7.value = false;
    c.project9.value = false;
    c.project10.value = false;
    c.project11.value = false;
    c.project12.value = false;

    ////////////////////////////////

    c.assignments1.value = false;
    c.assignments2.value = false;
    c.assignments3.value = false;
    c.assignments4.value = false;
    c.assignments5.value = false;
    c.assignments6.value = false;
    c.assignments7.value = false;
    c.assignments9.value = false;
    c.assignments10.value = false;
    c.assignments11.value = false;
    c.assignments12.value = false;

    c.quizzes1.value = false;
    c.quizzes2.value = false;
    c.quizzes3.value = false;
    c.quizzes4.value = false;
    c.quizzes5.value = false;
    c.quizzes6.value = false;
    c.quizzes7.value = false;
    c.quizzes9.value = false;
    c.quizzes10.value = false;
    c.quizzes11.value = false;
    c.quizzes12.value = false;

    c.lab1.value = false;
    c.lab2.value = false;
    c.lab3.value = false;
    c.lab4.value = false;
    c.lab5.value = false;
    c.lab6.value = false;
    c.lab7.value = false;
    c.lab9.value = false;
    c.lab10.value = false;
    c.lab11.value = false;
    c.lab12.value = false;

    c.midterm1.value = false;
    c.midterm2.value = false;
    c.midterm3.value = false;
    c.midterm4.value = false;
    c.midterm5.value = false;
    c.midterm6.value = false;
    c.midterm7.value = false;
    c.midterm9.value = false;
    c.midterm10.value = false;
    c.midterm11.value = false;
    c.midterm12.value = false;

    c.finalExam1.value = false;
    c.finalExam2.value = false;
    c.finalExam3.value = false;
    c.finalExam4.value = false;
    c.finalExam5.value = false;
    c.finalExam6.value = false;
    c.finalExam7.value = false;
    c.finalExam9.value = false;
    c.finalExam10.value = false;
    c.finalExam11.value = false;
    c.finalExam12.value = false;

    ///////////////////////////////////
    // print('done1');
    c.programTitleController.clear();
    c.courseNameController.clear();
    c.courseCode.value = '';
    c.semester.value = '';
    c.level.value = '';
    c.noofcredits.value = '';
    c.lecture.value = '';
    c.tutorial.value = '';
    c.lab.value = '';
    c.course_type.value = '';
    c.prerequisite_code.value = '';
    c.prerequisite_name.value = '';
    c.education_system.value = '';
    c.dept_offering_the_course.value = '';
    c.academicYearController.clear();
    c.fullDataBasic.value = false;

    //Course Aim
    c.courseAimsController.clear();

    //courseILOSWidget
    c.knowledgeAndUnderstandingController
        .clear();
    c.intellectualSkillsController.clear();
    c.professionalPracticalSkillsController
        .clear();
    c.generalTransferableSkillsController
        .clear();

    //courseContentWidget
    c.courseContentController.clear();

    //textBooksAndReferencesData
    c.notesController.clear();
    c.textBooksController.clear();
    c.recommendedBooksController.clear();
    c.periodicalsController.clear();

    //AssessmntTable
    c.secondTableController11.clear();
    c.secondTableController12.clear();
    c.secondTableController13.clear();
    c.secondTableController21.clear();
    c.secondTableController22.clear();
    c.secondTableController23.clear();
    c.secondTableController41.clear();
    c.secondTableController42.clear();
    c.secondTableController43.clear();
    c.secondTableController51.clear();
    c.secondTableController52.clear();
    c.secondTableController53.clear();
    c.secondTableController61.clear();
    c.secondTableController62.clear();
    c.secondTableController63.clear();
    c.secondTableController71.clear();
    c.secondTableController72.clear();
    c.secondTableController73.clear();
    c.secondTableController81.clear();
    c.secondTableController82.clear();

    //Lab
    c.labTableController11.clear();
    c.labTableController21.clear();
    c.labTableController31.clear();
    c.labTableController41.clear();
    c.labTableController41.clear();
    c.labTableController51.clear();
    c.labTableController61.clear();
    c.labTableController71.clear();
    c.labTableController81.clear();
    c.labTableController91.clear();
    c.labTableController101.clear();
    c.labTableController111.clear();

    //TeachingStrategiesTable
    c.c1.value = false;
    c.c2.value = false;
    c.c3.value = false;
    c.c4.value = false;
    c.c5.value = false;
    c.c6.value = false;
    c.c7.value = false;
    c.c8.value = false;
    c.c9.value = false;
    c.cheekBox.value = 0;
    c.director.value = '';
    //CourseTopicsTable
    c.firstTableController11.clear();

    c.firstTableController12.clear();

    c.firstTableController13.clear();

    c.firstTableController14.clear();

    c.firstTableController21.clear();

    c.firstTableController22.clear();

    c.firstTableController23.clear();

    c.firstTableController24.clear();

    c.firstTableController31.clear();

    c.firstTableController32.clear();

    c.firstTableController33.clear();

    c.firstTableController34.clear();

    c.firstTableController41.clear();

    c.firstTableController42.clear();

    c.firstTableController43.clear();

    c.firstTableController44.clear();

    c.firstTableController51.clear();

    c.firstTableController52.clear();

    c.firstTableController53.clear();

    c.firstTableController54.clear();

    c.firstTableController61.clear();

    c.firstTableController62.clear();

    c.firstTableController63.clear();

    c.firstTableController64.clear();

    c.firstTableController71.clear();

    c.firstTableController72.clear();

    c.firstTableController73.clear();

    c.firstTableController74.clear();

    c.firstTableController91.clear();

    c.firstTableController92.clear();

    c.firstTableController93.clear();

    c.firstTableController94.clear();

    c.firstTableController101.clear();

    c.firstTableController102.clear();

    c.firstTableController103.clear();

    c.firstTableController104.clear();

    c.firstTableController111.clear();

    c.firstTableController112.clear();

    c.firstTableController113.clear();

    c.firstTableController114.clear();

    c.firstTableController121.clear();

    c.firstTableController122.clear();

    c.firstTableController123.clear();

    c.firstTableController124.clear();

    c.firstTableController132.clear();

    c.firstTableController133.clear();

    c.firstTableController134.clear();

    c.firstTableController142.clear();

    c.firstTableController143.clear();
    c.firstTableController144.clear();*/
    print("All data added successfully.");
  } catch (e) {
    print("");
    // Handle rollback if necessary
    throw Exception("Error occurred: $e");
  }
}

Future<void> deleteCourse(String url, String courseId) async {
  try {
    final response = await http.delete(
      Uri.parse(url), // <--- no courseId in URL
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'id': courseId}), // <--- send ID in body
    );

    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      if (body['success'] == true) {
        print("Course deleted successfully.");
        return;
      } else {
        throw Exception("Failed to delete course: ${response.body}");
      }
    } else {
      throw Exception("Server responded with status: ${response.statusCode}");
    }
  } catch (e) {
    print('Error: $e');
    throw e;
  }
}
Future<void> deleteCTvsAll(String url, String courseId) async {
  try {
    final response = await http.delete(
      Uri.parse(url),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'id': courseId}),
    );

    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      if (body['success'] == true) {
        print("CTvsAll data deleted successfully.");
        return;
      } else {
        throw Exception("Failed to delete CTvsAll: ${response.body}");
      }
    } else {
      throw Exception("Server responded with status: ${response.statusCode}");
    }
  } catch (e) {
    print('Error: $e');
    throw e;
  }
}
Future<void> deleteCTvsAll1(String url, String courseId) async {
  try {
    final response = await http.delete(
      Uri.parse(url),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'id': courseId}),
    );

    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      if (body['success'] == true) {
        print("CTvsAll1 data deleted successfully.");
        return;
      } else {
        throw Exception("Failed to delete CTvsAll1: ${response.body}");
      }
    } else {
      throw Exception("Server responded with status: ${response.statusCode}");
    }
  } catch (e) {
    print('Error: $e');
    throw e;
  }
}
