

import 'package:coursespecs/form_class.dart';
String d='☐',e='☑';

String fifth_page_ar(CourseForm courseForm){

    return '''
  <br>
      
   <table style="width: 100%; border: 1px solid black; border-collapse: collapse;  direction: rtl; text-align: left;">
    <tr style="background-color: #c4c4c4; color: red;">
        <td colspan="3" style="font-weight: bold; padding: 8px;">
            (6) استراتيجيات التعليم والتعلم
        </td>
    </tr>
    <tr>
         <td style="border: 1px solid black; padding: 8px; ">
               ${(courseForm.c1=='true'?e:d)} التعلم المباشر 
            </td>
        <td style="border: 1px solid black; padding: 8px;">
              ${(courseForm.c2=='true'?e:d)} لتعلم عن بعد (متزامن/ غير متزامن)
        </td>
        <td style="border: 1px solid black; padding: 8px;">
             ${(courseForm.c3=='true'?e:d)} التعلم التعاونى
        </td>
    </tr>
    <tr>
        <td style="border: 1px solid black; padding: 8px;">
            ${(courseForm.c4=='true'?e:d)} التعلم النشط
        </td>
        <td style="border: 1px solid black; padding: 8px;">
               ${(courseForm.c5=='true'?e:d)} حل المشكلات
        </td>
        <td style="border: 1px solid black; padding: 8px;">
              ${(courseForm.c6=='true'?e:d)}  التعلم الذاتى
        </td>
    </tr>
    <tr>
        <td style="border: 1px solid black; padding: 8px;">
              ${(courseForm.c7=='true'?e:d)}  العصف الذهنى
        </td>
        <td style="border: 1px solid black; padding: 8px;">
              ${(courseForm.c8=='true'?e:d)} التفكير الناقد
        </td>
        <td style="border: 1px solid black; padding: 8px;">
             ${(courseForm.c9=='true'?e:d)} التعلم القائم على المشروعات
        </td>
    </tr>
</table>

    <br>
    
      <table style=" direction: rtl; text-align: left; width: 100%; border-collapse: collapse; text-align: center;">
        <tr>
            <td colspan="5" style="font-weight: bold; padding: 8px; color: red; text-align: right; background-color: #c4c4c4;">
                (7) تقويم الطلاب
            </td>
        </tr>
        <tr>
            <td  colspan="2" style="border: 1px solid black; padding: 8px;">أساليب التقويم</td>
            <td style="border: 1px solid black; padding: 8px;">الدرجة</td>
            <td style="border: 1px solid black; padding: 8px;">النسبة (%)</td>
            <td style="border: 1px solid black; padding: 8px;">الإسبوع</td>
        </tr>
        <tr>
            <td rowspan="4" style="border: 1px solid black; padding: 8px; writing-mode: vertical-lr; transform: rotate(180deg); font-weight: bold;">
                أعمال السنة بالمقرر
            </td>
            <td style="border: 1px solid black; padding: 8px;">الحضور والمشاركة</td>
            <td style="border: 1px solid black; padding: 8px;">${courseForm.secondTableController41}</td>
            <td style="border: 1px solid black; padding: 8px;">${courseForm.secondTableController42}</td>
            <td style="border: 1px solid black; padding: 8px;">${courseForm.secondTableController43}</td>
        </tr>
        <tr>
            <td style="border: 1px solid black; padding: 8px;">تكليفات</td>
            <td style="border: 1px solid black; padding: 8px;">${courseForm.secondTableController51}</td>
            <td style="border: 1px solid black; padding: 8px;">${courseForm.secondTableController52}</td>
            <td style="border: 1px solid black; padding: 8px;">${courseForm.secondTableController53}</td>
        </tr>
        <tr>
            <td style="border: 1px solid black; padding: 8px;">إمتحانات مفاجئة (كويز)</td>
            <td style="border: 1px solid black; padding: 8px;">${courseForm.secondTableController61}</td>
            <td style="border: 1px solid black; padding: 8px;">${courseForm.secondTableController62}</td>
            <td style="border: 1px solid black; padding: 8px;">${courseForm.secondTableController63}</td>
        </tr>
        <tr>
            <td style="border: 1px solid black; padding: 8px;">الإمتحان العملى (إن وجد)</td>
            <td style="border: 1px solid black; padding: 8px;">${courseForm.secondTableController71}</td>
            <td style="border: 1px solid black; padding: 8px;">${courseForm.secondTableController72}</td>
            <td style="border: 1px solid black; padding: 8px;">${courseForm.secondTableController73}</td>
        </tr>
        <tr>
            <td colspan="2" style="border: 1px solid black; padding: 8px;">إمتحان الميد ترم</td>
            <td style="border: 1px solid black; padding: 8px;">${courseForm.secondTableController11}</td>
            <td style="border: 1px solid black; padding: 8px;">${courseForm.secondTableController12}</td>
            <td style="border: 1px solid black; padding: 8px;">${courseForm.secondTableController13}</td>
        </tr>
        <tr>
            <td colspan="2"  style="border: 1px solid black; padding: 8px;">الإمتحان النهائى (التحريرى)</td>
            <td style="border: 1px solid black; padding: 8px;">${courseForm.secondTableController21}</td>
            <td style="border: 1px solid black; padding: 8px;">${courseForm.secondTableController22}</td>
            <td style="border: 1px solid black; padding: 8px;">${courseForm.secondTableController23}</td>
        </tr>
        
           <tr>
            <td colspan="2"  style="border: 1px solid black; padding: 8px;">إجمالى</td>
            <td style="border: 1px solid black; padding: 8px;">${courseForm.secondTableController81}</td>
            <td style="border: 1px solid black; padding: 8px;">${courseForm.secondTableController82}</td>
            <td style="border: 1px solid black; padding: 8px; background-color: #c4c4c4;"></td>
        </tr>
    </table>
    
    <br>
    
    <table style=" direction: rtl; text-align: left;width: 100%; border: 1px solid black; border-collapse: collapse;">
        <!-- First Row -->
        <tr style="background-color: #c4c4c4; color: red;">
            <td colspan="4" style="font-weight: bold;  padding: 8px; ">(8)الكتب الدراسية والمراجع</td>
        </tr>
        <tr>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">a- مذكرات </td>
            <td colspan="3" style="border: 1px solid black; padding: 8px;">${courseForm.notes}</td>
        </tr>
        <tr>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">b- كتب ملزمة </td>
            <td colspan="3" style="border: 1px solid black; padding: 8px;">${courseForm.textBooks}</td>
        </tr>
        
        <tr>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">c- كتب مقترحة </td>
            <td colspan="3" style="border: 1px solid black; padding: 8px;">${courseForm.recommendedBooks}</td>
        </tr>
        <tr>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">d- دوريات عملية أو نشرات ....إلخ </td>
            <td colspan="3" style="border: 1px solid black; padding: 8px;">${courseForm.periodicals}</td>
        </tr>
    </table>
    
    <br>
    
    ''';
}