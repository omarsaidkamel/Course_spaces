import 'dart:convert';
import 'dart:html' as html;

import 'package:coursespecs/word_design_en/fifth_page.dart';
import 'package:coursespecs/word_design_en/first_page.dart';
import 'package:coursespecs/word_design_en/fourth_page.dart';
import 'package:coursespecs/word_design_en/second_page.dart';
import 'package:coursespecs/word_design_en/sixth_page.dart';
import 'package:coursespecs/word_design_en/third_page.dart';
import 'package:flutter/services.dart';

import 'ctvsall1_class.dart';
import 'ctvsalll_class.dart';
import 'form_class.dart';
int number(String s) {
  s = s.replaceAll(RegExp(r'[^0-9]'), ''); // Remove all non-numeric characters
  return s.isNotEmpty ? int.parse(s) : 0; // Parse to int or return 0 if empty
}
Future<void> generateSimpleDocEN(CourseForm courseForm, CtvsalllClass ctvsalll, Ctvsall1Class ctvsall1) async {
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
     ${first_page(imageSrc,courseForm)}
    ${second_page(courseForm)}
    ${third_page(courseForm)}
    ${fifth_page(courseForm)}
    <table style="width:100%; margin-top:40px; border-collapse: collapse;">
  <tr>
    <!-- Course Lecturer cell -->
    <td style="width:50%; text-align:center; vertical-align:top; padding: 0 10px;">
      <strong>Course Lecturer</strong><br>
      <span>${ctvsall1.courseLecturer}</span>
    </td>
    <!-- Head of Program cell -->
    <td style="width:50%; text-align:center; vertical-align:top; padding: 0 10px;">
      <strong>Head of Program (HOP)</strong><br>
      <span>${courseForm.director}</span>
    </td>
  </tr>
</table>
  </body>
  </html>
  ''';

// ${sixth_page(courseForm, ctvsalll, ctvsall1)}
  final blob = html.Blob([htmlContent], 'application/msword');
  final url = html.Url.createObjectUrlFromBlob(blob);
  html.AnchorElement(href: url)
    ..setAttribute('download', '${courseForm.courseName}.doc')
    ..click();
  html.Url.revokeObjectUrl(url);
}
/* ${(number(courseForm.lab)+number(courseForm.tutorial)>0)?fourth_page(courseForm):''}*/