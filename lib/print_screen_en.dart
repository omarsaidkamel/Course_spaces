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

double normalFontSize = 10;
double headerFontSize = 12;

var boldArabicFont1,normalArabicFont1;
void createDocumentEN(CourseForm courseForm, CtvsalllClass ctvsalll,Ctvsall1Class ctvsall1) async {
  final fontData = await rootBundle.load('assets/font/Cairo-Regular.ttf');
  final fontData1 = await rootBundle.load('assets/font/Cairo-Bold.ttf');
  boldArabicFont1 = pw.Font.ttf(fontData1);
  normalArabicFont1 = pw.Font.ttf(fontData);
  final imageData = await rootBundle.load('assets/image/oi.png');
  final image = pw.MemoryImage(imageData.buffer.asUint8List());
  Widget header() => Column(
      children: [
        pw.Row(
            children: [
              pw.Image(image,height: 40),
              pw.Spacer(),
              Column(
                  children: [
                    pw.Text('معهد العبور العالي للادارة والحاسبات ونظم المعلومات',textDirection:pw.TextDirection.rtl,style: pw.TextStyle(font: boldArabicFont1)),
                    pw.Text('Obour High Institute for Management & Informatics',style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                  ]
              ),
            ]
        ),
        SizedBox(height: 10),
      ]
  );
 // Widget footer () => pw.Text('Course Specs.(edition ${courseForm.academicyear![2] + courseForm.academicyear![3]} - ${courseForm.academicyear![9] + courseForm.academicyear![10]})',style: pw.TextStyle(fontWeight: pw.FontWeight.bold),);
  // Create the PDF document
  final pdf = pw.Document();
  pdf.addPage(
    pw.Page(
      margin: EdgeInsets.all(15),
      build: (pw.Context context)   {
        return  Column(
          children: [
            header(),
            Container(
              padding: EdgeInsets.only(bottom: 10),
              alignment: Alignment.center,
              width: double.infinity,
              child: Column(children: [
                pw.Text(
                  '${headerTitlesData[1]!['en']!}',
                  style: pw.TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold
                  ),
                ),
                pw.Text(
                  '(${courseForm.courseCode}) ${courseForm.courseName}',
                  style: pw.TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: PdfColor.fromInt(0xFFFF0000)),
                ),
              ]),
            ),
            headersWidget(headerTitlesData[2]!['en']!),
            Table(
                border: TableBorder.all(), children: [
              TableRow(children: [
                textSpan(
                    '${basicInformationData[1]!['en']!}: ',
                    courseForm.programTitleBylaw),
                textSpan(
                    '${basicInformationData[13]!['en']!}: ',
                    courseForm.education_system),
              ]),
            ]),
            Table(
                border: TableBorder.all(),
                tableWidth: TableWidth.max,
                children: [
                  TableRow(children: [
                    textSpan(
                        '${basicInformationData[3]!['en']!}: ', courseForm.courseCode),
                    textSpan('${basicInformationData[2]!['en']!}: ', courseForm.courseName),
                  ]),
                ]),
            Table(
                border: TableBorder.all(),
                tableWidth: TableWidth.max,
                children: [
                  TableRow(children: [
                    textSpan('${basicInformationData[4]!['en']!}: ', courseForm.academicyear),
                    textSpan('${basicInformationData[6]!['en']!}: ', courseForm.level),
                    textSpan('${basicInformationData[5]!['en']!}: ', courseForm.semester),
                  ]),
                ]),
            Table(
                border: TableBorder.all(),
                tableWidth: TableWidth.max,
                children: [
                  TableRow(children: [
                    textSpan('${basicInformationData[11]!['en']!}: ', courseForm.dept_offering_the_course),
                  ]),
                ]),
            Table(
                border: TableBorder.all(),
                tableWidth: TableWidth.max,
                children: [
                  TableRow(children: [
                    textSpan('${basicInformationData[14]!['en']!}: ',
                        courseForm.course_type),
                    textSpan('${basicInformationData[12]!['en']!}: ','(${courseForm.prerequisite_code}) ${courseForm.prerequisite_name}'),
                  ]),
                ]),
            Table(
                border: TableBorder.all(),
                tableWidth: TableWidth.max,
                children: [
                  TableRow(children: [
                    textSpan('${basicInformationData[7]!['en']!}: ', courseForm.noofcredits),
                    textSpan('${basicInformationData[8]!['en']!}: ', courseForm.lecture),
                    textSpan('${basicInformationData[9]!['en']!}: ', courseForm.tutorial),
                    textSpan('${basicInformationData[10]!['en']!}: ', courseForm.lab),
                  ]),
                ]),
            Table(
                border: TableBorder.all(),
                tableWidth: TableWidth.max,
                children: [
                  TableRow(children: [
                    textSpan('${basicInformationData[16]!['en']!}: ', courseForm.course_description_accreditation_body),
                    ]),
                ]),
            Table(
                border: TableBorder.all(),
                tableWidth: TableWidth.max,
                children: [
                  TableRow(children: [
                    textSpan('${basicInformationData[15]!['en']!}: ', courseForm.course_description_approval_date),
                    ]),
                ]),
            SizedBox(height: 10),
            //Course Content
            headersWidget('${headerTitlesData[6]!['en']!}'),
            Container(
              width: double.infinity,
              child: Padding(
                padding: EdgeInsets.all(10),
                child: pw.Text(
                  courseForm.courseContent!,
                ),
              ),
              decoration: pw.BoxDecoration(
                border: pw.Border.all(),
              ),
            ),
          /*  SizedBox(height: 10),
            //course aim
            headersWidget('${headerTitlesData[3]!['en']!}'),
            Container(
              width: double.infinity,
              child: Padding(
                padding: EdgeInsets.all(10),
                child: pw.Text(courseForm.courseAims!,),
              ),
              decoration: pw.BoxDecoration(
                border: pw.Border.all(),
              ),
            ),*/
          ],
        );
      },
    ),
  );

  pdf.addPage(
    pw.Page(
      margin: EdgeInsets.all(15),
      build: (pw.Context context) {
        return Column(
          children: [
            header(),
            //course ilos
            headersWidget(
              headerTitlesData[4]!['en']!,
              s1: headerTitlesData[5]!['en']!,
            ),
            Table(
                columnWidths: {
                  0: FlexColumnWidth(1),
                  1: FlexColumnWidth(3),
                },
                border: TableBorder.all(),
                children: [
                  TableRow(children: [
                    Container(
                      width: 25,
                      child: textolos(courseILOsData[1]!['en']!,),
                    ),
                    Padding(
                      padding: EdgeInsets.all(3),
                      child:
                      pw.Text(courseForm.knowledgeAndUnderstanding!,style: TextStyle(fontSize: normalFontSize)),
                    ),
                  ]),
                  TableRow(children: [
                    Container(
                      width: 25,
                      child: textolos(courseILOsData[2]!['en']!),
                    ),
                    Padding(
                      padding: EdgeInsets.all(3),
                      child: pw.Text(courseForm.intellectualSkills!,style: TextStyle(fontSize: normalFontSize)),
                    ),
                  ]),
                  TableRow(children: [
                    Container(
                      width: 25,
                      child: textolos( courseILOsData[3]!['en']!,),
                    ),
                    Padding(
                      padding: EdgeInsets.all(3),
                      child:
                      pw.Text(courseForm.professionalPracticalSkills!,style: TextStyle(fontSize: normalFontSize)),
                    ),
                  ]),
                  TableRow(children: [
                    Container(
                      width: 25,
                      child: textolos(courseILOsData[4]!['en']!),
                    ),
                    Padding(
                      padding: EdgeInsets.all(3),
                      child:
                      pw.Text(courseForm.generalTransferableSkills!,style: TextStyle(fontSize: normalFontSize)),
                    ),
                  ]),
                ]),
            //   pw.Spacer(),
          ],
        );
      },
    ),
  );

  pdf.addPage(pw.Page(
      margin: EdgeInsets.all(15),
      build: (pw.Context context) {
        return  Column(
          children: [
            header(),
            //(5) Course Topics Taught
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
                  pw.Text(headerTitlesData[7]!['en']!,
                    style: pw.TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: PdfColor.fromInt(0xFFFF0000)),
                  ),
                  Padding(
                    padding: EdgeInsets.only(right: 180),
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: pw.Text(
                        'No. of credits',
                        style: pw.TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  )
                ])
              ]),
            ),
            Table(

                columnWidths: {
                  0: FlexColumnWidth(1.5),
                  1: FlexColumnWidth(8),
                  2: FlexColumnWidth(3),
                  3: FlexColumnWidth(3),
                  4: FlexColumnWidth(3),
                  5: FlexColumnWidth(8),
                },
                border: TableBorder.all(),
                tableWidth: pw.TableWidth.max,
                children: [
                  TableRow(
                    verticalAlignment: TableCellVerticalAlignment.middle,
                      children: [
                    defaultTableText('Week',fs: pw.FontWeight.bold),
                    defaultTableText('Course Topics',fs: pw.FontWeight.bold ),
                    defaultTableText('Theoretical Teaching (Lectures, ... )',fs: pw.FontWeight.bold),
                    defaultTableText('Training (Practical, ... )',fs: pw.FontWeight.bold),
                    defaultTableText('Self-Learning (Practical, Assignments, ... )',fs: pw.FontWeight.bold),
                    defaultTableText('Other',fs: pw.FontWeight.bold),
                  ]),
                  TableRow(children: [
                    defaultTableText('1',fs: pw.FontWeight.bold),
                    defaultTableText('${courseForm.firstTableController11}', a: Alignment.centerLeft),
                    defaultTableText('${courseForm.firstTableController12}'),
                    defaultTableText('${courseForm.firstTableController13}'),
                    defaultTableText('${courseForm.firstTableController14}'),
                    defaultTableText('${courseForm.labTableController11}'),
                  ]),
                  TableRow(children: [
                    defaultTableText('2',fs: pw.FontWeight.bold),
                    defaultTableText('${courseForm.firstTableController21}', a: Alignment.centerLeft),
                    defaultTableText('${courseForm.firstTableController22}'),
                    defaultTableText('${courseForm.firstTableController23}'),
                    defaultTableText('${courseForm.firstTableController24}'),
                    defaultTableText('${courseForm.labTableController21}'),
                  ]),
                  TableRow(children: [
                    defaultTableText('3',fs: pw.FontWeight.bold),
                    defaultTableText('${courseForm.firstTableController31}', a: Alignment.centerLeft),
                    defaultTableText('${courseForm.firstTableController32}'),
                    defaultTableText('${courseForm.firstTableController33}'),
                    defaultTableText('${courseForm.firstTableController34}'),
                    defaultTableText('${courseForm.labTableController31}'),
                  ]),
                  TableRow(children: [
                    defaultTableText('4',fs: pw.FontWeight.bold),
                    defaultTableText('${courseForm.firstTableController41}', a: Alignment.centerLeft),
                    defaultTableText('${courseForm.firstTableController42}'),
                    defaultTableText('${courseForm.firstTableController43}'),
                    defaultTableText('${courseForm.firstTableController44}'),
                    defaultTableText('${courseForm.labTableController41}'),
                  ]),
                  TableRow(children: [
                    defaultTableText('5',fs: pw.FontWeight.bold),
                    defaultTableText('${courseForm.firstTableController51}', a: Alignment.centerLeft),
                    defaultTableText('${courseForm.firstTableController52}'),
                    defaultTableText('${courseForm.firstTableController53}'),
                    defaultTableText('${courseForm.firstTableController54}'),
                    defaultTableText('${courseForm.labTableController51}'),
                  ]),
                  TableRow(children: [
                    defaultTableText('6',fs: pw.FontWeight.bold),
                    defaultTableText('${courseForm.firstTableController61}', a: Alignment.centerLeft),
                    defaultTableText('${courseForm.firstTableController62}'),
                    defaultTableText('${courseForm.firstTableController63}'),
                    defaultTableText('${courseForm.firstTableController64}'),
                    defaultTableText('${courseForm.labTableController61}'),
                  ]),
                  TableRow(children: [
                    defaultTableText('7',fs: pw.FontWeight.bold),
                    defaultTableText('${courseForm.firstTableController71}', a: Alignment.centerLeft),
                    defaultTableText('${courseForm.firstTableController72}'),
                    defaultTableText('${courseForm.firstTableController73}'),
                    defaultTableText('${courseForm.firstTableController74}'),
                    defaultTableText('${courseForm.labTableController71}'),
                  ]),
                ]),
            Table(
                tableWidth: pw.TableWidth.max,
                border: TableBorder.all(), columnWidths: {
              0: FixedColumnWidth(1.5),
              1: FixedColumnWidth(25),
            }, children: [
              TableRow(children: [
                defaultTableText('8',fs: pw.FontWeight.bold),
                defaultTableText('Mid-Term Exam',fs: pw.FontWeight.bold),
              ]),
            ]),
            Table(
                columnWidths: {
                  0: FlexColumnWidth(1.5),
                  1: FlexColumnWidth(8),
                  2: FlexColumnWidth(3),
                  3: FlexColumnWidth(3),
                  4: FlexColumnWidth(3),
                  5: FlexColumnWidth(8),
                },
                border: TableBorder.all(),
                tableWidth: pw.TableWidth.max,
                children: [
                  TableRow(children: [
                    defaultTableText('9',fs: pw.FontWeight.bold),
                    defaultTableText('${courseForm.firstTableController91}', a: Alignment.centerLeft),
                    defaultTableText('${courseForm.firstTableController92}'),
                    defaultTableText('${courseForm.firstTableController93}'),
                    defaultTableText('${courseForm.firstTableController94}'),
                    defaultTableText('${courseForm.labTableController81}'),
                  ]),
                  TableRow(children: [
                    defaultTableText('10',fs: pw.FontWeight.bold),
                    defaultTableText('${courseForm.firstTableController101}', a: Alignment.centerLeft),
                    defaultTableText('${courseForm.firstTableController102}'),
                    defaultTableText('${courseForm.firstTableController103}'),
                    defaultTableText('${courseForm.firstTableController104}'),
                    defaultTableText('${courseForm.labTableController91}'),
                  ]),
                  TableRow(children: [
                    defaultTableText('11',fs: pw.FontWeight.bold),
                    defaultTableText('${courseForm.firstTableController111}', a: Alignment.centerLeft),
                    defaultTableText('${courseForm.firstTableController112}'),
                    defaultTableText('${courseForm.firstTableController113}'),
                    defaultTableText('${courseForm.firstTableController114}'),
                    defaultTableText('${courseForm.labTableController101}'),
                  ]),
                  TableRow(children: [
                    defaultTableText('12',fs: pw.FontWeight.bold),
                    defaultTableText('${courseForm.firstTableController121}', a: Alignment.centerLeft),
                    defaultTableText('${courseForm.firstTableController122}'),
                    defaultTableText('${courseForm.firstTableController123}'),
                    defaultTableText('${courseForm.firstTableController124}'),
                    defaultTableText('${courseForm.labTableController111}'),
                  ]),
                  TableRow(children: [
                    defaultTableText('13',fs: pw.FontWeight.bold),
                    defaultTableText('Online Revision',fs: pw.FontWeight.bold),
                    defaultTableText('${courseForm.firstTableController132}'),
                    defaultTableText('${courseForm.firstTableController133}'),
                    defaultTableText('${courseForm.firstTableController134}'),
                    defaultTableText('Online Revision',fs: pw.FontWeight.bold),
                  ]),
                ]),
            Table(
                tableWidth: pw.TableWidth.max,
                border: TableBorder.all(), columnWidths: {
              0: FlexColumnWidth(9.5),
              1: FlexColumnWidth(3),
              2: FlexColumnWidth(3),
              3: FlexColumnWidth(3),
              4: FlexColumnWidth(8),
            }, children: [
              TableRow(children: [
                defaultTableText('Total number of credits',fs: pw.FontWeight.bold),
                defaultTableText('${courseForm.firstTableController142}'),
                defaultTableText('${courseForm.firstTableController143}'),
                defaultTableText('${courseForm.firstTableController144}'),
                pw.Container(
                  color: PdfColor.fromInt(headerPdfColor),
                  height: 22,
                  width: 30,
                ),
              ]),
            ]),
          ],
        );
      }
  )
  );
  /*
//coures outline
  pdf.addPage(pw.Page(
      margin: EdgeInsets.all(15),
      build: (pw.Context context) {
        return  Column(
          children: [
            header(),
            //(5) Course Topics Taught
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
                  pw.Text(headerTitlesData[7]!['en']!,
                    style: pw.TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: PdfColor.fromInt(0xFFFF0000)),
                  ),
                  Padding(
                    padding: EdgeInsets.only(right: 40),
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: pw.Text(
                        'No. of credits',
                        style: pw.TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  )
                ])
              ]),
            ),
            Table(
                columnWidths: {
                  0: FlexColumnWidth(2),
                  1: FlexColumnWidth(8),
                  2: FlexColumnWidth(2),
                  3: FlexColumnWidth(2),
                },
                border: TableBorder.all(),
                tableWidth: TableWidth.max,
                children: [
                  TableRow(children: [
                    defaultTableText('Week',fs: pw.FontWeight.bold),
                    defaultTableText('Topics',fs: pw.FontWeight.bold ),
                    defaultTableText('Lectures',fs: pw.FontWeight.bold),
                    defaultTableText('Tutorial',fs: pw.FontWeight.bold),
                  ]),
                  TableRow(children: [
                    defaultTableText('1',fs: pw.FontWeight.bold),
                    defaultTableText('${courseForm.firstTableController11}', a: Alignment.centerLeft),
                    defaultTableText('${courseForm.firstTableController12}'),
                    defaultTableText('${courseForm.firstTableController13}'),
                  ]),
                  TableRow(children: [
                    defaultTableText('2',fs: pw.FontWeight.bold),
                    defaultTableText('${courseForm.firstTableController21}',
                        a: Alignment.centerLeft),
                    defaultTableText('${courseForm.firstTableController22}'),
                    defaultTableText('${courseForm.firstTableController23}'),
                  ]),
                  TableRow(children: [
                    defaultTableText('3',fs: pw.FontWeight.bold),
                    defaultTableText('${courseForm.firstTableController31}',
                        a: Alignment.centerLeft),
                    defaultTableText('${courseForm.firstTableController32}'),
                    defaultTableText('${courseForm.firstTableController33}'),
                  ]),
                  TableRow(children: [
                    defaultTableText('4',fs: pw.FontWeight.bold),
                    defaultTableText('${courseForm.firstTableController41}',
                        a: Alignment.centerLeft),
                    defaultTableText('${courseForm.firstTableController42}'),
                    defaultTableText('${courseForm.firstTableController43}'),
                  ]),
                  TableRow(children: [
                    defaultTableText('5',fs: pw.FontWeight.bold),
                    defaultTableText('${courseForm.firstTableController51}',
                        a: Alignment.centerLeft),
                    defaultTableText('${courseForm.firstTableController52}'),
                    defaultTableText('${courseForm.firstTableController53}'),
                  ]),
                  TableRow(children: [
                    defaultTableText('6',fs: pw.FontWeight.bold),
                    defaultTableText('${courseForm.firstTableController61}',
                        a: Alignment.centerLeft),
                    defaultTableText('${courseForm.firstTableController62}'),
                    defaultTableText('${courseForm.firstTableController63}'),
                  ]),
                  TableRow(children: [
                    defaultTableText('7',fs: pw.FontWeight.bold),
                    defaultTableText('${courseForm.firstTableController71}',
                        a: Alignment.centerLeft),
                    defaultTableText('${courseForm.firstTableController72}'),
                    defaultTableText('${courseForm.firstTableController73}'),
                  ]),
                ]),
            Table(
                border: TableBorder.all(), columnWidths: {
              0: FixedColumnWidth(2),
              1: FixedColumnWidth(12),
            }, children: [
              TableRow(children: [
                defaultTableText('8',fs: pw.FontWeight.bold),
                defaultTableText('Mid-Term Exam',fs: pw.FontWeight.bold),
              ]),
            ]),
            Table(
                columnWidths: {
                  0: FlexColumnWidth(2),
                  1: FlexColumnWidth(8),
                  2: FlexColumnWidth(2),
                  3: FlexColumnWidth(2),
                },
                border: TableBorder.all(),
                tableWidth: TableWidth.max,
                children: [
                  TableRow(children: [
                    defaultTableText('9',fs: pw.FontWeight.bold),
                    defaultTableText('${courseForm.firstTableController91}',
                        a: Alignment.centerLeft),
                    defaultTableText('${courseForm.firstTableController92}'),
                    defaultTableText('${courseForm.firstTableController93}'),
                  ]),
                  TableRow(children: [
                    defaultTableText('10',fs: pw.FontWeight.bold),
                    defaultTableText('${courseForm.firstTableController101}',
                        a: Alignment.centerLeft),
                    defaultTableText('${courseForm.firstTableController102}'),
                    defaultTableText('${courseForm.firstTableController103}'),
                  ]),
                  TableRow(children: [
                    defaultTableText('11',fs: pw.FontWeight.bold),
                    defaultTableText('${courseForm.firstTableController111}',
                        a: Alignment.centerLeft),
                    defaultTableText('${courseForm.firstTableController112}'),
                    defaultTableText('${courseForm.firstTableController113}'),
                  ]),
                  TableRow(children: [
                    defaultTableText('12',fs: pw.FontWeight.bold),
                    defaultTableText('${courseForm.firstTableController121}',
                        a: Alignment.centerLeft),
                    defaultTableText('${courseForm.firstTableController122}'),
                    defaultTableText('${courseForm.firstTableController123}'),
                  ]),
                  TableRow(children: [
                    defaultTableText('13',fs: pw.FontWeight.bold),
                    defaultTableText('Online Revision',fs: pw.FontWeight.bold),
                    defaultTableText('${courseForm.firstTableController132}'),
                    defaultTableText('${courseForm.firstTableController133}'),
                  ]),
                ]),
            Table(
                border: TableBorder.all(), columnWidths: {
              0: FlexColumnWidth(10),
              1: FlexColumnWidth(2),
              2: FlexColumnWidth(2),
            }, children: [
              TableRow(children: [
                defaultTableText('Total number of credits',fs: pw.FontWeight.bold),
                defaultTableText('${courseForm.firstTableController142}'),
                defaultTableText('${courseForm.firstTableController143}'),
              ]),
            ]),
          ],
        );
      }
  )
  );

  if (c.number(courseForm.lab)+c.number(courseForm.tutorial)>0) {
    //course lab
    pdf.addPage(
      pw.Page(
        margin: EdgeInsets.all(15),
        build: (pw.Context context) {
          return  Column(
              children: [
                header(),
                headersWidget( headerTitlesData[11]!['en']!),
                Table(
                    columnWidths: {
                      0: FlexColumnWidth(1),
                      1: FlexColumnWidth(8),
                      2: FlexColumnWidth(2),
                    },
                    border: TableBorder.all(),
                    tableWidth: TableWidth.max,
                    children: [
                      TableRow(children: [
                        defaultTableText('Week',fs: pw.FontWeight.bold),
                        defaultTableText('Tutorial / Lab. Topics',fs: pw.FontWeight.bold),
                        defaultTableText('Hours',fs: pw.FontWeight.bold),
                      ]),
                      TableRow(children: [
                        defaultTableText('1',fs: pw.FontWeight.bold),
                        defaultTableText('${courseForm.labTableController11}',
                            a: Alignment.centerLeft),
                        defaultTableText(
                            '${courseForm.firstTableController14}'),
                      ]),
                      TableRow(children: [
                        defaultTableText('2',fs: pw.FontWeight.bold),
                        defaultTableText('${courseForm.labTableController21}',
                            a: Alignment.centerLeft),
                        defaultTableText(
                            '${courseForm.firstTableController24}'),
                      ]),
                      TableRow(children: [
                        defaultTableText('3',fs: pw.FontWeight.bold),
                        defaultTableText('${courseForm.labTableController31}',
                            a: Alignment.centerLeft),
                        defaultTableText(
                            '${courseForm.firstTableController34}'),
                      ]),
                      TableRow(children: [
                        defaultTableText('4',fs: pw.FontWeight.bold),
                        defaultTableText('${courseForm.labTableController41}',
                            a: Alignment.centerLeft),
                        defaultTableText(
                            '${courseForm.firstTableController44}'),
                      ]),
                      TableRow(children: [
                        defaultTableText('5',fs: pw.FontWeight.bold),
                        defaultTableText('${courseForm.labTableController51}',
                            a: Alignment.centerLeft),
                        defaultTableText(
                            '${courseForm.firstTableController54}'),
                      ]),
                      TableRow(children: [
                        defaultTableText('6',fs: pw.FontWeight.bold),
                        defaultTableText('${courseForm.labTableController61}',
                            a: Alignment.centerLeft),
                        defaultTableText(
                            '${courseForm.firstTableController64}'),
                      ]),
                      TableRow(children: [
                        defaultTableText('7',fs: pw.FontWeight.bold),
                        defaultTableText('${courseForm.labTableController71}',
                            a: Alignment.centerLeft),
                        defaultTableText(
                            '${courseForm.firstTableController74}'),
                      ]),
                    ]),
                Table(border: TableBorder.all(), columnWidths: {
                  0: FixedColumnWidth(1),
                  1: FixedColumnWidth(10),
                }, children: [
                  TableRow(children: [
                    defaultTableText('8',fs: pw.FontWeight.bold),
                    defaultTableText('Mid-Term Exam',fs: pw.FontWeight.bold),
                  ]),
                ]),
                Table(
                    columnWidths: {
                      0: FlexColumnWidth(1),
                      1: FlexColumnWidth(8),
                      2: FlexColumnWidth(2),
                    },
                    border: TableBorder.all(),
                    tableWidth: TableWidth.max,
                    children: [
                      TableRow(children: [
                        defaultTableText('9',fs: pw.FontWeight.bold),
                        defaultTableText('${courseForm.labTableController81}',
                            a: Alignment.centerLeft),
                        defaultTableText(
                            '${courseForm.firstTableController94}'),
                      ]),
                      TableRow(children: [
                        defaultTableText('10',fs: pw.FontWeight.bold),
                        defaultTableText('${courseForm.labTableController91}',
                            a: Alignment.centerLeft),
                        defaultTableText(
                            '${courseForm.firstTableController104}'),
                      ]),
                      TableRow(children: [
                        defaultTableText('11',fs: pw.FontWeight.bold),
                        defaultTableText(
                            '${courseForm.labTableController101}',
                            a: Alignment.centerLeft),
                        defaultTableText(
                            '${courseForm.firstTableController114}'),
                      ]),
                      TableRow(children: [
                        defaultTableText('12',fs: pw.FontWeight.bold),
                        defaultTableText(
                            '${courseForm.labTableController111}',
                            a: Alignment.centerLeft),
                        defaultTableText(
                            '${courseForm.firstTableController124}'),
                      ]),
                      TableRow(children: [
                        defaultTableText('13',fs: pw.FontWeight.bold),
                        defaultTableText('Online Revision',fs: pw.FontWeight.bold),
                        defaultTableText(
                            '${courseForm.firstTableController134}'),
                      ]),
                    ]),
                Table(border: TableBorder.all(), columnWidths: {
                  0: FlexColumnWidth(9),
                  1: FlexColumnWidth(2),
                }, children: [
                  TableRow(children: [
                    defaultTableText('Total number of credits',fs: pw.FontWeight.bold),
                    defaultTableText('${courseForm.firstTableController144}'),
                  ]),
                ]),
              ]
          );
        },
      ),
    );
  }
*/
    pdf.addPage(
      pw.Page(
        margin: EdgeInsets.all(15),
        build: (pw.Context context) {
          return Column(
              children: [
                header(),
                //Teaching & Learning Strategies
                headersWidget(headerTitlesData[8]!['en']!),
                Table(
                    border: TableBorder.all(),
                    tableWidth: TableWidth.max,
                    children: [
                  TableRow(children: [
                    defaultCheekBox(courseForm.c1 == 'true' ? true : false, s: strategiesEN[0]),
                    defaultCheekBox(courseForm.c2 == 'true' ? true : false, s: strategiesEN[1],),
                    defaultCheekBox(courseForm.c3 == 'true' ? true : false, s: strategiesEN[2],),
                  ]),
                  TableRow(children: [
                    defaultCheekBox(courseForm.c4 == 'true' ? true : false, s: strategiesEN[3],),
                    defaultCheekBox(courseForm.c5 == 'true' ? true : false, s: strategiesEN[4],),
                    defaultCheekBox(courseForm.c6 == 'true' ? true : false, s: strategiesEN[5],),
                  ]),
                  TableRow(children: [
                    defaultCheekBox(courseForm.c7 == 'true' ? true : false, s: strategiesEN[6],),
                    defaultCheekBox(courseForm.c8 == 'true' ? true : false, s: strategiesEN[7],),
                    defaultCheekBox(courseForm.c9 == 'true' ? true : false, s: strategiesEN[8],),
                  ]),
                ],
                ),
                SizedBox(height: 15),
                //Student's Assessment
                headersWidget(headerTitlesData[9]!['en']!),

                Table(
                  columnWidths: {
                    0: FlexColumnWidth(8),
                    1: FlexColumnWidth(2),
                    2: FlexColumnWidth(3),
                    3: FlexColumnWidth(2),
                  },
                  border: TableBorder.all(),
                  tableWidth: TableWidth.max,
                  children: [
                    TableRow(
                      children: [
                        defaultTableText('Methods used',fs: pw.FontWeight.bold),
                        defaultTableText('Mark',fs: pw.FontWeight.bold),
                        defaultTableText('Percentage (%)',fs: pw.FontWeight.bold),
                        defaultTableText('Week',fs: pw.FontWeight.bold),
                      ],
                    ),
                  ],
                ),

                Table(
                    columnWidths: {
                      1: FlexColumnWidth(10),
                      0: FlexColumnWidth(1),
                    },
                    border: TableBorder.all(),
                    children: [
                      TableRow(
                        children: [
                          Padding(padding: EdgeInsets.only(top: 30,right: 5,left: 5),child: pw.Text('Course Work',style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),),
                          Column(
                              children: [
                                Table(
                                  columnWidths: {
                                    0: FlexColumnWidth(6.62),
                                    1: FlexColumnWidth(2),
                                    2: FlexColumnWidth(3),
                                    3: FlexColumnWidth(2),
                                  },
                                  border: TableBorder.all(),
                                  children: [
                                    TableRow(
                                      children: [
                                        defaultTableText(studentAssessmentData[6]!['en']!,fs: pw.FontWeight.bold),
                                        defaultTableText('${courseForm.secondTableController41}'),
                                        defaultTableText('${courseForm.secondTableController42}'),
                                        defaultTableText('${courseForm.secondTableController43}'),
                                      ],
                                    ),
                                    TableRow(
                                      children: [
                                        defaultTableText(studentAssessmentData[1]!['en']!,fs: pw.FontWeight.bold),
                                        defaultTableText('${courseForm.secondTableController51}'),
                                        defaultTableText('${courseForm.secondTableController52}'),
                                        defaultTableText('${courseForm.secondTableController53}'),
                                      ],
                                    ),
                                    TableRow(
                                      children: [
                                        defaultTableText(studentAssessmentData[2]!['en']!,fs: pw.FontWeight.bold),
                                        defaultTableText('${courseForm.secondTableController61}'),
                                        defaultTableText('${courseForm.secondTableController62}'),
                                        defaultTableText('${courseForm.secondTableController63}'),
                                      ],
                                    ),
                                    TableRow(
                                      children: [
                                        defaultTableText(studentAssessmentData[3]!['en']!,fs: pw.FontWeight.bold),
                                        defaultTableText('${courseForm.secondTableController71}'),
                                        defaultTableText('${courseForm.secondTableController72}'),
                                        defaultTableText('${courseForm.secondTableController73}'),
                                      ],
                                    ),
                                  ],
                                ),
                              ]
                          ),
                        ],
                      ),
                    ]
                ),

                Table(
                    columnWidths: {
                      0: FlexColumnWidth(8),
                      1: FlexColumnWidth(2),
                      2: FlexColumnWidth(3),
                      3: FlexColumnWidth(2),
                    },
                    border: TableBorder.all(),
                    children: [
                      TableRow(
                        children: [
                          defaultTableText(studentAssessmentData[4]!['en']!,fs: pw.FontWeight.bold),
                          defaultTableText('${courseForm.secondTableController11}'),
                          defaultTableText('${courseForm.secondTableController12}'),
                          defaultTableText('${courseForm.secondTableController13}'),
                        ],
                      ),
                      TableRow(
                        children: [
                          defaultTableText(studentAssessmentData[5]!['en']!,fs: pw.FontWeight.bold),
                          defaultTableText('${courseForm.secondTableController21}'),
                          defaultTableText('${courseForm.secondTableController22}'),
                          defaultTableText('${courseForm.secondTableController23}'),
                        ],
                      ),
                      TableRow(
                        children: [
                          defaultTableText('Total',fs: pw.FontWeight.bold),
                          defaultTableText('${courseForm.secondTableController81}'),
                          defaultTableText('${courseForm.secondTableController82}'),
                          pw.Container(
                            color: PdfColor.fromInt(headerPdfColor),
                            height: 22,
                            width: 10,
                          ),
                          //   defaultTableText('${courseForm.secondTableController83}'),
                        ],
                      ),
                    ]
                ),
                /*Table(
                    columnWidths: {
                      0: FlexColumnWidth(8),
                      1: FlexColumnWidth(2),
                      2: FlexColumnWidth(3),
                      3: FlexColumnWidth(2),
                    },
                    border: TableBorder.all(),
                    tableWidth: TableWidth.max,
                    children: [
                      TableRow(children: [
                        defaultTableText('Methods used',fs: pw.FontWeight.bold),
                        defaultTableText('Mark',fs: pw.FontWeight.bold),
                        defaultTableText('Percentage (%)',fs: pw.FontWeight.bold),
                        defaultTableText('Week',fs: pw.FontWeight.bold),
                      ]),
                      TableRow(children: [
                        defaultTableText(studentAssessmentData[6]!['en']!,fs: pw.FontWeight.bold),
                        defaultTableText('${courseForm.secondTableController41}'),
                        defaultTableText('${courseForm.secondTableController42}'),
                        defaultTableText('${courseForm.secondTableController43}'),
                      ]),
                      TableRow(children: [
                        defaultTableText(studentAssessmentData[1]!['en']!,fs: pw.FontWeight.bold),
                        defaultTableText('${courseForm.secondTableController51}'),
                        defaultTableText('${courseForm.secondTableController52}'),
                        defaultTableText('${courseForm.secondTableController53}'),
                      ]),
                      TableRow(children: [
                        defaultTableText(studentAssessmentData[2]!['en']!,fs: pw.FontWeight.bold),
                        defaultTableText('${courseForm.secondTableController61}'),
                        defaultTableText('${courseForm.secondTableController62}'),
                        defaultTableText('${courseForm.secondTableController63}'),
                      ]),
                      TableRow(children: [
                        defaultTableText(studentAssessmentData[3]!['en']!,fs: pw.FontWeight.bold),
                        defaultTableText('${courseForm.secondTableController71}'),
                        defaultTableText('${courseForm.secondTableController72}'),
                        defaultTableText('${courseForm.secondTableController73}'),
                      ]),
                      TableRow(children: [
                        defaultTableText(studentAssessmentData[4]!['en']!,fs: pw.FontWeight.bold),
                        defaultTableText('${courseForm.secondTableController11}'),
                        defaultTableText('${courseForm.secondTableController12}'),
                        defaultTableText('${courseForm.secondTableController13}'),
                      ]),
                      TableRow(children: [
                        defaultTableText(studentAssessmentData[5]!['en']!,fs: pw.FontWeight.bold),
                        defaultTableText('${courseForm.secondTableController21}'),
                        defaultTableText('${courseForm.secondTableController22}'),
                        defaultTableText('${courseForm.secondTableController23}'),
                      ]),
                      TableRow(children: [
                        defaultTableText('Total',fs: pw.FontWeight.bold),
                        defaultTableText('${courseForm.secondTableController81}',fs: pw.FontWeight.bold),
                        defaultTableText('${courseForm.secondTableController82}',fs: pw.FontWeight.bold),
                        pw.Container(
                            color: PdfColor.fromInt(headerPdfColor),
                            height: 32,
                            width: 10),
                        //   defaultTableText('${courseForm.secondTableController83}'),
                      ]),
                    ]),*/

                SizedBox(height: 15),

                headersWidget(headerTitlesData[10]!['en']!),
                Table(
                    columnWidths: {
                      0: const FlexColumnWidth(1),
                      1: const FlexColumnWidth(3),
                    },
                    border: TableBorder.all(),
                    children: [
                      TableRow(children: [
                        Container(
                          width: 25,
                          child: textolos(textBooksAndReferencesData[1]!['en']!),
                        ),
                        Padding(
                            padding: EdgeInsets.all(10),
                            child: pw.Text(courseForm.notes!)),
                      ]),
                      TableRow(children: [
                        Container(
                          width: 25,
                          child: textolos(textBooksAndReferencesData[2]!['en']!),
                        ),
                        Padding(
                            padding: EdgeInsets.all(10),
                            child: pw.Text(courseForm.textBooks!)),
                      ]),
                      TableRow(children: [
                        Container(
                          width: 25,
                          child: textolos(textBooksAndReferencesData[3]!['en']!),
                        ),
                        Padding(
                            padding: EdgeInsets.all(10),
                            child: pw.Text(courseForm.recommendedBooks!)),
                      ]),
                      TableRow(children: [
                        Container(
                          width: 25,
                          child: textolos(textBooksAndReferencesData[4]!['en']!),),
                        Padding(
                            padding: EdgeInsets.all(10),
                            child: pw.Text(courseForm.periodicals!)),
                      ]),
                    ]),
                SizedBox(height: 15),
                Column(
                  children: [
                    Row(
                      children: [
                        pw.Spacer(),
                        textSpan('Course Lecturer',''),
                        pw.Spacer(),
                        textSpan('Head of Program (HOP)',''),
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
              ]
          );
        },
      ),
    );
/*
//CTVSALL
  pdf.addPage(pw.Page(
      margin: EdgeInsets.all(15),
      build: (pw.Context context) {
        return  Column(
            children: [
              header(),
              headersWidget(headerTitlesData[12]!['en']!),
              Table(
                defaultVerticalAlignment: TableCellVerticalAlignment.middle,
                border: TableBorder.all(),
                columnWidths: {
                  0: const FlexColumnWidth(0.95),
                  1: const FlexColumnWidth(4.18),
                  2: const FlexColumnWidth(7.15),
                  3: const FlexColumnWidth(12.2),
                  4: const FlexColumnWidth(8.65),
                },
                children: [
                  TableRow(children: [
                    defaultTableText('W', c: PdfColors.red, p: 0),
                    defaultTableText('Course Topics', c: PdfColors.red),
                    defaultTableText(headerTitlesData[4]!['en']!.substring(4),
                        c: PdfColors.red),
                    defaultTableText(headerTitlesData[8]!['en']!.substring(4),
                        c: PdfColors.red),
                    defaultTableText(headerTitlesData[9]!['en']!.substring(4),
                        c: PdfColors.red),
                  ]),
                ],
              ),
              Table(
                  defaultVerticalAlignment: TableCellVerticalAlignment.middle,
                  columnWidths: {
                    0: FixedColumnWidth(
                        16), // First column has a fixed width of 50 pixels
                    1: FixedColumnWidth(
                        69.6), // First column has a fixed width of 50 pixels
                    for (int i = 2; i < 6; i++)
                      i: FlexColumnWidth(3.15), // All other columns are equal
                    for (int i = 6; i < 15; i++)
                      i: FlexColumnWidth(2.4), // All other columns are equal
                    for (int i = 15; i < 20; i++)
                      i: FlexColumnWidth(3.05), // All other columns are equal
                  },
                  border: TableBorder.all(),
                  // tableWidth: TableWidth.max,
                  children: [
                    TableRow(children: [
                      Container(color: PdfColors.grey, height: 35),
                      Container(color: PdfColors.grey, height: 35),
                      defaultLastTableText(courseILOsData[1]!['en']!.substring(3)),
                      defaultLastTableText(courseILOsData[2]!['en']!.substring(3)),
                      defaultLastTableText(courseILOsData[3]!['en']!.substring(3)),
                      defaultLastTableText(courseILOsData[4]!['en']!.substring(3)),
                      defaultLastTableText(strategiesEN[0]),
                      defaultLastTableText(strategiesEN[3]),
                      defaultLastTableText(strategiesEN[6]),
                      defaultLastTableText(strategiesEN[1]),
                      defaultLastTableText(strategiesEN[4]),
                      defaultLastTableText(strategiesEN[7]),
                      defaultLastTableText(strategiesEN[2]),
                      defaultLastTableText(strategiesEN[5]),
                      defaultLastTableText(strategiesEN[8]),
                      defaultLastTableText(studentAssessmentData[1]!['en']!),
                      defaultLastTableText(studentAssessmentData[2]!['en']!),
                      defaultLastTableText(studentAssessmentData[3]!['en']!),
                      defaultLastTableText(studentAssessmentData[4]!['en']!),
                      defaultLastTableText(studentAssessmentData[5]!['en']!),
                    ]),
                    TableRow(children: [
                      defaultLastTableText('1'),
                      lastTableText(ctvsalll.courseTopicsController1 ?? '-'),
                      lastTableText(ctvsalll.knowledgeController1 ?? '-'),
                      lastTableText(ctvsalll.intellectualController1 ?? '-'),
                      lastTableText(ctvsalll.professionalController1 ?? '-'),
                      lastTableText(ctvsalll.generalController1 ?? '-'),
                      defaultCheekBox(ctvsalll.direct1 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.active1 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.brainstorming1 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.distance1 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.problem1 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.critical1 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.collaborative1 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.self1 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.project1 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.assignments1 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.quizzes1 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.lab1 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.midterm1 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.finalExam1 == 'true' ? true : false),
                    ]),
                    TableRow(children: [
                      defaultLastTableText('2'),
                      lastTableText(ctvsalll.courseTopicsController2 ?? '-'),
                      lastTableText(ctvsalll.knowledgeController2 ?? '-'),
                      lastTableText(ctvsalll.intellectualController2 ?? '-'),
                      lastTableText(ctvsalll.professionalController2 ?? '-'),
                      lastTableText(ctvsalll.generalController2 ?? '-'),
                      defaultCheekBox(ctvsalll.direct2 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.active2 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.brainstorming2 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.distance2 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.problem2 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.critical2 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.collaborative2 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.self2 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.project2 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.assignments2 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.quizzes2 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.lab2 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.midterm2 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.finalExam2 == 'true' ? true : false),
                    ]),
                    TableRow(children: [
                      defaultLastTableText('3'),
                      lastTableText(ctvsalll.courseTopicsController3 ?? '-'),
                      lastTableText(ctvsalll.knowledgeController3 ?? '-'),
                      lastTableText(ctvsalll.intellectualController3 ?? '-'),
                      lastTableText(ctvsalll.professionalController3 ?? '-'),
                      lastTableText(ctvsalll.generalController3 ?? '-'),
                      defaultCheekBox(ctvsalll.direct3 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.active3 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.brainstorming3 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.distance3 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.problem3 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.critical3 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.collaborative3 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.self3 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.project3 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.assignments3 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.quizzes3 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.lab3 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.midterm3 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.finalExam3 == 'true' ? true : false),
                    ]),
                    TableRow(children: [
                      defaultLastTableText('4'),
                      lastTableText(ctvsalll.courseTopicsController4 ?? '-'),
                      lastTableText(ctvsalll.knowledgeController4 ?? '-'),
                      lastTableText(ctvsalll.intellectualController4 ?? '-'),
                      lastTableText(ctvsalll.professionalController4 ?? '-'),
                      lastTableText(ctvsalll.generalController4 ?? '-'),
                      defaultCheekBox(ctvsalll.direct4 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.active4 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.brainstorming4 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.distance4 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.problem4 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.critical4 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.collaborative4 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.self4 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.project4 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.assignments4 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.quizzes4 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.lab4 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.midterm4 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.finalExam4 == 'true' ? true : false),
                    ]),
                    TableRow(children: [
                      defaultLastTableText('5'),
                      lastTableText(ctvsalll.courseTopicsController5 ?? '-'),
                      lastTableText(ctvsalll.knowledgeController5 ?? '-'),
                      lastTableText(ctvsalll.intellectualController5 ?? '-'),
                      lastTableText(ctvsalll.professionalController5 ?? '-'),
                      lastTableText(ctvsalll.generalController5 ?? '-'),
                      defaultCheekBox(ctvsalll.direct5 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.active5 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.brainstorming5 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.distance5 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.problem5 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.critical5 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.collaborative5 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.self5 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.project5 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.assignments5 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.quizzes5 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.lab5 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.midterm5 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.finalExam5 == 'true' ? true : false),
                    ]),
                    TableRow(children: [
                      defaultLastTableText('6'),
                      lastTableText(ctvsalll.courseTopicsController6 ?? '-'),
                      lastTableText(ctvsalll.knowledgeController6 ?? '-'),
                      lastTableText(ctvsalll.intellectualController6 ?? '-'),
                      lastTableText(ctvsalll.professionalController6 ?? '-'),
                      lastTableText(ctvsalll.generalController6 ?? '-'),
                      defaultCheekBox(ctvsalll.direct6 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.active6 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.brainstorming6 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.distance6 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.problem6 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.critical6 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.collaborative6 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.self6 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.project6 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.assignments6 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.quizzes6 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.lab6 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.midterm6 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.finalExam6 == 'true' ? true : false),
                    ]),
                    TableRow(children: [
                      defaultLastTableText('7'),
                      lastTableText(ctvsalll.courseTopicsController7 ?? '-'),
                      lastTableText(ctvsalll.knowledgeController7 ?? '-'),
                      lastTableText(ctvsalll.intellectualController7 ?? '-'),
                      lastTableText(ctvsalll.professionalController7 ?? '-'),
                      lastTableText(ctvsalll.generalController7 ?? '-'),
                      defaultCheekBox(ctvsalll.direct7 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.active7 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.brainstorming7 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.distance7 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.problem7 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.critical7 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.collaborative7 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.self7 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.project7 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.assignments7 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.quizzes7 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.lab7 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.midterm7 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.finalExam7 == 'true' ? true : false),
                    ]),
                  ]),
              Table(
                  columnWidths: {
                    0: FixedColumnWidth(
                        1), // First column has a fixed width of 50 pixels
                    1: FixedColumnWidth(
                        34), // First column has a fixed width of 50 pixels
                  },
                  border: TableBorder.all(),
                  children: [
                    TableRow(children: [
                      defaultLastTableText('8'),
                      defaultLastTableText(studentAssessmentData[4]!['en']!),
                    ]),
                  ]),
              Table(
                  defaultVerticalAlignment: TableCellVerticalAlignment.middle,
                  columnWidths: {
                    0: FixedColumnWidth(
                        16), // First column has a fixed width of 50 pixels
                    1: FixedColumnWidth(
                        69.6), // First column has a fixed width of 50 pixels
                    for (int i = 2; i < 6; i++)
                      i: FlexColumnWidth(3.15), // All other columns are equal
                    for (int i = 6; i < 15; i++)
                      i: FlexColumnWidth(2.4), // All other columns are equal
                    for (int i = 15; i < 20; i++)
                      i: FlexColumnWidth(3.05), // All other columns are equal
                  },
                  border: TableBorder.all(),
                  // tableWidth: TableWidth.max,
                  children: [
                    TableRow(children: [
                      defaultLastTableText('9'),
                      lastTableText(ctvsalll.courseTopicsController9 ?? '-'),
                      lastTableText(ctvsalll.knowledgeController9 ?? '-'),
                      lastTableText(ctvsalll.intellectualController9 ?? '-'),
                      lastTableText(ctvsalll.professionalController9 ?? '-'),
                      lastTableText(ctvsalll.generalController9 ?? '-'),
                      defaultCheekBox(ctvsalll.direct9 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.active9 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.brainstorming9 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.distance9 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.problem9 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.critical9 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.collaborative9 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.self9 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.project9 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.assignments9 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.quizzes9 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.lab9 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.midterm9 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.finalExam9 == 'true' ? true : false),
                    ]),
                    TableRow(children: [
                      defaultLastTableText('10'),
                      lastTableText(ctvsalll.courseTopicsController10 ?? '-'),
                      lastTableText(ctvsalll.knowledgeController10 ?? '-'),
                      lastTableText(ctvsalll.intellectualController10 ?? '-'),
                      lastTableText(ctvsalll.professionalController10 ?? '-'),
                      lastTableText(ctvsalll.generalController10 ?? '-'),
                      defaultCheekBox(ctvsalll.direct10 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.active10 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.brainstorming10 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.distance10 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.problem10 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.critical10 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.collaborative10 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.self10 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.project10 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.assignments10 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.quizzes10 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.lab10 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.midterm10 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.finalExam10 == 'true' ? true : false),
                    ]),
                    TableRow(children: [
                      defaultLastTableText('11'),
                      lastTableText(ctvsalll.courseTopicsController11 ?? '-'),
                      lastTableText(ctvsalll.knowledgeController11 ?? '-'),
                      lastTableText(ctvsalll.intellectualController11 ?? '-'),
                      lastTableText(ctvsalll.professionalController11 ?? '-'),
                      lastTableText(ctvsalll.generalController11 ?? '-'),
                      defaultCheekBox(ctvsalll.direct11 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.active11 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.brainstorming11 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.distance11 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.problem11 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.critical11 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.collaborative11 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.self11 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.project11 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.assignments11 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.quizzes11 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.lab11 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.midterm11 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.finalExam11 == 'true' ? true : false),
                    ]),
                    TableRow(children: [
                      defaultLastTableText('12'),
                      lastTableText(ctvsalll.courseTopicsController12 ?? '-'),
                      lastTableText(ctvsalll.knowledgeController12 ?? '-'),
                      lastTableText(ctvsalll.intellectualController12 ?? '-'),
                      lastTableText(ctvsalll.professionalController12 ?? '-'),
                      lastTableText(ctvsalll.generalController12 ?? '-'),
                      defaultCheekBox(ctvsalll.direct12 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.active12 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.brainstorming12 == 'true' ? true : false),
                      defaultCheekBox(ctvsalll.distance12 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.problem12 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.critical12 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.collaborative12 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.self12 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.project12 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.assignments12 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.quizzes12 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.lab12 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.midterm12 == 'true' ? true : false),
                      defaultCheekBox(ctvsall1.finalExam12 == 'true' ? true : false),
                    ]),
                  ]),
              Table(
                  columnWidths: {
                    0: FixedColumnWidth(
                        1), // First column has a fixed width of 50 pixels
                    1: FixedColumnWidth(
                        34), // First column has a fixed width of 50 pixels
                  },
                  border: TableBorder.all(),
                  children: [
                    TableRow(children: [
                      defaultLastTableText('13'),
                      defaultLastTableText(studentAssessmentData[5]!['en']!),
                    ]),
                  ]),
              Column(
                children: [
                SizedBox(height: 5),
                textSpan('Course Lecturer :', ctvsall1.courseLecturer),
                SizedBox(height: 2),
                textSpan('Head of Program (HOP) :', courseForm.director),
              ],
              ),
            ]
        );
      },
   ),
  );*/
  // Convert the HTML string to PDF content (using pdf package for example)
  // Assuming you've parsed the HTML text here and want to render it as PDF
  // You could manually translate the HTML content or use a dedicated package.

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
    padding: const pw.EdgeInsets.all(3),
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
            fontSize: headerFontSize,
            font: boldArabicFont1,
            fontWeight: FontWeight.bold,
            color: PdfColor.fromInt(0xFFFF0000)),
      ),
      s1 == null
          ? SizedBox()
          : Padding(
              padding: EdgeInsets.only(left: 30),
              child: pw.Text(s1,style: pw.TextStyle( font: normalArabicFont1,)),
      ),
    ]),
  );
}

