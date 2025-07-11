import 'package:coursespecs/form_class.dart';

import '../ctvsall1_class.dart';
import '../ctvsalll_class.dart';
import 'fifth_page.dart';
String sixth_page1(CourseForm courseForm, CtvsalllClass ctvsalll, Ctvsall1Class ctvsall1) {
    return '''
<table style="width: 100%; border: 1px solid black; border-collapse: collapse; font-size: 10px; table-layout: fixed;">
  <colgroup>
    <col style="width: 20%;">
    <col style="width: 40%;">
    <col style="width: 40%;">
  </colgroup>
  <tr>
    <td rowspan="20" style="background-color: #c4c4c4; color: red; font-weight: bold; padding: 8px; border: 1px solid black; transform: rotate(-90deg); white-space: nowrap; text-align: center; vertical-align: middle;">
      (9) CourseTopics Vs. (CourseILOs) & (Teaching & Learning Strategies) & (Assessment Methods)
    </td>
    <td style="border: 1px solid black;">Week</td>
    <td style="border: 1px solid black;"></td>
  </tr>
  <tr>
    <td style="border: 1px solid black;">Course Topics</td>
    <td style="border: 1px solid black;"></td>
  </tr>
  <tr>
    <td style="border: 1px solid black;">Course ILOs</td>
    <td style="border: 1px solid black;">Knowledge and Understanding</td>
  </tr>
  <tr>
    <td style="border: 1px solid black;">Teaching & Learning Strategies</td>
    <td style="border: 1px solid black;">Intellectual Skills</td>
  </tr>
  <tr>
    <td style="border: 1px solid black;">Assessment Methods</td>
    <td style="border: 1px solid black;">Professional & Practical Skills</td>
  </tr>
  <tr><td></td><td style="border: 1px solid black;">General & Transferable Skills</td></tr>
  <tr><td></td><td style="border: 1px solid black;">Direct learning</td></tr>
  <tr><td></td><td style="border: 1px solid black;">Active learning</td></tr>
  <tr><td></td><td style="border: 1px solid black;">Brainstorming</td></tr>
  <tr><td></td><td style="border: 1px solid black;">Distance learning (synchronous/asynchronous)</td></tr>
  <tr><td></td><td style="border: 1px solid black;">Problem solving</td></tr>
  <tr><td></td><td style="border: 1px solid black;">Critical thinking</td></tr>
  <tr><td></td><td style="border: 1px solid black;">Collaborative learning</td></tr>
  <tr><td></td><td style="border: 1px solid black;">Self learning</td></tr>
  <tr><td></td><td style="border: 1px solid black;">Project based learning</td></tr>
  <tr><td></td><td style="border: 1px solid black;">Assignments</td></tr>
  <tr><td></td><td style="border: 1px solid black;">Quizzes</td></tr>
  <tr><td></td><td style="border: 1px solid black;">Lab Exam</td></tr>
  <tr><td></td><td style="border: 1px solid black;">Mid-Term Exam</td></tr>
  <tr><td></td><td style="border: 1px solid black;">Final Exam (Written)</td></tr>
</table>



<br>

<span><strong>Course Lecturer:</strong> ${ctvsall1.courseLecturer}</span><br>
<span><strong>Head of Program (HOP):</strong> ${courseForm.director}</span>
''';
}

