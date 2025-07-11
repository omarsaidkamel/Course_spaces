import 'package:coursespecs/form_class.dart';

String third_page(CourseForm courseForm){
  return ''' <table style="width: 100%; border: 1px solid black; border-collapse: collapse; text-align: center;">
        <!-- First Row -->
        <tr style="background-color: #c4c4c4;">
            <td colspan="2" style="font-weight: bold;  padding: 8px; color: red; text-align: left;">(5a) Course Outline</td>
            <td colspan="4" style="font-weight: bold;  padding: 8px;"> No.of credits</td>
        </tr>
        <tr>
            <td colspan="1" style="font-weight: bold; border: 1px solid black; padding: 8px;">Week</td>
            <td colspan="1" style="font-weight: bold; border: 1px solid black; padding: 8px;">Course Topics</td>
            <td colspan="1" style="font-weight: bold; border: 1px solid black; padding: 8px;">Theoretical Teaching (Lectures, ... )</td>
            <td colspan="1" style="font-weight: bold; border: 1px solid black; padding: 8px;">Training (Practical, ... )</td>
            <td colspan="1" style="font-weight: bold; border: 1px solid black; padding: 8px;">Self-Learning (Practical, Assignments, ... )</td>
            <td colspan="1" style="font-weight: bold; border: 1px solid black; padding: 8px;">Other</td>
        </tr>
        <tr>
           <td colspan="1" style="font-weight: bold; border: 1px solid black; padding: 8px;">1</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.firstTableController11}</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.firstTableController12}</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.firstTableController13}</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.firstTableController14}</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.labTableController11}</td>
        </tr>
        
         <tr>
           <td colspan="1" style="font-weight: bold; border: 1px solid black; padding: 8px;">2</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.firstTableController21}</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.firstTableController22}</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.firstTableController23}</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.firstTableController24}</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.labTableController21}</td>
        </tr>
        
        
       <tr>
           <td colspan="1" style="font-weight: bold; border: 1px solid black; padding: 8px;">3</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.firstTableController31}</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.firstTableController32}</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.firstTableController33}</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.firstTableController34}</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.labTableController31}</td>
        </tr>
        
        <tr>
           <td colspan="1" style="font-weight: bold; border: 1px solid black; padding: 8px;">4</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.firstTableController41}</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.firstTableController42}</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.firstTableController43}</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.firstTableController44}</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.labTableController41}</td>
        </tr>
        
       <tr>
           <td colspan="1" style="font-weight: bold; border: 1px solid black; padding: 8px;">5</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.firstTableController51}</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.firstTableController52}</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.firstTableController53}</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.firstTableController54}</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.labTableController51}</td>
        </tr>
        
       <tr>
           <td colspan="1" style="font-weight: bold; border: 1px solid black; padding: 8px;">6</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.firstTableController61}</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.firstTableController62}</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.firstTableController63}</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.firstTableController64}</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.labTableController61}</td>
        </tr>
        
       <tr>
           <td colspan="1" style="font-weight: bold; border: 1px solid black; padding: 8px;">7</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.firstTableController71}</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.firstTableController72}</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.firstTableController73}</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.firstTableController74}</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.labTableController71}</td>
        </tr>
        
        <tr>
           <td colspan="1" style="font-weight: bold; border: 1px solid black; padding: 8px;">8</td>
            <td colspan="5" style="font-weight: bold; border: 1px solid black; padding: 8px;"> Mid-Term Exam</td>
        </tr>
        
       <tr>
           <td colspan="1" style="font-weight: bold; border: 1px solid black; padding: 8px;">9</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.firstTableController91}</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.firstTableController92}</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.firstTableController93}</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.firstTableController94}</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.labTableController81}</td>
        </tr>
        
     <tr>
           <td colspan="1" style="font-weight: bold; border: 1px solid black; padding: 8px;">10</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.firstTableController101}</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.firstTableController102}</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.firstTableController103}</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.firstTableController104}</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.labTableController91}</td>
        </tr>
        
       <tr>
           <td colspan="1" style="font-weight: bold; border: 1px solid black; padding: 8px;">11</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.firstTableController111}</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.firstTableController112}</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.firstTableController113}</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.firstTableController114}</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.labTableController101}</td>
        </tr>
        
       <tr>
           <td colspan="1" style="font-weight: bold; border: 1px solid black; padding: 8px;">12</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.firstTableController121}</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.firstTableController122}</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.firstTableController123}</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.firstTableController124}</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.labTableController111}</td>
        </tr>
        
        <tr>
           <td colspan="1" style="font-weight: bold; border: 1px solid black; padding: 8px;">13</td>
            <td colspan="1" style="font-weight: bold; border: 1px solid black; padding: 8px;">Online Revision</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.firstTableController132}</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.firstTableController133}</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.firstTableController134}</td>
            <td colspan="1" style="font-weight: bold; border: 1px solid black; padding: 8px;">Online Revision</td> </tr>     
        <tr>
            <td colspan="2" style="font-weight: bold; border: 1px solid black; padding: 8px;">Total number of credits</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.firstTableController142}</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.firstTableController143}</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.firstTableController144}</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;"></td>
        </tr>
    </table>

     <br>''';
}