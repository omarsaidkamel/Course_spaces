import 'package:coursespecs/form_class.dart';
import 'package:flutter/services.dart';
import 'package:htmltopdfwidgets/htmltopdfwidgets.dart';
import 'package:pdf/widgets.dart' as pw;
import 'dart:html' as html;
import 'ctvsall1_class.dart';
import 'ctvsalll_class.dart';
import 'default_widget.dart';
import 'main.dart';
import 'main_data.dart';

double normalFontSize = 8;
double headerFontSize = 10;
var boldArabicFont, normalArabicFont;
void createDocumentAR(CourseForm courseForm, CtvsalllClass ctvsalll, Ctvsall1Class ctvsall1) async {
  final fontData = await rootBundle.load('assets/font/Cairo-Regular.ttf');
  final fontData1 = await rootBundle.load('assets/font/Cairo-Bold.ttf');
  boldArabicFont = pw.Font.ttf(fontData1);
  normalArabicFont = pw.Font.ttf(fontData);
  final imageData = await rootBundle.load('assets/image/oi.png');
  final image = pw.MemoryImage(imageData.buffer.asUint8List());
  Widget header() => Column(
    children: [
      pw.Row(
          children: [
            Column(
                children: [
                  pw.Text('معهد العبور العالي للادارة والحاسبات ونظم المعلومات',textDirection:pw.TextDirection.rtl,style: pw.TextStyle(font: boldArabicFont)),
                  pw.Text('Obour High Institute for Management & Informatics',textDirection:pw.TextDirection.ltr,style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                ]
            ),
            pw.Spacer(),
            pw.Image(image,height: 50),
          ]
      ),
      SizedBox(height: 10),
    ]
  );
 /* Widget footer () => pw.Text(
      'توصيف مقرر (اصدار ${courseForm.academicyear![2] + courseForm.academicyear![3]} - ${courseForm.academicyear![9] + courseForm.academicyear![10]})'
      ,style: pw.TextStyle(font:boldArabicFont));*/

  // Create the PDF document
  final pdf = pw.Document();
  pdf.addPage(
    pw.Page(
      margin: EdgeInsets.all(15),
      build: (pw.Context context) {
        return Directionality(
            textDirection: pw.TextDirection.rtl,
            child: Column(
              children: [
                header(),
                Container(
                  alignment: Alignment.center,
                  width: double.infinity,
                  child: Column(
                      children: [
                    pw.Text(
                      '${headerTitlesData[1]!['ar']!}',
                      style: pw.TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          font: boldArabicFont,
                      ),
                    ),
                   Align(
                     alignment: Alignment.center,
                     child:Row(
                       mainAxisAlignment: pw.MainAxisAlignment.center,
                         children: [
                           pw.Text(
                             '(${courseForm.courseCode})',
                             style: pw.TextStyle(
                                 font: boldArabicFont,
                                 fontSize: 14,
                                 fontWeight: FontWeight.bold,
                                 color: PdfColor.fromInt(0xFFFF0000)),
                           ),
                           pw.SizedBox(width: 5),
                           pw.Text(
                             '${courseForm.courseName}',
                             style: pw.TextStyle(
                                 font: boldArabicFont,
                                 fontSize: 14,
                                 fontWeight: FontWeight.bold,
                                 color: PdfColor.fromInt(0xFFFF0000)),
                           ),
                         ]
                     ),
                   ),
                  ],
                  ),
                ),
                headersWidget(headerTitlesData[2]!['ar']!),
                Table(
                    border: TableBorder.all(), children: [
                  TableRow(children: [
                    textSpan('${basicInformationData[13]!['ar']!}: ', courseForm.education_system),
                    textSpan('${basicInformationData[1]!['ar']!}: ', courseForm.programTitleBylaw),
                  ]),
                ]),
                Table(
                    border: TableBorder.all(),
                    tableWidth: TableWidth.max,
                    children: [
                      TableRow(children: [
                        textSpan('${basicInformationData[2]!['ar']!}: ', courseForm.courseName),
                        textSpan('${basicInformationData[3]!['ar']!}: ', courseForm.courseCode),
                      ]),
                    ]),
                Table(
                    border: TableBorder.all(),
                    tableWidth: TableWidth.max,
                    children: [
                      TableRow(children: [
                        textSpan('${basicInformationData[5]!['ar']!}: ', courseForm.semester),
                        textSpan('${basicInformationData[6]!['ar']!}: ', courseForm.level),
                        textSpan('${basicInformationData[4]!['ar']!}: ', courseForm.academicyear),
                      ]),
                    ]),
                Table(
                    border: TableBorder.all(),
                    tableWidth: TableWidth.max,
                    children: [
                      TableRow(children: [
                        textSpan('${basicInformationData[11]!['ar']!}: ', courseForm.dept_offering_the_course),
                      ]),
                    ]),
                Table(
                    border: TableBorder.all(),
                    tableWidth: TableWidth.max,
                    children: [
                      TableRow(children: [
                        textSpan('${basicInformationData[12]!['ar']!}: ', '${courseForm.prerequisite_name} (${courseForm.prerequisite_code})'),
                        textSpan('${basicInformationData[14]!['ar']!}: ', courseForm.course_type),
                      ]),
                    ]),
                Table(
                    border: TableBorder.all(),
                    tableWidth: TableWidth.max,
                    children: [
                      TableRow(children: [
                        textSpan('${basicInformationData[10]!['ar']!}: ', courseForm.lab),
                        textSpan('${basicInformationData[9]!['ar']!}: ', courseForm.tutorial),
                        textSpan('${basicInformationData[8]!['ar']!}: ', courseForm.lecture),
                        textSpan('${basicInformationData[7]!['ar']!}: ', courseForm.noofcredits),
                      ]),
                    ]),
                Table(
                    border: TableBorder.all(),
                    tableWidth: TableWidth.max,
                    children: [
                      TableRow(children: [
                        textSpan('${basicInformationData[16]!['ar']!}: ', courseForm.course_description_accreditation_body),
                      ]),
                    ]),
                Table(
                    border: TableBorder.all(),
                    tableWidth: TableWidth.max,
                    children: [
                      TableRow(children: [
                        textSpan('${basicInformationData[15]!['ar']!}: ', courseForm.course_description_approval_date),
                      ]),
                    ]),
                SizedBox(height: 10),
                //Course Content
                headersWidget('${headerTitlesData[6]!['ar']!}'),
                Container(
                  width: double.infinity,
                  child: Padding(
                    padding: EdgeInsets.all(10),
                    child: pw.Text(courseForm.courseContent!,
                        style: pw.TextStyle(
                          font: normalArabicFont,
                          fontSize: normalFontSize,
                        )),
                  ),
                  decoration: pw.BoxDecoration(
                    border: pw.Border.all(),
                  ),
                ),
              /*  SizedBox(height: 10),
                //course aim
                headersWidget('${headerTitlesData[3]!['ar']!}'),
                Container(
                  width: double.infinity,
                  child: Padding(
                    padding: EdgeInsets.all(10),
                    child: pw.Text(courseForm.courseAims!,
                        style: pw.TextStyle(
                          font: normalArabicFont,
                          fontSize: normalFontSize,
                        )),
                  ),
                  decoration: pw.BoxDecoration(
                    border: pw.Border.all(),
                  ),
                ),*/
              ],
            ),
        );
      },
    ),
  );

  pdf.addPage(
    pw.Page(
      margin: EdgeInsets.all(15),
      build: (pw.Context context) {
        return Directionality(
            textDirection:pw.TextDirection.rtl,
            child:  Column(
                children: [
                  header(),
                  //course ilos
                  headersWidget( headerTitlesData[4]!['ar']!,
                    s1:  headerTitlesData[5]!['ar']!,
                  ),
                  Table(
                      columnWidths: {
                        1: FlexColumnWidth(1),
                        0: FlexColumnWidth(3),
                      },
                      border: TableBorder.all(),
                      children: [
                        TableRow(children: [
                          Padding(
                              padding: EdgeInsets.all(3),
                            child: mixedTextWidget(courseForm.knowledgeAndUnderstanding!),
                          ),
                          Container(
                            width: 20,
                            child: Row(children: [Text('(a) ',style: TextStyle(fontSize: normalFontSize)),textolos(courseILOsData[1]!['ar']!.substring(4))]),
                          ),
                        ]),
                        TableRow(children: [
                          Padding(
                              padding: EdgeInsets.all(3),
                            child: mixedTextWidget(courseForm.intellectualSkills!),
                          ),
                          Container(
                              width: 20,
                            child: Row(children: [Text('(b) ',style: TextStyle(fontSize: normalFontSize)),textolos(courseILOsData[2]!['ar']!.substring(4))]),
                          ),
                        ]),
                        TableRow(children: [
                          Padding(
                              padding: EdgeInsets.all(3),
                            child: mixedTextWidget(courseForm.professionalPracticalSkills!),
                          ),
                          Container(
                            width: 20,
                            child: Row(children: [Text('(c) ',style: TextStyle(fontSize: normalFontSize)),textolos(courseILOsData[3]!['ar']!.substring(4))]),
                          ),
                        ]),
                        TableRow(children: [
                          Padding(
                              padding: EdgeInsets.all(3),
                            child: mixedTextWidget(courseForm.generalTransferableSkills!),
                          ),
                          Container(
                            width: 20,
                            child: Row(children: [Text('(d) ',style: TextStyle(fontSize: normalFontSize)),textolos(courseILOsData[4]!['ar']!.substring(4))]),
                          ),
                        ]),
                      ]),
                ]
            ),
        );
      },
    ),
  );

  pdf.addPage(pw.Page(
      margin: EdgeInsets.all(15),
      build: (pw.Context context) {
        return Directionality(
          textDirection: pw.TextDirection.rtl,
          child:  Column(
              children: [
                header(),
                Container(
                  padding: const pw.EdgeInsets.all(5),
                  width: double.infinity,
                  decoration: pw.BoxDecoration(
                    color: PdfColor.fromInt(headerPdfColor),
                    border: pw.Border.all(),
                    // borderRadius: BorderRadius.circular(12),
                  ),
                  child: Table(children: [
                    TableRow(children: [
                      Padding(
                        padding: EdgeInsets.only(left: 180),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: pw.Text(
                            'عدد الساعات الأسبوعية',
                            style: pw.TextStyle(
                              font: normalArabicFont,
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      pw.Text(
                        headerTitlesData[7]!['ar']!,
                        style: pw.TextStyle(
                          font:  boldArabicFont,
                          fontSize: 13,
                          color: PdfColor.fromInt(0xFFFF0000),
                        ),
                      ),
                    ])
                  ]),
                ),
                Table(
                    columnWidths: {
                      5: FlexColumnWidth(1.5),
                      4: FlexColumnWidth(8),
                      3: FlexColumnWidth(3),
                      2: FlexColumnWidth(3),
                      1: FlexColumnWidth(3),
                      0: FlexColumnWidth(8),
                    },
                    border: TableBorder.all(),
                    tableWidth: TableWidth.max,
                    children: [
                      TableRow(children: [
                        defaultTableText('اخري'),
                        defaultTableText('تعليم ذاتي (عملي ,تكليفات , ... )'),
                        defaultTableText('تدريب (عملي, ... )'),
                        defaultTableText('تدريس نظري (محاضرات, ... )'),
                        defaultTableText('موضوعات المقرر '),
                        defaultTableText('الأسبوع'),
                      ]),
                      TableRow(children: [
                        defaultTableText('${courseForm.labTableController11}'),
                        defaultTableText('${courseForm.firstTableController14}'),
                        defaultTableText('${courseForm.firstTableController13}'),
                        defaultTableText('${courseForm.firstTableController12}'),
                        defaultTableText('${courseForm.firstTableController11}', a: Alignment.centerRight),
                        defaultTableText('1'),
                      ]),
                      TableRow(children: [
                        defaultTableText('${courseForm.labTableController21}'),
                        defaultTableText('${courseForm.firstTableController24}'),
                        defaultTableText('${courseForm.firstTableController23}'),
                        defaultTableText('${courseForm.firstTableController22}'),
                        defaultTableText('${courseForm.firstTableController21}', a: Alignment.centerRight),
                        defaultTableText('2'),
                      ]),
                      TableRow(children: [
                        defaultTableText('${courseForm.labTableController31}'),
                        defaultTableText('${courseForm.firstTableController34}'),
                        defaultTableText('${courseForm.firstTableController33}'),
                        defaultTableText('${courseForm.firstTableController32}'),
                        defaultTableText('${courseForm.firstTableController31}', a: Alignment.centerRight),
                        defaultTableText('3'),
                      ]),
                      TableRow(children: [
                        defaultTableText('${courseForm.labTableController41}'),
                        defaultTableText('${courseForm.firstTableController44}'),
                        defaultTableText('${courseForm.firstTableController43}'),
                        defaultTableText('${courseForm.firstTableController42}'),
                        defaultTableText('${courseForm.firstTableController41}', a: Alignment.centerRight),
                        defaultTableText('4'),
                      ]),
                      TableRow(children: [
                        defaultTableText('${courseForm.labTableController51}'),
                        defaultTableText('${courseForm.firstTableController54}'),
                        defaultTableText('${courseForm.firstTableController53}'),
                        defaultTableText('${courseForm.firstTableController52}'),
                        defaultTableText('${courseForm.firstTableController51}', a: Alignment.centerRight),
                        defaultTableText('5'),
                      ]),
                      TableRow(children: [
                        defaultTableText('${courseForm.labTableController61}'),
                        defaultTableText('${courseForm.firstTableController64}'),
                        defaultTableText('${courseForm.firstTableController63}'),
                        defaultTableText('${courseForm.firstTableController62}'),
                        defaultTableText('${courseForm.firstTableController61}', a: Alignment.centerRight),
                        defaultTableText('6'),
                      ]),
                      TableRow(children: [
                        defaultTableText('${courseForm.labTableController71}'),
                        defaultTableText('${courseForm.firstTableController74}'),
                        defaultTableText('${courseForm.firstTableController73}'),
                        defaultTableText('${courseForm.firstTableController72}'),
                        defaultTableText('${courseForm.firstTableController71}', a: Alignment.centerRight),
                        defaultTableText('7'),
                      ]),
                    ]),
                Table(
                    tableWidth: TableWidth.max,
                    border: TableBorder.all(), columnWidths: {
                  0: FixedColumnWidth(25),
                  1: FixedColumnWidth(1.5),
                }, children: [
                  TableRow(children: [
                    defaultTableText('امتحان الميد ترم'),
                    defaultTableText('8'),
                  ]),
                ]),
                Table(
                    columnWidths: {
                      5: FlexColumnWidth(1.5),
                      4: FlexColumnWidth(8),
                      3: FlexColumnWidth(3),
                      2: FlexColumnWidth(3),
                      1: FlexColumnWidth(3),
                      0: FlexColumnWidth(8),
                    },
                    border: TableBorder.all(),
                    tableWidth: TableWidth.max,
                    children: [
                      TableRow(children: [
                        defaultTableText('${courseForm.labTableController81}'),
                        defaultTableText('${courseForm.firstTableController94}'),
                        defaultTableText('${courseForm.firstTableController93}'),
                        defaultTableText('${courseForm.firstTableController92}'),
                        defaultTableText('${courseForm.firstTableController91}', a: Alignment.centerRight),
                        defaultTableText('9'),
                      ]),
                      TableRow(children: [
                        defaultTableText('${courseForm.labTableController91}'),
                        defaultTableText('${courseForm.firstTableController104}'),
                        defaultTableText('${courseForm.firstTableController103}'),
                        defaultTableText('${courseForm.firstTableController102}'),
                        defaultTableText('${courseForm.firstTableController101}', a: Alignment.centerRight),
                        defaultTableText('10'),
                      ]),
                      TableRow(children: [
                        defaultTableText('${courseForm.labTableController101}'),
                        defaultTableText('${courseForm.firstTableController114}'),
                        defaultTableText('${courseForm.firstTableController113}'),
                        defaultTableText('${courseForm.firstTableController112}'),
                        defaultTableText('${courseForm.firstTableController111}',a: Alignment.centerRight),
                        defaultTableText('11'),
                      ]),
                      TableRow(children: [
                        defaultTableText('${courseForm.labTableController111}'),
                        defaultTableText('${courseForm.firstTableController124}'),
                        defaultTableText('${courseForm.firstTableController123}'),
                        defaultTableText('${courseForm.firstTableController122}'),
                        defaultTableText('${courseForm.firstTableController121}', a: Alignment.centerRight),
                        defaultTableText('12'),
                      ]),
                      TableRow(children: [
                        defaultTableText('مراجعة عامة  (online)'),
                        defaultTableText('${courseForm.firstTableController134}'),
                        defaultTableText('${courseForm.firstTableController133}'),
                        defaultTableText('${courseForm.firstTableController132}'),
                        defaultTableText('مراجعة عامة  (online)'),
                        defaultTableText('13'),
                      ]),
                    ]),
                Table(
                    tableWidth: TableWidth.max,
                    border: TableBorder.all(), columnWidths: {
                  4: FlexColumnWidth(9.5),
                  3: FlexColumnWidth(3),
                  2: FlexColumnWidth(3),
                  1: FlexColumnWidth(3),
                  0: FlexColumnWidth(8),
                }, children: [
                  TableRow(children: [
                    pw.Container(
                      color: PdfColor.fromInt(headerPdfColor),
                      height: 22,
                      width: 30,
                    ),
                    defaultTableText('${courseForm.firstTableController144}'),
                    defaultTableText('${courseForm.firstTableController143}'),
                    defaultTableText('${courseForm.firstTableController142}'),
                    defaultTableText('إجمالى الساعات'),
                  ]),
                ]),
              ]
          ),
        );
      }));

  /*
//coures outline
  pdf.addPage(pw.Page(
      margin: EdgeInsets.all(15),
      build: (pw.Context context) {
        return Directionality(
          textDirection: pw.TextDirection.rtl,
          child:  Column(
              children: [
                header(),
                Container(
                  padding: const pw.EdgeInsets.all(5),
                  width: double.infinity,
                  decoration: pw.BoxDecoration(
                    color: PdfColor.fromInt(headerPdfColor),
                    border: pw.Border.all(),
                    // borderRadius: BorderRadius.circular(12),
                  ),
                  child: Table(children: [
                    TableRow(children: [
                      Padding(
                        padding: EdgeInsets.only(right: 40),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: pw.Text(
                            'عدد الساعات الأسبوعية',
                            style: pw.TextStyle(
                              font: normalArabicFont,
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      pw.Text(
                        headerTitlesData[7]!['ar']!,
                        style: pw.TextStyle(
                          font:  boldArabicFont,
                          fontSize: 13,
                          color: PdfColor.fromInt(0xFFFF0000),
                        ),
                      ),
                    ])
                  ]),
                ),
                Table(
                    columnWidths: {
                      3: FlexColumnWidth(2),
                      2: FlexColumnWidth(8),
                      1: FlexColumnWidth(2),
                      0: FlexColumnWidth(2),
                    },
                    border: TableBorder.all(),
                    tableWidth: TableWidth.max,
                    children: [
                      TableRow(children: [
                        defaultTableText('تطبيقي'),
                        defaultTableText('محاضرة'),
                        defaultTableText('موضوعات المقرر '),
                        defaultTableText('الأسبوع'),
                      ]),
                      TableRow(children: [
                        defaultTableText('${courseForm.firstTableController13}'),
                        defaultTableText('${courseForm.firstTableController12}'),
                        defaultTableText('${courseForm.firstTableController11}', a: Alignment.centerRight),
                        defaultTableText('1'),
                      ]),
                      TableRow(children: [
                        defaultTableText('${courseForm.firstTableController23}'),
                        defaultTableText('${courseForm.firstTableController22}'),
                        defaultTableText('${courseForm.firstTableController21}', a: Alignment.centerRight),
                        defaultTableText('2'),
                      ]),
                      TableRow(children: [
                        defaultTableText('${courseForm.firstTableController33}'),
                        defaultTableText('${courseForm.firstTableController32}'),
                        defaultTableText('${courseForm.firstTableController31}', a: Alignment.centerRight),
                        defaultTableText('3'),
                      ]),
                      TableRow(children: [
                        defaultTableText('${courseForm.firstTableController43}'),
                        defaultTableText('${courseForm.firstTableController42}'),
                        defaultTableText('${courseForm.firstTableController41}', a: Alignment.centerRight),
                        defaultTableText('4'),
                      ]),
                      TableRow(children: [
                        defaultTableText('${courseForm.firstTableController53}'),
                        defaultTableText('${courseForm.firstTableController52}'),
                        defaultTableText('${courseForm.firstTableController51}', a: Alignment.centerRight),
                        defaultTableText('5'),
                      ]),
                      TableRow(children: [
                        defaultTableText('${courseForm.firstTableController63}'),
                        defaultTableText('${courseForm.firstTableController62}'),
                        defaultTableText('${courseForm.firstTableController61}', a: Alignment.centerRight),
                        defaultTableText('6'),
                      ]),
                      TableRow(children: [
                        defaultTableText('${courseForm.firstTableController73}'),
                        defaultTableText('${courseForm.firstTableController72}'),
                        defaultTableText('${courseForm.firstTableController71}', a: Alignment.centerRight),
                        defaultTableText('7'),
                      ]),
                    ]),
                Table(
                    border: TableBorder.all(), columnWidths: {
                  1: FixedColumnWidth(2),
                  0: FixedColumnWidth(12),
                }, children: [
                  TableRow(children: [
                    defaultTableText('امتحان الميد ترم'),
                    defaultTableText('8'),
                  ]),
                ]),
                Table(
                    columnWidths: {
                      3: FlexColumnWidth(2),
                      2: FlexColumnWidth(8),
                      1: FlexColumnWidth(2),
                      0: FlexColumnWidth(2),
                    },
                    border: TableBorder.all(),
                    tableWidth: TableWidth.max,
                    children: [
                      TableRow(children: [
                        defaultTableText('${courseForm.firstTableController93}'),
                        defaultTableText('${courseForm.firstTableController92}'),
                        defaultTableText('${courseForm.firstTableController91}', a: Alignment.centerRight),
                        defaultTableText('9'),
                      ]),
                      TableRow(children: [
                        defaultTableText('${courseForm.firstTableController103}'),
                        defaultTableText('${courseForm.firstTableController102}'),
                        defaultTableText('${courseForm.firstTableController101}', a: Alignment.centerRight),
                        defaultTableText('10'),
                      ]),
                      TableRow(children: [
                        defaultTableText('${courseForm.firstTableController113}'),
                        defaultTableText('${courseForm.firstTableController112}'),
                        defaultTableText('${courseForm.firstTableController111}',a: Alignment.centerRight),
                        defaultTableText('11'),
                      ]),
                      TableRow(children: [
                        defaultTableText('${courseForm.firstTableController123}'),
                        defaultTableText('${courseForm.firstTableController122}'),
                        defaultTableText('${courseForm.firstTableController121}', a: Alignment.centerRight),
                        defaultTableText('12'),
                      ]),
                      TableRow(children: [
                        defaultTableText('${courseForm.firstTableController133}'),
                        defaultTableText('${courseForm.firstTableController132}'),
                        defaultTableText('مراجعة عامة  (online)'),
                        defaultTableText('13'),
                      ]),
                    ]),
                Table(
                    border: TableBorder.all(), columnWidths: {
                  2: FlexColumnWidth(10),
                  1: FlexColumnWidth(2),
                  0: FlexColumnWidth(2),
                }, children: [
                  TableRow(children: [
                    defaultTableText('${courseForm.firstTableController143}'),
                    defaultTableText('${courseForm.firstTableController142}'),
                    defaultTableText('إجمالى الساعات'),
                  ]),
                ]),
              ]
          ),
        );
      }));

  if (c.number(courseForm.lab)+c.number(courseForm.tutorial)>0){
    //course lab
    pdf.addPage(
      pw.Page(
        margin: EdgeInsets.all(15),
        build: (pw.Context context) {
          return Directionality(
              textDirection: pw.TextDirection.rtl,
              child: Column(
                  children: [
                    header(),
                    //(5) Course Topics Taught
                    headersWidget(headerTitlesData[11]!['ar']!),
                    Table(
                        columnWidths: {
                          2: FlexColumnWidth(1),
                          1: FlexColumnWidth(8),
                          0: FlexColumnWidth(2),
                        },
                        border: TableBorder.all(),
                        tableWidth: TableWidth.max,
                        children: [
                          TableRow(children: [
                            defaultTableText('الساعات'),
                            defaultTableText('موضوعات التطبيقى / العملى '),
                            defaultTableText('الأسبوع'),
                          ]),
                          TableRow(children: [
                            defaultTableText('${courseForm.firstTableController14}'),
                            defaultTableText('${courseForm.labTableController11}', a: Alignment.centerRight),
                            defaultTableText('1'),
                          ]),
                          TableRow(children: [
                            defaultTableText('${courseForm.firstTableController24}'),
                            defaultTableText('${courseForm.labTableController21}', a: Alignment.centerRight),
                            defaultTableText('2'),
                          ]),
                          TableRow(children: [
                            defaultTableText('${courseForm.firstTableController34}'),
                            defaultTableText('${courseForm.labTableController31}', a: Alignment.centerRight),
                            defaultTableText('3'),
                          ]),
                          TableRow(children: [
                            defaultTableText('${courseForm.firstTableController44}'),
                            defaultTableText('${courseForm.labTableController41}', a: Alignment.centerRight),
                            defaultTableText('4'),
                          ]),
                          TableRow(children: [
                            defaultTableText('${courseForm.firstTableController54}'),
                            defaultTableText('${courseForm.labTableController51}', a: Alignment.centerRight),
                            defaultTableText('5'),
                          ]),
                          TableRow(children: [
                            defaultTableText('${courseForm.firstTableController64}'),
                            defaultTableText('${courseForm.labTableController61}', a: Alignment.centerRight),
                            defaultTableText('6'),
                          ]),
                          TableRow(children: [
                            defaultTableText('${courseForm.firstTableController74}'),
                            defaultTableText('${courseForm.labTableController71}', a: Alignment.centerRight),
                            defaultTableText('7'),
                          ]),
                        ]),
                    Table(border: TableBorder.all(), columnWidths: {
                      1: FixedColumnWidth(1),
                      0: FixedColumnWidth(10),
                    }, children: [
                      TableRow(children: [
                        defaultTableText('امتحان الميد ترم'),
                        defaultTableText('8'),
                      ]),
                    ]),
                    Table(
                        columnWidths: {
                          2: FlexColumnWidth(1),
                          1: FlexColumnWidth(8),
                          0: FlexColumnWidth(2),
                        },
                        border: TableBorder.all(),
                        tableWidth: TableWidth.max,
                        children: [
                          TableRow(children: [
                            defaultTableText('${courseForm.firstTableController94}'),
                            defaultTableText('${courseForm.labTableController81}', a: Alignment.centerRight),
                            defaultTableText('9'),
                          ]),
                          TableRow(children: [
                            defaultTableText('${courseForm.firstTableController104}'),
                            defaultTableText('${courseForm.labTableController91}', a: Alignment.centerRight),
                            defaultTableText('10'),
                          ]),
                          TableRow(children: [
                            defaultTableText('${courseForm.firstTableController114}'),
                            defaultTableText('${courseForm.labTableController101}', a: Alignment.centerRight),
                            defaultTableText('11'),
                          ]),
                          TableRow(children: [
                            defaultTableText('${courseForm.firstTableController124}'),
                            defaultTableText('${courseForm.labTableController111}', a: Alignment.centerRight),
                            defaultTableText('12'),
                          ]),
                          TableRow(children: [
                            defaultTableText('${courseForm.firstTableController134}'),
                            defaultTableText('مراجعة عامة  (online)'),
                            defaultTableText('13'),
                          ]),
                        ]),
                    Table(border: TableBorder.all(), columnWidths: {
                      1: FlexColumnWidth(9),
                      0: FlexColumnWidth(2),
                    }, children: [
                      TableRow(children: [
                        defaultTableText('${courseForm.firstTableController144}'),
                        defaultTableText('إجمالى الساعات'),
                      ]),
                    ]),
                  ]
              ),
          );
        },
      ),
    );
  }
*/
  /*
    pdf.addPage(
      pw.Page(
        margin: EdgeInsets.all(15),
        build: (pw.Context context) {
          return Directionality(
            textDirection: pw.TextDirection.rtl,
            child:  Column(
              children: [
                header(),
                headersWidget(headerTitlesData[8]!['ar']!),
                Table(
                    border: TableBorder.all(),
                    tableWidth: TableWidth.max,
                    children: [
                  TableRow(
                      children: [
                    defaultCheekBox(courseForm.c3 == 'true' ? true : false, s:strategiesAR[2],),
                    defaultCheekBox(courseForm.c2 == 'true' ? true : false, s:strategiesAR[1],),
                    defaultCheekBox(courseForm.c1 == 'true' ? true : false, s:strategiesAR[0]),
                  ],
                  ),
                  TableRow(
                      children: [
                    defaultCheekBox(courseForm.c6 == 'true' ? true : false, s:strategiesAR[5],),
                    defaultCheekBox(courseForm.c5 == 'true' ? true : false, s:strategiesAR[4],),
                    defaultCheekBox(courseForm.c4 == 'true' ? true : false, s:strategiesAR[3],),
                  ],
                  ),
                  TableRow(
                      children: [
                    defaultCheekBox(courseForm.c9 == 'true' ? true : false, s:strategiesAR[8],),
                    defaultCheekBox(courseForm.c8 == 'true' ? true : false, s:strategiesAR[7],),
                    defaultCheekBox(courseForm.c7 == 'true' ? true : false, s:strategiesAR[6],),
                  ],
                  ),
                ],
                ),
                SizedBox(height: 5),
                //Student's Assessment
                headersWidget(headerTitlesData[9]!['ar']!),
                Table(
                    columnWidths: {
                      3: FlexColumnWidth(8),
                      2: FlexColumnWidth(2),
                      1: FlexColumnWidth(3),
                      0: FlexColumnWidth(2),
                    },
                    border: TableBorder.all(),
                    tableWidth: TableWidth.max,
                    children: [
                      TableRow(
                        children: [
                        defaultTableText('الإسبوع'),
                        defaultTableText('النسبة'),
                        defaultTableText('الدرجة'),
                        defaultTableText('أساليب التقويم'),
                      ],
                      ),
                      TableRow(
                          children: [
                        defaultTableText('${courseForm.secondTableController43}'),
                        defaultTableText('${courseForm.secondTableController42}'),
                        defaultTableText('${courseForm.secondTableController41}'),
                        defaultTableText(studentAssessmentData[6]!['ar']!),
                      ],
                      ),
                      TableRow(
                        children: [
                        defaultTableText('${courseForm.secondTableController53}'),
                        defaultTableText('${courseForm.secondTableController52}'),
                        defaultTableText('${courseForm.secondTableController51}'),
                        defaultTableText(studentAssessmentData[1]!['ar']!),
                      ],
                      ),
                      TableRow(
                          children: [
                        defaultTableText('${courseForm.secondTableController63}'),
                        defaultTableText('${courseForm.secondTableController62}'),
                        defaultTableText('${courseForm.secondTableController61}'),
                        defaultTableText(studentAssessmentData[2]!['ar']!),
                      ],
                      ),
                      TableRow(
                          children: [
                        defaultTableText('${courseForm.secondTableController73}'),
                        defaultTableText('${courseForm.secondTableController72}'),
                        defaultTableText('${courseForm.secondTableController71}'),
                        defaultTableText(studentAssessmentData[3]!['ar']!),
                      ],
                      ),
                      TableRow(
                          children: [
                        defaultTableText('${courseForm.secondTableController13}'),
                        defaultTableText('${courseForm.secondTableController12}'),
                        defaultTableText('${courseForm.secondTableController11}'),
                        defaultTableText(studentAssessmentData[4]!['ar']!),
                      ],
                      ),
                      TableRow(
                          children: [
                        defaultTableText('${courseForm.secondTableController23}'),
                        defaultTableText('${courseForm.secondTableController22}'),
                        defaultTableText('${courseForm.secondTableController21}'),
                        defaultTableText(studentAssessmentData[5]!['ar']!),
                      ],
                      ),
                      TableRow(
                        children: [
                          pw.Container(
                            color: PdfColor.fromInt(headerPdfColor),
                            height: 32,
                            width: 10,
                          ),
                          defaultTableText('${courseForm.secondTableController82}'),
                          defaultTableText('${courseForm.secondTableController81}'),
                          defaultTableText('اجمالي'),
                          //   defaultTableText('${courseForm.secondTableController83}'),
                        ],
                      ),
                    ],
                ),
                SizedBox(height: 5),
                headersWidget(headerTitlesData[10]!['ar']!),
                Table(
                    columnWidths: {
                      1: const FlexColumnWidth(1),
                      0: const FlexColumnWidth(3),
                    },
                    border: TableBorder.all(),
                    children: [
                      TableRow(children: [
                        Padding(
                            padding: EdgeInsets.all(10),
                            child: pw.Text(courseForm.notes!,style: pw.TextStyle(font: normalArabicFont))),
                        Container(
                          width: 25,
                          child: textolos(textBooksAndReferencesData[1]!['ar']!),
                        ),
                      ]),
                      TableRow(children: [
                        Padding(
                            padding: EdgeInsets.all(10),
                            child: pw.Text(courseForm.textBooks!,style: pw.TextStyle(font: normalArabicFont))),
                        Container(
                          width: 25,
                          child: textolos(textBooksAndReferencesData[2]!['ar']!),
                        ),
                      ]),
                      TableRow(children: [
                        Padding(
                            padding: EdgeInsets.all(10),
                            child: pw.Text(courseForm.recommendedBooks!,style: pw.TextStyle(font:normalArabicFont))),
                        Container(
                          width: 25,
                          child: textolos(textBooksAndReferencesData[3]!['ar']!),
                        ),
                      ]),
                      TableRow(children: [
                        Padding(
                            padding: EdgeInsets.all(10),
                            child: pw.Text(courseForm.periodicals!,style: pw.TextStyle(font: normalArabicFont))),
                        Container(
                          width: 25,
                          child: textolos(textBooksAndReferencesData[4]!['ar']!),),
                      ]),
                    ]),
              ],
            ),
          );
        },
      ),
    );
*/
  pdf.addPage(
    pw.Page(
      margin: EdgeInsets.all(15),
      build: (pw.Context context) {
        return Directionality(
          textDirection: pw.TextDirection.rtl,
          child:  Column(
            children: [
              header(),
              headersWidget(headerTitlesData[8]!['ar']!),
              Table(
                border: TableBorder.all(),
                tableWidth: TableWidth.max,
                children: [
                  TableRow(
                    children: [
                      defaultCheekBox(courseForm.c3 == 'true' ? true : false, s:strategiesAR[2],),
                      defaultCheekBox(courseForm.c2 == 'true' ? true : false, s:strategiesAR[1],),
                      defaultCheekBox(courseForm.c1 == 'true' ? true : false, s:strategiesAR[0]),
                    ],
                  ),
                  TableRow(
                    children: [
                      defaultCheekBox(courseForm.c6 == 'true' ? true : false, s:strategiesAR[5],),
                      defaultCheekBox(courseForm.c5 == 'true' ? true : false, s:strategiesAR[4],),
                      defaultCheekBox(courseForm.c4 == 'true' ? true : false, s:strategiesAR[3],),
                    ],
                  ),
                  TableRow(
                    children: [
                      defaultCheekBox(courseForm.c9 == 'true' ? true : false, s:strategiesAR[8],),
                      defaultCheekBox(courseForm.c8 == 'true' ? true : false, s:strategiesAR[7],),
                      defaultCheekBox(courseForm.c7 == 'true' ? true : false, s:strategiesAR[6],),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 15),
              //Student's Assessment
              headersWidget(headerTitlesData[9]!['ar']!),

              Table(
                columnWidths: {
                  3: FlexColumnWidth(8),
                  2: FlexColumnWidth(2),
                  1: FlexColumnWidth(3),
                  0: FlexColumnWidth(2),
                },
                border: TableBorder.all(),
                tableWidth: TableWidth.max,
                children: [
                  TableRow(
                    children: [
                      defaultTableText('الإسبوع'),
                      defaultTableText('النسبة'),
                      defaultTableText('الدرجة'),
                      defaultTableText('أساليب التقويم'),
                    ],
                  ),
                ],
              ),

              Table(
                  columnWidths: {
                    1: FlexColumnWidth(1),
                    0: FlexColumnWidth(10),
                  },
                border: TableBorder.all(),
                children: [
                  TableRow(
                      children: [
                      Column(
                        children: [
                          Table(
                            columnWidths: {
                              3: FlexColumnWidth(6.62),
                              2: FlexColumnWidth(2),
                              1: FlexColumnWidth(3),
                              0: FlexColumnWidth(2),
                            },
                            border: TableBorder.all(),
                            children: [
                              TableRow(
                                children: [
                                  defaultTableText('${courseForm.secondTableController43}'),
                                  defaultTableText('${courseForm.secondTableController42}'),
                                  defaultTableText('${courseForm.secondTableController41}'),
                                  defaultTableText(studentAssessmentData[6]!['ar']!),
                                ],
                              ),
                              TableRow(
                                children: [
                                  defaultTableText('${courseForm.secondTableController53}'),
                                  defaultTableText('${courseForm.secondTableController52}'),
                                  defaultTableText('${courseForm.secondTableController51}'),
                                  defaultTableText(studentAssessmentData[1]!['ar']!),
                                ],
                              ),
                              TableRow(
                                children: [
                                  defaultTableText('${courseForm.secondTableController63}'),
                                  defaultTableText('${courseForm.secondTableController62}'),
                                  defaultTableText('${courseForm.secondTableController61}'),
                                  defaultTableText(studentAssessmentData[2]!['ar']!),
                                ],
                              ),
                              TableRow(
                                children: [
                                  defaultTableText('${courseForm.secondTableController73}'),
                                  defaultTableText('${courseForm.secondTableController72}'),
                                  defaultTableText('${courseForm.secondTableController71}'),
                                  defaultTableText(studentAssessmentData[3]!['ar']!),
                                ],
                              ),
                            ],
                          ),
                        ]
                      ),
                     Padding(padding: EdgeInsets.all(5),child: pw.Text('أعمال السنة بالمقرر',style: pw.TextStyle(font: boldArabicFont)),),
                      ],
                  ),
                ]
              ),

              Table(
                  columnWidths: {
                    3: FlexColumnWidth(8),
                    2: FlexColumnWidth(2),
                    1: FlexColumnWidth(3),
                    0: FlexColumnWidth(2),
                  },
                border: TableBorder.all(),
                children: [
                  TableRow(
                    children: [
                      defaultTableText('${courseForm.secondTableController13}'),
                      defaultTableText('${courseForm.secondTableController12}'),
                      defaultTableText('${courseForm.secondTableController11}'),
                      defaultTableText(studentAssessmentData[4]!['ar']!),
                    ],
                  ),
                  TableRow(
                    children: [
                      defaultTableText('${courseForm.secondTableController23}'),
                      defaultTableText('${courseForm.secondTableController22}'),
                      defaultTableText('${courseForm.secondTableController21}'),
                      defaultTableText(studentAssessmentData[5]!['ar']!),
                    ],
                  ),
                  TableRow(
                    children: [
                      pw.Container(
                        color: PdfColor.fromInt(headerPdfColor),
                        height: 22,
                        width: 10,
                      ),
                      defaultTableText('${courseForm.secondTableController82}'),
                      defaultTableText('${courseForm.secondTableController81}'),
                      defaultTableText('اجمالي'),
                      //   defaultTableText('${courseForm.secondTableController83}'),
                    ],
                  ),
                ]
              ),

              SizedBox(height: 15),
              headersWidget(headerTitlesData[10]!['ar']!),
              Table(
                  columnWidths: {
                    1: const FlexColumnWidth(1),
                    0: const FlexColumnWidth(3),
                  },
                  border: TableBorder.all(),
                  children: [
                    TableRow(children: [
                      Padding(
                          padding: EdgeInsets.all(10),
                          child: pw.Text(courseForm.notes!,style: pw.TextStyle(font: normalArabicFont,fontSize: normalFontSize,))),
                      Container(
                        width: 25,
                        child: textolos(textBooksAndReferencesData[1]!['ar']!),
                      ),
                    ]),
                    TableRow(children: [
                      Padding(
                          padding: EdgeInsets.all(10),
                          child: pw.Text(courseForm.textBooks!,style: pw.TextStyle(font: normalArabicFont,fontSize: normalFontSize,))),
                      Container(
                        width: 25,
                        child: textolos(textBooksAndReferencesData[2]!['ar']!),
                      ),
                    ]),
                    TableRow(children: [
                      Padding(
                          padding: EdgeInsets.all(10),
                          child: pw.Text(courseForm.recommendedBooks!,style: pw.TextStyle(font:normalArabicFont,fontSize: normalFontSize,))),
                      Container(
                        width: 25,
                        child: textolos(textBooksAndReferencesData[3]!['ar']!),
                      ),
                    ]),
                    TableRow(children: [
                      Padding(
                          padding: EdgeInsets.all(10),
                          child: pw.Text(courseForm.periodicals!,style: pw.TextStyle(font: normalArabicFont,fontSize: normalFontSize,))),
                      Container(
                        width: 25,
                        child: textolos(textBooksAndReferencesData[4]!['ar']!),),
                    ]),
                  ]),
              SizedBox(height: 15),
              Column(
                children: [
                  Row(
                    children: [
                      pw.Spacer(),
                      textSpan('أستاذ المقرر',''),
                      pw.Spacer(),
                      textSpan('رئيس البرنامج',''),
                      pw.Spacer(),
                    ],
                  ),
                  Row(
                    children: [
                      pw.Spacer(),
                      textSpan('',ctvsall1.courseLecturer),
                      pw.Spacer(),
                      textSpan('',courseForm.director),
                      pw.Spacer(),
                    ],
                  ),
                ],
              ),
            ],
          ),
        );
      },
    ),
  );/*
//CTVSALL
  pdf.addPage(pw.Page(
      margin: EdgeInsets.all(15),
      build: (pw.Context context) {
        return Directionality(
          textDirection: pw.TextDirection.rtl,
          child:  Column(
            children: [
              header(),
              headersWidget(headerTitlesData[12]!['ar']!),
              Table(
                defaultVerticalAlignment: TableCellVerticalAlignment.middle,
                border: TableBorder.all(),
                columnWidths: {
                  4: const FlexColumnWidth(0.95),
                  3: const FlexColumnWidth(4.18),
                  2: const FlexColumnWidth(7.15),
                  1: const FlexColumnWidth(12.2),
                  0: const FlexColumnWidth(8.65),
                },
                children: [
                  TableRow(children: [
                    defaultTableText(headerTitlesData[9]!['ar']!.substring(3), c: PdfColors.red),
                    defaultTableText(headerTitlesData[8]!['ar']!.substring(3), c: PdfColors.red),
                    defaultTableText(headerTitlesData[4]!['ar']!.substring(3), c: PdfColors.red),
                    defaultTableText('موضوعات المقرر', c: PdfColors.red),
                    defaultTableText('م', c: PdfColors.red, p: 0),
                  ]),
                ],
              ),
              Table(
                  defaultVerticalAlignment: TableCellVerticalAlignment.middle,
                  columnWidths: {
                    19: FixedColumnWidth(
                        16), // First column has a fixed width of 50 pixels
                    18: FixedColumnWidth(
                        69.6), // First column has a fixed width of 50 pixels
                    for (int i = 17; i > 13; i--)
                      i: FlexColumnWidth(3.15), // All other columns are equal
                    for (int i = 13; i > 4; i--)
                      i: FlexColumnWidth(2.4), // All other columns are equal
                    for (int i = 4; i >=0 ; i--)
                      i: FlexColumnWidth(3.05), // All other columns are equal
                  },
                  border: TableBorder.all(),
                  // tableWidth: TableWidth.max,
                  children: [
                    TableRow(children: [
                      defaultLastTableText(studentAssessmentData[5]!['ar']!),
                      defaultLastTableText(studentAssessmentData[4]!['ar']!),
                      defaultLastTableText(studentAssessmentData[3]!['ar']!),
                      defaultLastTableText(studentAssessmentData[2]!['ar']!),
                      defaultLastTableText(studentAssessmentData[1]!['ar']!),
                      defaultLastTableText(strategiesAR[8]),
                      defaultLastTableText(strategiesAR[5]),
                      defaultLastTableText(strategiesAR[2]),
                      defaultLastTableText(strategiesAR[7]),
                      defaultLastTableText(strategiesAR[4]),
                      defaultLastTableText(strategiesAR[1]),
                      defaultLastTableText(strategiesAR[6]),
                      defaultLastTableText(strategiesAR[3]),
                      defaultLastTableText(strategiesAR[0]),
                      defaultLastTableText(courseILOsData[4]!['ar']!.substring(3)),
                      defaultLastTableText(courseILOsData[3]!['ar']!.substring(3)),
                      defaultLastTableText(courseILOsData[2]!['ar']!.substring(3)),
                      defaultLastTableText(courseILOsData[1]!['ar']!.substring(3)),
                      Container(color: PdfColors.grey, height: 35),
                      Container(color: PdfColors.grey, height: 35),
                    ]),
                    TableRow(children: [
                      defaultCheekBox(ctvsall1.finalExam1 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.midterm1 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.lab1 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.quizzes1 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.assignments1 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.project1 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.self1 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.collaborative1 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.critical1 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.problem1 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.distance1 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.brainstorming1 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.active1 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.direct1 == 'true' ? true : false),
                      lastTableText(ctvsalll.generalController1 ?? '-'),
                      lastTableText(ctvsalll.professionalController1 ?? '-'),
                      lastTableText(ctvsalll.intellectualController1 ?? '-'),
                      lastTableText(ctvsalll.knowledgeController1 ?? '-'),
                      lastTableText(ctvsalll.courseTopicsController1 ?? '-'),
                      defaultLastTableText('1'),

                    ]),
                    TableRow(children: [
                      defaultCheekBox(ctvsall1.finalExam2 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.midterm2 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.lab2 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.quizzes2 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.assignments2 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.project2 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.self2 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.collaborative2 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.critical2 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.problem2 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.distance2 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.brainstorming2 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.active2 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.direct2 == 'true' ? true : false),
                      lastTableText(ctvsalll.generalController2 ?? '-'),
                      lastTableText(ctvsalll.professionalController2 ?? '-'),
                      lastTableText(ctvsalll.intellectualController2 ?? '-'),
                      lastTableText(ctvsalll.knowledgeController2 ?? '-'),
                      lastTableText(ctvsalll.courseTopicsController2 ?? '-'),
                      defaultLastTableText('2'),

                    ]),
                    TableRow(children: [
                      defaultCheekBox(ctvsall1.finalExam3 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.midterm3 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.lab3 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.quizzes3 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.assignments3 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.project3 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.self3 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.collaborative3 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.critical3 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.problem3 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.distance3 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.brainstorming3 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.active3 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.direct3 == 'true' ? true : false),
                      lastTableText(ctvsalll.generalController3 ?? '-'),
                      lastTableText(ctvsalll.professionalController3 ?? '-'),
                      lastTableText(ctvsalll.intellectualController3 ?? '-'),
                      lastTableText(ctvsalll.knowledgeController3 ?? '-'),
                      lastTableText(ctvsalll.courseTopicsController3 ?? '-'),
                      defaultLastTableText('3'),
                    ]),
                    TableRow(children: [
                      defaultCheekBox(ctvsall1.finalExam4 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.midterm4 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.lab4 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.quizzes4 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.assignments4 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.project4 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.self4 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.collaborative4 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.critical4 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.problem4 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.distance4 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.brainstorming4 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.active4 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.direct4 == 'true' ? true : false),
                      lastTableText(ctvsalll.generalController4 ?? '-'),
                      lastTableText(ctvsalll.professionalController4 ?? '-'),
                      lastTableText(ctvsalll.intellectualController4 ?? '-'),
                      lastTableText(ctvsalll.knowledgeController4 ?? '-'),
                      lastTableText(ctvsalll.courseTopicsController4 ?? '-'),
                      defaultLastTableText('4'),
                    ]),
                    TableRow(children: [
                      defaultCheekBox(ctvsall1.finalExam5 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.midterm5 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.lab5 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.quizzes5 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.assignments5 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.project5 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.self5 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.collaborative5 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.critical5 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.problem5 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.distance5 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.brainstorming5 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.active5 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.direct5 == 'true' ? true : false),
                      lastTableText(ctvsalll.generalController5 ?? '-'),
                      lastTableText(ctvsalll.professionalController5 ?? '-'),
                      lastTableText(ctvsalll.intellectualController5 ?? '-'),
                      lastTableText(ctvsalll.knowledgeController5 ?? '-'),
                      lastTableText(ctvsalll.courseTopicsController5 ?? '-'),
                      defaultLastTableText('5'),

                    ]),
                    TableRow(children: [
                      defaultCheekBox(ctvsall1.finalExam6 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.midterm6 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.lab6 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.quizzes6 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.assignments6 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.project6 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.self6 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.collaborative6 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.critical6 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.problem6 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.distance6 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.brainstorming6 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.active6 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.direct6 == 'true' ? true : false),
                      lastTableText(ctvsalll.generalController6 ?? '-'),
                      lastTableText(ctvsalll.professionalController6 ?? '-'),
                      lastTableText(ctvsalll.intellectualController6 ?? '-'),
                      lastTableText(ctvsalll.knowledgeController6 ?? '-'),
                      lastTableText(ctvsalll.courseTopicsController6 ?? '-'),
                      defaultLastTableText('6'),

                    ]),
                    TableRow(children: [
                      defaultCheekBox(ctvsall1.finalExam7 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.midterm7 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.lab7 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.quizzes7 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.assignments7 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.project7 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.self7 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.collaborative7 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.critical7 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.problem7 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.distance7 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.brainstorming7 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.active7 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.direct7 == 'true' ? true : false),
                      lastTableText(ctvsalll.generalController7 ?? '-'),
                      lastTableText(ctvsalll.professionalController7 ?? '-'),
                      lastTableText(ctvsalll.intellectualController7 ?? '-'),
                      lastTableText(ctvsalll.knowledgeController7 ?? '-'),
                      lastTableText(ctvsalll.courseTopicsController7 ?? '-'),
                      defaultLastTableText('7'),
                    ]),
                  ]),
              Table(
                  columnWidths: {
                    1: FixedColumnWidth(
                        1), // First column has a fixed width of 50 pixels
                    0: FixedColumnWidth(
                        34), // First column has a fixed width of 50 pixels
                  },
                  border: TableBorder.all(),
                  children: [
                    TableRow(children: [
                      defaultLastTableText(studentAssessmentData[4]!['ar']!),
                      defaultLastTableText('8'),
                    ]),
                  ]),
              Table(
                  defaultVerticalAlignment: TableCellVerticalAlignment.middle,
                  columnWidths: {
                    19: FixedColumnWidth(
                        16), // First column has a fixed width of 50 pixels
                    18: FixedColumnWidth(
                        69.6), // First column has a fixed width of 50 pixels
                    for (int i = 17; i > 13; i--)
                      i: FlexColumnWidth(3.15), // All other columns are equal
                    for (int i = 13; i > 4; i--)
                      i: FlexColumnWidth(2.4), // All other columns are equal
                    for (int i = 4; i >=0 ; i--)
                      i: FlexColumnWidth(3.05), // All other columns are equal
                  },
                  border: TableBorder.all(),
                  // tableWidth: TableWidth.max,
                  children: [
                    TableRow(children: [
                      defaultCheekBox(ctvsall1.finalExam9 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.midterm9 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.lab9 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.quizzes9 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.assignments9 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.project9 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.self9 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.collaborative9 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.critical9 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.problem9 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.distance9 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.brainstorming9 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.active9 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.direct9 == 'true' ? true : false),
                      lastTableText(ctvsalll.generalController9 ?? '-'),
                      lastTableText(ctvsalll.professionalController9 ?? '-'),
                      lastTableText(ctvsalll.intellectualController9 ?? '-'),
                      lastTableText(ctvsalll.knowledgeController9 ?? '-'),
                      lastTableText(ctvsalll.courseTopicsController9 ?? '-'),
                      defaultLastTableText('9'),

                    ]),
                    TableRow(children: [
                      defaultCheekBox(ctvsall1.finalExam10 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.midterm10 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.lab10 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.quizzes10 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.assignments10 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.project10 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.self10 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.collaborative10 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.critical10 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.problem10 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.distance10 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.brainstorming10 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.active10 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.direct10 == 'true' ? true : false),
                      lastTableText(ctvsalll.generalController10 ?? '-'),
                      lastTableText(ctvsalll.professionalController10 ?? '-'),
                      lastTableText(ctvsalll.intellectualController10 ?? '-'),
                      lastTableText(ctvsalll.knowledgeController10 ?? '-'),
                      lastTableText(ctvsalll.courseTopicsController10 ?? '-'),
                      defaultLastTableText('10'),

                    ]),
                    TableRow(children: [
                      defaultCheekBox(ctvsall1.finalExam11 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.midterm11 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.lab11 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.quizzes11 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.assignments11 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.project11 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.self11 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.collaborative11 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.critical11 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.problem11 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.distance11 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.brainstorming11 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.active11 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.direct11 == 'true' ? true : false),
                      lastTableText(ctvsalll.generalController11 ?? '-'),
                      lastTableText(ctvsalll.professionalController11 ?? '-'),
                      lastTableText(ctvsalll.intellectualController11 ?? '-'),
                      lastTableText(ctvsalll.knowledgeController11 ?? '-'),
                      lastTableText(ctvsalll.courseTopicsController11 ?? '-'),
                      defaultLastTableText('11'),

                    ]),
                    TableRow(children: [
                      defaultCheekBox(ctvsall1.finalExam12 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.midterm12 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.lab12 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.quizzes12 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.assignments12 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.project12 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.self12 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.collaborative12 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.critical12 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.problem12 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.distance12 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.brainstorming12 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.active12 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.direct12 == 'true' ? true : false),
                      lastTableText(ctvsalll.generalController12 ?? '-'),
                      lastTableText(ctvsalll.professionalController12 ?? '-'),
                      lastTableText(ctvsalll.intellectualController12 ?? '-'),
                      lastTableText(ctvsalll.knowledgeController12 ?? '-'),
                      lastTableText(ctvsalll.courseTopicsController12 ?? '-'),
                      defaultLastTableText('12'),

                    ]),
                  ]),
              Table(
                  columnWidths: {
                    1: FixedColumnWidth(
                        1), // First column has a fixed width of 50 pixels
                    0: FixedColumnWidth(
                        34), // First column has a fixed width of 50 pixels
                  },
                  border: TableBorder.all(),
                  children: [
                    TableRow(children: [
                      defaultLastTableText(studentAssessmentData[5]!['ar']!),
                      defaultLastTableText('13'),
                    ]),
                  ]),
              Column(children: [
                pw.Spacer(),
                textSpan('أستاذ المقرر: ', ctvsall1.courseLecturer??''),
                pw.Spacer(),
                textSpan('رئيس البرنامج: ', courseForm.director),
                pw.Spacer(),
              ]),
            ],
          ),
        );
      }));
  // Convert the HTML string to PDF content (using pdf package for example)
  // Assuming you've parsed the HTML text here and want to render it as PDF
  // You could manually translate the HTML content or use a dedicated package.
*/
  // Download the PDF to the browser
  final pdfBytes = await pdf.save();

  final blob = html.Blob([pdfBytes]);
  final url = html.Url.createObjectUrlFromBlob(blob);
  html.AnchorElement(href: url)
    ..setAttribute('download', '${courseForm.courseName}.pdf')
    ..click();
  html.Url.revokeObjectUrl(url);
}

Widget headersWidget(String s, {String? s1}) {
  return Container(
    padding: const pw.EdgeInsets.all(5),
    width: double.infinity,
    decoration: pw.BoxDecoration(
      color: PdfColor.fromInt(headerPdfColor),
      border: pw.Border.all(),
      // borderRadius: BorderRadius.circular(12),
    ),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      pw.Text(
        s,
        style: pw.TextStyle(
            font: boldArabicFont,
            fontSize: headerFontSize,
            fontWeight: FontWeight.bold,
            color: PdfColor.fromInt(0xFFFF0000)),
      ),
      s1 == null
          ? SizedBox()
          : Padding(
          padding: EdgeInsets.only(left: 30),
          child: pw.Text(s1,
              style: pw.TextStyle(font:normalArabicFont,fontSize: normalFontSize))),
    ]),
  );
}

Widget defaultTableText(String s,
    {AlignmentGeometry a = Alignment.center,
      PdfColor c = PdfColors.black,
      double p = 5}) {
  return Align(
      alignment: a,
      child: Padding(
        padding: EdgeInsets.all(p),
        child: pw.Text(s,
            style: TextStyle(
                font: boldArabicFont,
                fontSize: normalFontSize,
                fontWeight: FontWeight.bold)),
      ));
}


Widget textSpan(String? s, String? s1, {PdfColor c = PdfColors.black}) {
  return Padding(
      padding: EdgeInsets.all(5),
      child: Row(children: [
        pw.Text(
          s!,
          style: TextStyle(
              font: boldArabicFont,
              color: c,
              fontSize: normalFontSize,
              fontWeight: FontWeight.bold),
        ),
        s1 == null
            ? SizedBox()
            : pw.Text(
          s1,
          style: TextStyle(
              font:  normalArabicFont,
              fontSize: normalFontSize),
        )
      ]));
}

Widget defaultCheekBox(bool val, {String? s}) {
  return Padding(
      padding: EdgeInsets.all(5),
      child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color:
            val ? PdfColor.fromInt(0x000000) : PdfColor.fromInt(0xFFFFFF),
            border: Border.all(width: 1, color: PdfColor.fromInt(0xC0C0C0)),
          ),
        ),
        SizedBox(width: 3),
        s != null
            ? pw.Text(s,
            style: TextStyle(
                font: normalArabicFont,
                fontSize: normalFontSize))
            : SizedBox(),
      ]));
}

