import 'package:coursespecs/form_class.dart';
import 'package:coursespecs/main_data.dart';

String first_page_ar(String imageSrc, CourseForm courseForm) {
  return ''' 
    <!-- Header Section -->
    <table style="width: 100%; margin-bottom: 20px; text-align: right;">
        <tr>
            <td style="text-align: left;"> 
                <img src="$imageSrc" alt="Logo" width="150" height="50"> 
            </td>
            <td style="text-align: center; font-weight: bold;">
                معهد العبور للادارة والحاسبات ونظم المعلومات<br>
                Obour High Institute for Management & Informatics
            </td>
        </tr>
        <tr>
            <td colspan="2" style="text-align: center; padding: 8px;">
                <span style="color: black; font-weight: bold;">Course Specs.</span><br>
                <span style="color: red; font-weight: bold;">(${courseForm.courseCode}) ${courseForm.courseName}</span>
            </td>
        </tr>
    </table>

    <!-- Basic Information Table -->
    <table style="width: 100%; border: 1px solid black; border-collapse: collapse; direction: rtl; text-align: left;">
        <tr style="background-color: #c4c4c4; color: red;">
            <td colspan="4" style="font-weight: bold; padding: 8px; direction: rtl;">(1) المعلومات الأساسية</td>
        </tr>
        <tr>
            <td colspan="2" style="border: 1px solid black; padding: 8px;">اسم البرنامج واللائحة: ${courseForm.programTitleBylaw}</td>
            <td colspan="2" style="border: 1px solid black; padding: 8px;">نظام الدراسة: ${courseForm.education_system}</td>
        </tr>
        <tr>
            <td colspan="2" style="border: 1px solid black; padding: 8px;">كود المقرر: ${courseForm.courseCode}</td>
            <td colspan="2" style="border: 1px solid black; padding: 8px;">اسم المقرر: ${courseForm.courseName}</td>
        </tr>
        <tr>
            <td colspan="2" style="border: 1px solid black; padding: 8px;">العام الدراسي :${courseForm.academicyear}</td>
            <td style="border: 1px solid black; padding: 8px;">الفرقة: ${courseForm.level}</td>
            <td style="border: 1px solid black; padding: 8px;">الفصل: ${courseForm.semester}</td>
        </tr>
        <tr>
            <td colspan="4" style="border: 1px solid black; padding: 8px;">القسم المسؤول عن المقرر: ${courseForm.dept_offering_the_course}</td>
        </tr>
        <tr>
            <td colspan="2" style="border: 1px solid black; padding: 8px;">نوع المقرر: ${courseForm.course_type}</td>
            <td colspan="2" style="border: 1px solid black; padding: 8px;">متطلب(ان وجد) ${courseForm.prerequisite_name} - ${courseForm.prerequisite_code}</td>
        </tr>
        <tr>
            <td style="border: 1px solid black; padding: 8px;">اجمالي الساعات: ${courseForm.noofcredits}</td>
            <td style="border: 1px solid black; padding: 8px;">نظري: ${courseForm.lecture}</td>
            <td style="border: 1px solid black; padding: 8px;">تطبيقي: ${courseForm.tutorial}</td>
            <td style="border: 1px solid black; padding: 8px;">عملي(ان وجد): ${courseForm.lab}</td>
        </tr>
        <tr>
            <td colspan="4" style="border: 1px solid black; padding: 8px;">${basicInformationData[16]!['ar']!}: ${courseForm.course_description_accreditation_body}</td>
        </tr>
        <tr>
           <td colspan="4" style="border: 1px solid black; padding: 8px;">${basicInformationData[15]!['ar']!}: ${courseForm.course_description_approval_date}</td>
        </tr>
    </table>

    <br>

    <!-- Course Content -->
    <table style="width: 100%; border: 1px solid black; border-collapse: collapse; direction: rtl; text-align: left;">
        <tr style="background-color: #c4c4c4; color: red;">
            <td colspan="4" style="font-weight: bold; padding: 8px;">(2) محتوى المقرر</td>
        </tr>
        <tr>
            <td colspan="4" style="border: 1px solid black; padding: 8px;">${courseForm.courseContent}</td>
        </tr>
    </table>
<br>
   
  ''';
}
/* <br>

    <!-- Course Aims -->
    <table style="width: 100%; border: 1px solid black; border-collapse: collapse; direction: rtl; text-align: left;">
        <tr style="background-color: #c4c4c4; color: red;">
            <td colspan="4" style="font-weight: bold; padding: 8px;">(3) أهداف المقرر</td>
        </tr>
        <tr>
            <td colspan="4" style="border: 1px solid black; padding: 8px;">${courseForm.courseAims}</td>
        </tr>
    </table>

    <br>*/