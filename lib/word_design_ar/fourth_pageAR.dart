import 'package:coursespecs/form_class.dart';

String fourth_page_ar(CourseForm courseForm){
  return '''
      <table style="width: 100%; border: 1px solid black; border-collapse: collapse; text-align: center; direction: rtl;">
        <!-- First Row -->
        <tr style="background-color: #c4c4c4;">
            <td colspan="4" style="font-weight: bold; padding: 8px; color: red; text-align: right;">(5b) توزيع التطبيقي / العملي </td>
        </tr>
        <tr>
            <td colspan="1" style="font-weight: bold;border: 1px solid black; padding: 8px;">الأسبوع</td>
            <td colspan="2" style="font-weight: bold;border: 1px solid black; padding: 8px;"> موضوعات التطبيقي / العملى </td>
            <td colspan="1" style="font-weight: bold;border: 1px solid black; padding: 8px;">الساعات</td>
        </tr>
        <tr>
           <td colspan="1" style="font-weight: bold;border: 1px solid black; padding: 8px;">1</td>
            <td colspan="2" style="border: 1px solid black; padding: 8px;">${courseForm.labTableController11}</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.firstTableController14}</td>
        </tr>
        
         <tr>
           <td colspan="1" style="font-weight: bold;border: 1px solid black; padding: 8px;">2</td>
            <td colspan="2" style="border: 1px solid black; padding: 8px;">${courseForm.labTableController21}</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.firstTableController24}</td>
        </tr>
        
        
       <tr>
           <td colspan="1" style="font-weight: bold;border: 1px solid black; padding: 8px;">3</td>
            <td colspan="2" style="border: 1px solid black; padding: 8px;">${courseForm.labTableController31}</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.firstTableController34}</td>
        </tr>
        
       <tr>
           <td colspan="1" style="font-weight: bold;border: 1px solid black; padding: 8px;">4</td>
            <td colspan="2" style="border: 1px solid black; padding: 8px;">${courseForm.labTableController41}</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.firstTableController44}</td>
        </tr>
        
        <tr>
           <td colspan="1" style="font-weight: bold;border: 1px solid black; padding: 8px;">5</td>
            <td colspan="2" style="border: 1px solid black; padding: 8px;">${courseForm.labTableController51}</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.firstTableController54}</td>
        </tr>
        
       <tr>
           <td colspan="1" style="font-weight: bold;border: 1px solid black; padding: 8px;">6</td>
            <td colspan="2" style="border: 1px solid black; padding: 8px;">${courseForm.labTableController61}</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.firstTableController64}</td>
        </tr>
        
        <tr>
           <td colspan="1" style="font-weight: bold;border: 1px solid black; padding: 8px;">7</td>
            <td colspan="2" style="border: 1px solid black; padding: 8px;">${courseForm.labTableController71}</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.firstTableController74}</td>
        </tr>
        
        <tr>
           <td colspan="1" style="font-weight: bold;border: 1px solid black; padding: 8px;">8</td>
            <td colspan="3" style="font-weight: bold;border: 1px solid black; padding: 8px;">امتحان الميد ترم</td>
        </tr>
        
        <tr>
           <td colspan="1" style="font-weight: bold;border: 1px solid black; padding: 8px;">9</td>
            <td colspan="2" style="border: 1px solid black; padding: 8px;">${courseForm.labTableController81}</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.firstTableController94}</td>
        </tr>
        
       <tr>
           <td colspan="1" style="font-weight: bold;border: 1px solid black; padding: 8px;">10</td>
            <td colspan="2" style="border: 1px solid black; padding: 8px;">${courseForm.labTableController91}</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.firstTableController104}</td>
        </tr>
        
        <tr>
           <td colspan="1" style="font-weight: bold;border: 1px solid black; padding: 8px;">11</td>
            <td colspan="2" style="border: 1px solid black; padding: 8px;">${courseForm.labTableController101}</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.firstTableController114}</td>
        </tr>
        
        <tr>
           <td colspan="1" style="font-weight: bold;border: 1px solid black; padding: 8px;">12</td>
            <td colspan="2" style="border: 1px solid black; padding: 8px;">${courseForm.labTableController111}</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.firstTableController124}</td>
        </tr>
        
        <tr>
           <td colspan="1" style="font-weight: bold;border: 1px solid black; padding: 8px;">13</td>
            <td colspan="2" style="font-weight: bold;border: 1px solid black; padding: 8px;">مراجعة عامة  (online)</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.firstTableController134}</td>
        </tr>
        
        <tr>
            <td colspan="3" style="font-weight: bold;border: 1px solid black; padding: 8px;">إجمالى الساعات</td>
            <td colspan="1" style="border: 1px solid black; padding: 8px;">${courseForm.firstTableController144}</td>
        </tr>
    </table>''';
}