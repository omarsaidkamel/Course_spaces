import 'package:coursespecs/form_class.dart';
import 'package:coursespecs/main_data.dart';

String first_page(String imageSrc,CourseForm courseForm){
  return ''' <!-- Header Section -->
    <table style="width: 100%; margin-bottom: 20px;">
        <tr>
            <td style="text-align: left;"> 
                <img src="$imageSrc" alt="Logo" width="150" height="50"> 
            </td>
            <td style="text-align: center; font-weight: bold;">معهد العبور للادارة والحاسبات ونظم المعلومات<br>Obour High Institute for Management & Informatics</td>
        </tr>
        <tr>
            <td colspan="2" style="text-align: center; padding: 8px;">
                <span style="color: black; font-weight: bold;">Course Specs.</span><br>
                <span style="color: red; font-weight: bold;">(${courseForm.courseCode}) ${courseForm.courseName}</span>
            </td>
        </tr>
    </table>
    
    
    
    <br>
     <table style="width: 100%; border: 1px solid black; border-collapse: collapse;">
        <!-- First Row -->
        <tr style="background-color: #c4c4c4; color: red;">
            <td colspan="4" style="font-weight: bold;  padding: 8px; ">(1) Basic Information</td>
        </tr>
        
        <!-- Second Row -->
        <tr>
            <td colspan="2" style="border: 1px solid black; padding: 8px;">Program title & bylaw: ${courseForm.programTitleBylaw}</td>
            <td colspan="2" style="border: 1px solid black; padding: 8px;">Education system: ${courseForm.education_system}</td>
        </tr>
        
        <!-- Third Row -->
        <tr>
            <td colspan="2" style="border: 1px solid black; padding: 8px;">Course code: ${courseForm.courseCode}</td>
            <td colspan="2" style="border: 1px solid black; padding: 8px;">Course name: ${courseForm.courseName}</td>
        </tr>
        
        <!-- Fourth Row -->
        <tr>
            <td colspan="2" style="border: 1px solid black; padding: 8px;">Academic year: ${courseForm.academicyear}</td>
            <td style="border: 1px solid black; padding: 8px;">Level: ${courseForm.level}</td>
            <td style="border: 1px solid black; padding: 8px;">Semester: ${courseForm.semester}</td>
        </tr>
        
        <!-- Fifth Row -->
        <tr>
            <td colspan="4" style="border: 1px solid black; padding: 8px;">Dept. offering course: ${courseForm.dept_offering_the_course}</td>
        </tr>
        
        <!-- Sixth Row -->
        <tr>
            <td colspan="2" style="border: 1px solid black; padding: 8px;">Course type: ${courseForm.course_type}</td>
            <td colspan="2" style="border: 1px solid black; padding: 8px;">Prerequisite: ${courseForm.prerequisite_name} - ${courseForm.prerequisite_code}</td>
        </tr>
        
        <!-- Seventh Row -->
        <tr>
            <td style="border: 1px solid black; padding: 8px;">No. of credits: ${courseForm.noofcredits}</td>
            <td style="border: 1px solid black; padding: 8px;">Lectures: ${courseForm.lecture}</td>
            <td style="border: 1px solid black; padding: 8px;">Tutorial: ${courseForm.tutorial}</td>
            <td style="border: 1px solid black; padding: 8px;">Lab: ${courseForm.lab}</td>
        </tr>
         <tr>
            <td colspan="4" style="border: 1px solid black; padding: 8px;">${basicInformationData[16]!['en']!}: ${courseForm.course_description_accreditation_body}</td>
        </tr>
        <tr>
           <td colspan="4" style="border: 1px solid black; padding: 8px;">${basicInformationData[15]!['en']!}: ${courseForm.course_description_approval_date}</td>
        </tr>
    </table>
        <br>
     <table style="width: 100%; border: 1px solid black; border-collapse: collapse;">
        <!-- First Row -->
        <tr style="background-color: #c4c4c4; color: red;">
            <td colspan="4" style="font-weight: bold;  padding: 8px; ">(2) Course Content</td>
        </tr>
        
        <!-- Second Row -->
        <tr>
            <td colspan="4" style="border: 1px solid black; padding: 8px;">${courseForm.courseContent}</td>
        </tr>
    </table>
     <br>
    ''';
}

/* <br>
         <table style="width: 100%; border: 1px solid black; border-collapse: collapse;">
        <!-- First Row -->
        <tr style="background-color: #c4c4c4; color: red;">
            <td colspan="4" style="font-weight: bold;  padding: 8px; ">(3) Course Aims</td>
        </tr>

        <!-- Second Row -->
        <tr>
            <td colspan="4" style="border: 1px solid black; padding: 8px;">${courseForm.courseAims}</td>
        </tr>
    </table>
    <br>*/