Widget defaultTableText(String s,
    {AlignmentGeometry a = Alignment.center,
    PdfColor c = PdfColors.black,
    double p = 5,
      FontWeight fs = FontWeight.normal,
    }) {
  return Align(
      alignment: a,
      child: Padding(
        padding: EdgeInsets.all(p),
        child: pw.Text(s,
            style: TextStyle(
              //font: normalArabicFont1,
                fontSize: normalFontSize,
                fontWeight: fs,
            ),
        ),
      ));
}

/*Widget defaultTableText(String s,{AlignmentGeometry a = Alignment.center}){
  return Align(
    alignment: a,
    child: Padding(padding: EdgeInsets.all(5),child: pw.Text(s,style: TextStyle(fontSize:normalFontSize)),)
  );
}*/

Widget textSpan(String? s, String? s1, {PdfColor c = PdfColors.black}) {
  return Padding(
      padding: EdgeInsets.all(5),
      child: Row(children: [
        pw.Text(
          s!,
          style: TextStyle(
              font: boldArabicFont1,
              color: c,
              fontSize: normalFontSize,
              fontWeight: FontWeight.bold),
        ),
        s1 == null
            ? SizedBox()
            : pw.Text(
                s1,
                style: TextStyle(
                  font: normalArabicFont1,
                  fontSize: normalFontSize,
                ),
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
                    //font: normalArabicFont1,
                    fontSize: normalFontSize,
                  fontWeight: FontWeight.bold,
                ),
        )
            : SizedBox(),
      ]));
}

Widget textolos(String s) {
  return Padding(
      padding: EdgeInsets.all(5),
      child: pw.Text(s,
          style: TextStyle(
            //font: normalArabicFont1,
              fontSize: normalFontSize,
              fontWeight: FontWeight.bold)));
}

Widget lastTableText(String s) {
  return Padding(
    padding: EdgeInsets.all(3),
    child: pw.Text(s,
        style: pw.TextStyle(font:normalArabicFont1,fontSize: 5)),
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
        font: boldArabicFont1,
          fontWeight: FontWeight.bold,
          fontSize: 5),
    ),
  );
}
pw.TextDirection _textDirectionFor(String text) {
  final arabicRegex = RegExp(r'[\u0600-\u06FF]');
  return arabicRegex.hasMatch(text)
      ? pw.TextDirection.rtl
      : pw.TextDirection.ltr;
}