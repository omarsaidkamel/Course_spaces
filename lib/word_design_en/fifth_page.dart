

import 'package:coursespecs/form_class.dart';
String d='☐',e='☑';

String fifth_page(CourseForm courseForm){

    return '''
  <br>
      
   <table style="width: 100%; border: 1px solid black; border-collapse: collapse;">
    <tr style="background-color: #c4c4c4; color: red;">
        <td colspan="3" style="font-weight: bold; padding: 8px;">
            (6) Teaching & Learning Strategies
        </td>
    </tr>
    <tr>
         <td style="border: 1px solid black; padding: 8px; ">
               ${(courseForm.c1=='true'?e:d)} Direct learning
            </td>
        <td style="border: 1px solid black; padding: 8px;">
              ${(courseForm.c2=='true'?e:d)}  Distance learning (synchronous/asynchronou)
        </td>
        <td style="border: 1px solid black; padding: 8px;">
             ${(courseForm.c3=='true'?e:d)} Collaborative learning
        </td>
    </tr>
    <tr>
        <td style="border: 1px solid black; padding: 8px;">
            ${(courseForm.c4=='true'?e:d)} Active learning
        </td>
        <td style="border: 1px solid black; padding: 8px;">
               ${(courseForm.c5=='true'?e:d)} Problem solving
        </td>
        <td style="border: 1px solid black; padding: 8px;">
              ${(courseForm.c6=='true'?e:d)}  Self learning
        </td>
    </tr>
    <tr>
        <td style="border: 1px solid black; padding: 8px;">
              ${(courseForm.c7=='true'?e:d)}  Brainstorming
        </td>
        <td style="border: 1px solid black; padding: 8px;">
              ${(courseForm.c8=='true'?e:d)} Critical thinking
        </td>
        <td style="border: 1px solid black; padding: 8px;">
             ${(courseForm.c9=='true'?e:d)}  Project-based learning
        </td>
    </tr>
</table>

    <br>
    
      <table style="width: 100%; border-collapse: collapse; text-align: center;">
        <tr>
            <td colspan="5" style="font-weight: bold; padding: 8px; color: red; text-align: left; background-color: #c4c4c4;">
                (7) Assessment Methods
            </td>
        </tr>
        <tr>
            <td  colspan="2" style="border: 1px solid black; padding: 8px;">Methods used</td>
            <td style="border: 1px solid black; padding: 8px;">Mark</td>
            <td style="border: 1px solid black; padding: 8px;">Percentage (%)</td>
            <td style="border: 1px solid black; padding: 8px;">Week</td>
        </tr>
        <tr>
            <td rowspan="4" style="border: 1px solid black; padding: 8px; writing-mode: vertical-lr; transform: rotate(180deg); font-weight: bold;">
                Course Work
            </td>
            <td style="border: 1px solid black; padding: 8px;">Attendance & Participation</td>
            <td style="border: 1px solid black; padding: 8px;">${courseForm.secondTableController41}</td>
            <td style="border: 1px solid black; padding: 8px;">${courseForm.secondTableController42}</td>
            <td style="border: 1px solid black; padding: 8px;">${courseForm.secondTableController43}</td>
        </tr>
        <tr>
            <td style="border: 1px solid black; padding: 8px;">Assignments</td>
            <td style="border: 1px solid black; padding: 8px;">${courseForm.secondTableController51}</td>
            <td style="border: 1px solid black; padding: 8px;">${courseForm.secondTableController52}</td>
            <td style="border: 1px solid black; padding: 8px;">${courseForm.secondTableController53}</td>
        </tr>
        <tr>
            <td style="border: 1px solid black; padding: 8px;">Quizzes</td>
            <td style="border: 1px solid black; padding: 8px;">${courseForm.secondTableController61}</td>
            <td style="border: 1px solid black; padding: 8px;">${courseForm.secondTableController62}</td>
            <td style="border: 1px solid black; padding: 8px;">${courseForm.secondTableController63}</td>
        </tr>
        <tr>
            <td style="border: 1px solid black; padding: 8px;">Lab Exam</td>
            <td style="border: 1px solid black; padding: 8px;">${courseForm.secondTableController71}</td>
            <td style="border: 1px solid black; padding: 8px;">${courseForm.secondTableController72}</td>
            <td style="border: 1px solid black; padding: 8px;">${courseForm.secondTableController73}</td>
        </tr>
        <tr>
            <td colspan="2" style="border: 1px solid black; padding: 8px;">Mid- Term Exam</td>
            <td style="border: 1px solid black; padding: 8px;">${courseForm.secondTableController11}</td>
            <td style="border: 1px solid black; padding: 8px;">${courseForm.secondTableController12}</td>
            <td style="border: 1px solid black; padding: 8px;">${courseForm.secondTableController13}</td>
        </tr>
        <tr>
            <td colspan="2"  style="border: 1px solid black; padding: 8px;">Final Exam (Written)</td>
            <td style="border: 1px solid black; padding: 8px;">${courseForm.secondTableController21}</td>
            <td style="border: 1px solid black; padding: 8px;">${courseForm.secondTableController22}</td>
            <td style="border: 1px solid black; padding: 8px;">${courseForm.secondTableController23}</td>
        </tr>
        
           <tr>
            <td colspan="2"  style="border: 1px solid black; padding: 8px;">Total</td>
            <td style="border: 1px solid black; padding: 8px;">${courseForm.secondTableController81}</td>
            <td style="border: 1px solid black; padding: 8px;">${courseForm.secondTableController82}</td>
            <td style="border: 1px solid black; padding: 8px; background-color: #c4c4c4;"></td>
        </tr>
    </table>
    
    <br>
    
    <table style="width: 100%; border: 1px solid black; border-collapse: collapse;">
        <!-- First Row -->
        <tr style="background-color: #c4c4c4; color: red;">
            <td colspan="4" style="font-weight: bold;  padding: 8px; ">(8)Text Books and References</td>
        </tr>
        <tr>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">a- Notes</td>
            <td colspan="3" style="border: 1px solid black; padding: 8px;">${courseForm.notes}</td>
        </tr>
        <tr>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">b- Text Books</td>
            <td colspan="3" style="border: 1px solid black; padding: 8px;">${courseForm.textBooks}</td>
        </tr>
        
        <tr>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">c- Recommended Books</td>
            <td colspan="3" style="border: 1px solid black; padding: 8px;">${courseForm.recommendedBooks}</td>
        </tr>
        <tr>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">d- Periodicals,WebSites,.....etc.</td>
            <td colspan="3" style="border: 1px solid black; padding: 8px;">${courseForm.periodicals}</td>
        </tr>
    </table>
    
    <br>
    
    ''';
}