Widget textolos(String s) {
  return Padding(
      padding: EdgeInsets.all(5),
      child: pw.Text(s,
          style: TextStyle(
              font: boldArabicFont,
              fontSize: normalFontSize,
              fontWeight: FontWeight.bold)));
}

Widget lastTableText(String s) {
  return Padding(
    padding: EdgeInsets.all(3),
    child: pw.Text(s,
        style: pw.TextStyle(font: normalArabicFont, fontSize: 5)),
  );
}

Widget defaultLastTableText(String s, {int angle = 90}) {
  return Container(
    alignment: Alignment.center,
    padding: EdgeInsets.all(2),
    height: 35,
    color: PdfColors.grey,
    child: Text(
      softWrap: true,
      s,
      style: TextStyle(
          font: normalArabicFont,
          fontWeight: FontWeight.bold,
          fontSize: 5),
    ),
  );
}

pw.Widget mixedTextWidget(String text) {
  return pw.RichText(
    text: pw.TextSpan(
      children: text.split(" ").map((word) {
        final bool isArabic = RegExp(r"[\u0600-\u06FF]").hasMatch(word); // Detect Arabic text
        return pw.TextSpan(
          text: "$word ", // Preserve spacing
          style: pw.TextStyle(
            font: isArabic ? normalArabicFont : Font.helvetica(), // Use appropriate font
            fontSize: normalFontSize,
          ),
        );
      }).toList(),
    ),
  );
}