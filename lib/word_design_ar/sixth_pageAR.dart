import 'package:coursespecs/form_class.dart';

import '../ctvsall1_class.dart';
import '../ctvsalll_class.dart';
import 'fifth_pageAR.dart';

String sixth_page_ar( CourseForm courseForm, CtvsalllClass ctvsalll, Ctvsall1Class ctvsall1) {

    return
        '''<table style="width: 100%; border: 1px solid black; border-collapse: collapse;  text-align: center; direction: rtl;">
        <!-- First Row -->
        <tr style="background-color: #c4c4c4; color: red;">
            <td colspan="25" style="font-weight: bold;  padding: 8px; text-align: right;"> (9) مصفوفة ربط موضوعات المقرر مع (نواتج التعلم المستهدفة للمقرر - وإستراتيجيات التعليم والتعلم - وأساليب التقويم)</td>
        </tr>
        <tr>
            <td colspan="1" style="text-align: center; border: 1px solid black; padding: 8px; font-size: 10px;">الأسبوع</td>
            <td colspan="6" style="text-align: center; border: 1px solid black; padding: 8px; font-size: 10px;">موضوعات المقرر</td>
            <td colspan="4" style="text-align: center; border: 1px solid black; padding: 8px; font-size: 10px;">نواتج التعلم المستهدفة للمقرر </td>
            <td colspan="9" style="text-align: center; border: 1px solid black; padding: 8px; font-size: 10px;">إستراتيجيات التعليم والتعلم</td>
            <td colspan="5" style="text-align: center; border: 1px solid black; padding: 8px; font-size: 10px;">أساليب التقويم</td>
        </tr>
         <tr>
            <td colspan="1" style="background-color: #c4c4c4; border: 1px solid black; padding: 3px; font-size: 5px;"></td>
            <td colspan="6" style="background-color: #c4c4c4;border: 1px solid black; padding: 3px; font-size: 5px;"></td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;"> المعارف والمفاهيم</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">المهارات الذهنية</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">المهارات المهنية </td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">المهارات العامة </td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">التعلم المباشر</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">التعلم النشط</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">العصف الذهنى</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">التعلم عن بعد</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">حل المشكلات</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">التفكير الناقد</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">التعلم التعاونى</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">التعلم الذاتى</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">التعلم القائم على المشروعات</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">تكليفات</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">إمتحانات مفاجئة (كويز)</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">الإمتحان العملى (إن وجد)</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">الميد ترم</td>
            <td colspan="1" style="border: 1px solid black; padding: 3px; font-size: 5px;">الإمتحان النهائى </td>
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
            <td colspan="24" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;"> إمتحان الميد ترم</td>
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
            <td colspan="24" style="text-align: center; border: 1px solid black; padding: 3px; font-size: 5px;">مراجعة أونلاين</td>
          </tr>
    </table>
    
    <br>
<div dir="rtl" style="text-align: right;">
  <strong>أستاذ المقرر:</strong> ${ctvsall1.courseLecturer}
  <br>
  <strong>رئيس البرنامج:</strong> ${courseForm.director}
</div>
    ''';
}