String sixth_page( CourseForm courseForm, CtvsalllClass ctvsalll, Ctvsall1Class ctvsall1) {

    return
        '''
        <table style="width: 100%; border: 1px solid black; border-collapse: collapse;">
        <!-- First Row -->
        <tr style="background-color: #c4c4c4; color: red;">
            <td colspan="25" style="font-weight: bold;  padding: 8px; "> (9) CourseTopics Vs. (CourseILOs) & (Teaching & Learning Strategies) & (Assessment Methods)</td>
        </tr>
        <tr>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 8px; font-size: 10px;">Week</td>
            <td colspan="6" style="text-align: center; border: 1px solid black; padding: 8px; font-size: 10px;">Course Topics</td>
            <td colspan="4" style="text-align: center; border: 1px solid black; padding: 8px; font-size: 10px;">CourseILOs</td>
            <td colspan="9" style="text-align: center; border: 1px solid black; padding: 8px; font-size: 10px;">Teaching & Learning Strategies</td>
            <td colspan="5" style="text-align: center; border: 1px solid black; padding: 8px; font-size: 10px;">Assessment Methods</td>
        </tr>
         <tr>
            <td colspan="1" style="background-color: #c4c4c4; border: 1px solid black; padding: 3px; font-size: 5px;"></td>
            <td colspan="6" style="background-color: #c4c4c4;border: 1px solid black; padding: 3px; font-size: 5px;"></td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;"> Knowledge and Understanding</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">Intellectual Skills</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">Professional & Practical Skills</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">General & Transferable Skills</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">Direct learning</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">Active learning</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">Brainstorming</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">Distance learning (synchronous/asynchronous)</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">Problem solving</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">Critical thinking</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">Collaborative learning</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">Self learning</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">Project based learning</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">Assignments</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">Quizzes</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">Lab.Exam</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">Mid-Term Exam</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">Final Exam (Written)</td>
        </tr>
        
        
         <tr>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">1</td>
            <td colspan="6" style="border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.courseTopicsController1}</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.knowledgeController1}</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.intellectualController1}</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.professionalController1}</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.generalController1}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.direct1 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.active1 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.brainstorming1 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.distance1 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.problem1 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.critical1 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.collaborative1 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.self1 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.project1 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.assignments1 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.quizzes1 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.lab1 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.midterm1 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.finalExam1 == 'true' ? d : e}</td>
        </tr>
        
              <tr>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">2</td>
            <td colspan="6" style="border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.courseTopicsController2}</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.knowledgeController2}</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.intellectualController2}</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.professionalController2}</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.generalController2}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.direct2 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.active2 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.brainstorming2 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.distance2 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.problem2 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.critical2 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.collaborative2 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.self2 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.project2 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.assignments2 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.quizzes2 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.lab2 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.midterm2 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.finalExam2 == 'true' ? d : e}</td>
        </tr>
        
        
        <tr>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">3</td>
            <td colspan="6" style="border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.courseTopicsController3}</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.knowledgeController3}</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.intellectualController3}</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.professionalController3}</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.generalController3}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.direct3 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.active3 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.brainstorming3 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.distance3 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.problem3 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.critical3 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.collaborative3 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.self3 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.project3 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.assignments3 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.quizzes3 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.lab3 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.midterm3 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.finalExam3 == 'true' ? d : e}</td>
        </tr>
        
              <tr>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">4</td>
            <td colspan="6" style="border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.courseTopicsController4}</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.knowledgeController4}</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.intellectualController4}</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.professionalController4}</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.generalController4}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.direct4 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.active4 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.brainstorming4 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.distance4 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.problem4 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.critical4 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.collaborative4 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.self4 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.project4 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.assignments4 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.quizzes4 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.lab4 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.midterm4 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.finalExam4 == 'true' ? d : e}</td>
        </tr>
        
                 <tr>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">5</td>
            <td colspan="6" style="border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.courseTopicsController5}</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.knowledgeController5}</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.intellectualController5}</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.professionalController5}</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.generalController5}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.direct5 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.active5 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.brainstorming5 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.distance5 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.problem5 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.critical5 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.collaborative5 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.self5 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.project5 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.assignments5 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.quizzes5 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.lab5 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.midterm5 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.finalExam5 == 'true' ? d : e}</td>
        </tr>
        
       <tr>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">6</td>
            <td colspan="6" style="border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.courseTopicsController6}</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.knowledgeController6}</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.intellectualController6}</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.professionalController6}</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.generalController6}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.direct6 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.active6 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.brainstorming6 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.distance6 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.problem6 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.critical6 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.collaborative6 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.self6 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.project6 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.assignments6 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.quizzes6 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.lab6 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.midterm6 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.finalExam6 == 'true' ? d : e}</td>
        </tr>
        
        
                      <tr>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">7</td>
            <td colspan="6" style="border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.courseTopicsController7}</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.knowledgeController7}</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.intellectualController7}</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.professionalController7}</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.generalController7}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.direct7 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.active7 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.brainstorming7 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.distance7 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.problem7 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.critical7 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.collaborative7 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.self7 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.project7 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.assignments7 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.quizzes7 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.lab7 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.midterm7 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.finalExam7 == 'true' ? d : e}</td>
        </tr>
        
        
          <tr>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">8</td>
            <td colspan="24" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;"> Mid-Term Exam</td>
          </tr>
        
        
                     <tr>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">9</td>
            <td colspan="6" style="border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.courseTopicsController9}</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.knowledgeController9}</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.intellectualController9}</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.professionalController9}</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.generalController9}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.direct9 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.active9 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.brainstorming9 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.distance9 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.problem9 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.critical9 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.collaborative9 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.self9 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.project9 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.assignments9 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.quizzes9 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.lab9 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.midterm9 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.finalExam9 == 'true' ? d : e}</td>
        </tr>
        
        
        
                      <tr>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">10</td>
            <td colspan="6" style="border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.courseTopicsController10}</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.knowledgeController10}</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.intellectualController10}</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.professionalController10}</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.generalController10}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.direct10 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.active10 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.brainstorming10 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.distance10 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.problem10 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.critical10 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.collaborative10 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.self10 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.project10 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.assignments10 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.quizzes10 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.lab10 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.midterm10 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.finalExam10 == 'true' ? d : e}</td>
        </tr>
        
        
        
        
                      <tr>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">11</td>
            <td colspan="6" style="border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.courseTopicsController11}</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.knowledgeController11}</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.intellectualController11}</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.professionalController11}</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.generalController11}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.direct11 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.active11 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.brainstorming11 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.distance11 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.problem11 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.critical11 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.collaborative11 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.self11 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.project11 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.assignments11 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.quizzes11 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.lab11 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.midterm11 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.finalExam11 == 'true' ? d : e}</td>
        </tr>
        
        
        
                      <tr>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">12</td>
            <td colspan="6" style="border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.courseTopicsController12}</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.knowledgeController12}</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.intellectualController12}</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.professionalController12}</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.generalController12}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.direct12 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.active12 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.brainstorming12 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsalll.distance12 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.problem12 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.critical12 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.collaborative12 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.self12 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.project12 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.assignments12 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.quizzes12 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.lab12 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.midterm12 == 'true' ? d : e}</td>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">${ctvsall1.finalExam12 == 'true' ? d : e}</td>
        </tr>
        
        
         
          <tr>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">13</td>
            <td colspan="24" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">Final Exam (Written)</td>
          </tr>
    </table>

    ''';
}
