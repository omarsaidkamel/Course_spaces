import 'package:coursespecs/form_class.dart';

import '../word_design_en/second_page.dart';

String second_page_ar(CourseForm courseForm){

  String x1 = formatText('${courseForm.knowledgeAndUnderstanding}');
  String x2 = formatText('${courseForm.intellectualSkills}');
  String x3 = formatText('${courseForm.professionalPracticalSkills}');
  String x4 = formatText('${courseForm.generalTransferableSkills}');

  return '''<table style="width: 100%; border: 1px solid black; border-collapse: collapse; direction: rtl; text-align: left;">
        <!-- First Row -->
        <tr style="background-color: #c4c4c4; color: red;">
            <td colspan="4" style="font-weight: bold;  padding: 8px; ">(4) نواتج التعلم المستهدفة من المقرر <br>بعد إتمام دراسة الطالب لهذا المقرر يصبح قادرا على أن:</td>
        </tr>
        <tr>
            <td colspan="1" style="font-weight: bold; border: 1px solid black; padding: 8px;">A- المعارف والمفاهيم </td>
            <td colspan="3" style="border: 1px solid black; padding: 8px;">$x1</td>
        </tr>
        <tr>
            <td colspan="1" style="font-weight: bold; border: 1px solid black; padding: 8px;">B- المهارات الذهنية </td>
            <td colspan="3" style="border: 1px solid black; padding: 8px;">$x2</td>
        </tr>
        
        <tr>
            <td colspan="1" style="font-weight: bold; border: 1px solid black; padding: 8px;">C- المهارات المهنية </td>
            <td colspan="3" style="border: 1px solid black; padding: 8px;">$x3</td>
        </tr>
        <tr>
            <td colspan="1" style="font-weight: bold; border: 1px solid black; padding: 8px;">D- المهارات العامة</td>
            <td colspan="3" style="border: 1px solid black; padding: 8px;">$x4</td>
        </tr>
    </table>
    
    <br>''';
}