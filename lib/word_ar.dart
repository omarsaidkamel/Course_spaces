import 'dart:convert';
import 'dart:html' as html;

import 'package:coursespecs/word_design_ar/fifth_pageAR.dart';
import 'package:coursespecs/word_design_ar/first_pageAR.dart';
import 'package:coursespecs/word_design_ar/fourth_pageAR.dart';
import 'package:coursespecs/word_design_ar/second_pageAR.dart';
import 'package:coursespecs/word_design_ar/sixth_pageAR.dart';
import 'package:coursespecs/word_design_ar/third_pageAR.dart';
import 'package:coursespecs/word_en.dart';
import 'package:flutter/services.dart';

import 'ctvsall1_class.dart';
import 'ctvsalll_class.dart';
import 'form_class.dart';

Future<void> generateSimpleDocAR(CourseForm courseForm, CtvsalllClass ctvsalll, Ctvsall1Class ctvsall1) async {
  // Load image as bytes
  ByteData byteData = await rootBundle.load('assets/image/oi.png');
  Uint8List bytes = byteData.buffer.asUint8List();

  // Convert to Base64
  String base64Image = base64Encode(bytes);
  String imageSrc = 'data:image/png;base64,$base64Image';

  // HTML with image size using attributes
  final htmlContent = '''
  <!DOCTYPE html>
  <html lang="en">
  <head>
      <meta charset="UTF-8">
      <meta name="viewport" content="width=device-width, initial-scale=1.0">
      <title>Course Specs</title>
  </head>
 <body style="margin: 0; padding: 0;">
     ${first_page_ar(imageSrc,courseForm)}
    ${second_page_ar(courseForm)}
    ${third_page_ar(courseForm)}
    ${fifth_page_ar(courseForm)}
    <table style="width:100%; margin-top:40px; border-collapse: collapse;">
  <tr>
    <!-- Course Lecturer cell -->
    <td style="width:50%; text-align:center; vertical-align:top; padding: 0 10px;">
      <strong>أستاذ المقرر</strong><br>
      <span>${ctvsall1.courseLecturer}</span>
    </td>
    <!-- Head of Program cell -->
    <td style="width:50%; text-align:center; vertical-align:top; padding: 0 10px;">
      <strong>رئيس البرنامج</strong><br>
      <span>${courseForm.director}</span>
    </td>
  </tr>
</table>
  </body>
  </html>
  ''';


  final blob = html.Blob([htmlContent], 'application/msword');
  final url = html.Url.createObjectUrlFromBlob(blob);
  html.AnchorElement(href: url)
    ..setAttribute('download', '${courseForm.courseName}.doc')
    ..click();
  html.Url.revokeObjectUrl(url);
}
   // ${(number(courseForm.lab)+number(courseForm.tutorial)>0)?fourth_page_ar(courseForm):''}
    //${sixth_page_ar(courseForm, ctvsalll, ctvsall1)}
