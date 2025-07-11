import 'package:coursespecs/form_class.dart';

String formatText(String input) {
  return input.replaceAllMapped(
    RegExp(r'(?<!^)(?=\s?[a-d]\d+[-–]?)'),
        (match) => '<br>',
  );
}

String second_page(CourseForm courseForm) {
  String x1 = formatText('${courseForm.knowledgeAndUnderstanding}');
  String x2 = formatText('${courseForm.intellectualSkills}');
  String x3 = formatText('${courseForm.professionalPracticalSkills}');
  String x4 = formatText('${courseForm.generalTransferableSkills}');

  return '''<table style="width: 100%; border: 1px solid black; border-collapse: collapse;">
        <tr style="background-color: #c4c4c4; color: red;">
            <td colspan="4" style="font-weight: bold; padding: 8px;">
              (4) Course ILOs<br>After completing the course students will be able to:
            </td>
        </tr>
        <tr>
            <td style="font-weight: bold; border: 1px solid black; padding: 8px;">A- Knowledge and Understanding</td>
            <td colspan="3" style="border: 1px solid black; padding: 8px; white-space: pre-line;">$x1</td>
        </tr>
        <tr>
            <td style="font-weight: bold; border: 1px solid black; padding: 8px;">B- Intellectual Skills</td>
            <td colspan="3" style="border: 1px solid black; padding: 8px; white-space: pre-line;">$x2</td>
        </tr>
        <tr>
            <td style="font-weight: bold; border: 1px solid black; padding: 8px;">C- Professional & Practical Skills</td>
            <td colspan="3" style="border: 1px solid black; padding: 8px; white-space: pre-line;">$x3</td>
        </tr>
        <tr>
            <td style="font-weight: bold; border: 1px solid black; padding: 8px;">D- General & Transferable Skills</td>
            <td colspan="3" style="border: 1px solid black; padding: 8px; white-space: pre-line;">$x4</td>
        </tr>
    </table><br>''';
}
