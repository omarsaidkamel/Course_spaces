import 'package:coursespecs/ctvsall1_class.dart';
import 'package:coursespecs/ctvsalll_class.dart';
import 'package:coursespecs/main_data.dart';
import 'package:coursespecs/print_screen_ar.dart';
import 'package:coursespecs/print_screen_en.dart';
import 'package:coursespecs/word_ar.dart';
import 'package:coursespecs/word_en.dart';
import 'package:flutter/material.dart';
import 'default_widget.dart';
import 'form_class.dart';
import 'main.dart';

class CourseListPage extends StatefulWidget {
  Map<String,String>? item;
  CourseListPage({Key? key,this.item}) : super(key: key);

  @override
  State<CourseListPage> createState() => _CourseListPageState();
}

class _CourseListPageState extends State<CourseListPage> {
  List<CourseForm> searchCourses = [];
  List<CtvsalllClass> searchCtvsalll = [];
  List<Ctvsall1Class> searchCtvsall1 = [];
  List<CourseForm> courses=[];
  List<CtvsalllClass> ctvsalll=[];
  List<Ctvsall1Class> ctvsall1=[];
  List<CourseForm> copyCourses=[];
  List<CtvsalllClass> copyCtvsalll=[];
  List<Ctvsall1Class> copyCtvsall1=[];
  TextEditingController searchController = TextEditingController();
  /*TextEditingController level = TextEditingController();
  TextEditingController programTitle = TextEditingController();
  TextEditingController academicYear = TextEditingController();

  void filterCourses() {
    searchCourses = [];
    searchCtvsall1 = [];
    searchCtvsalll = [];

    if (level.text.isNotEmpty) {
      searchCourses = copyCourses
          .where((course) => course.level.contains(level.text) ||
          course.level.contains(getArabicLevel(level.text)))
          .toList();
    }

    if (programTitle.text.isNotEmpty) {
      searchCourses = copyCourses
          .where((course) => course.programTitleBylaw.contains(programTitle.text))
          .toList();
    }

    if (academicYear.text.isNotEmpty) {
      searchCourses = copyCourses
          .where((course) => (course.academicyear==academicYear.text))
          .toList();
    }

    setState(() {}); // Refresh UI
  }*/

    String connectPath = 'https://obourinstitutes.com/courses/connect.php'; //'http://localhost:8080//connect.php';
    String ctVSAlllPath = 'https://obourinstitutes.com/courses/ctVSAlll.php'; //'http://localhost:8080//ctVSAll.php';
    String ctVSAllPath1 = 'https://obourinstitutes.com/courses/ctVSAll1.php'; //'http://localhost:8080//ctVSAll.php';
@override
  void initState() {
    // TODO: implement initState
    super.initState();

    fetchCourses(connectPath).then((val1){
      //print(val1);
      setState(() {
      courses =  val1!.map((json) => CourseForm.fromJson(json)).toList();
      fetchCourses(ctVSAlllPath).then((val){
        copyCtvsalll = [];
        copyCtvsall1 = [];
        copyCourses = [];
        setState(() {
          ctvsalll = val!.map((json) => CtvsalllClass.fromJson(json)).toList();
          fetchCourses(ctVSAllPath1).then((val){
            setState(() {
              ctvsall1 = val!.map((json) => Ctvsall1Class.fromJson(json)).toList();
              if(widget.item!['arabic']=='كل'){
                copyCtvsalll = ctvsalll;
                copyCtvsall1 = ctvsall1;
                copyCourses = courses;
              }
              else {
             //   print(widget.item!['arabic']);
                for(int i=0;i<ctvsall1.length;i++){
                //  print(i);
                  if(widget.item!['arabic']=='علوم'){
                    if(areNamesSimilar('Computer Science',courses[i].programTitleBylaw)){
                      copyCtvsalll.add(ctvsalll[i]);
                      copyCtvsall1.add(ctvsall1[i]);
                      copyCourses.add(courses[i]);
                    }
                  }
                  else if(widget.item!['arabic']=='ادارة'){
                    if(areNamesSimilar('إدارة أعمال',courses[i].programTitleBylaw)||areNamesSimilar('المحاسبة والمراجعة',courses[i].programTitleBylaw)||areNamesSimilar('محاسبة',courses[i].programTitleBylaw)){
                      copyCtvsalll.add(ctvsalll[i]);
                      copyCtvsall1.add(ctvsall1[i]);
                      copyCourses.add(courses[i]);
                    }
                  }
                  else if(widget.item!['arabic']!.trim().contains('نظم')){
                    print(i);
                    if(areNamesSimilar('نظم معلومات',courses[i].programTitleBylaw)){
                      copyCtvsalll.add(ctvsalll[i]);
                      copyCtvsall1.add(ctvsall1[i]);
                      copyCourses.add(courses[i]);
                    }
                  }
                  else if(areNamesSimilar(widget.item!['arabic']!,'${ctvsall1[i].courseLecturer}') || areNamesSimilar(widget.item!['english']!,'${ctvsall1[i].courseLecturer}')){
                    copyCtvsalll.add(ctvsalll[i]);
                    copyCtvsall1.add(ctvsall1[i]);
                    copyCourses.add(courses[i]);
                  }
                }
              }
              /* print('//////////ctlll1///////////////');
        ctvsall1.forEach((val){
          print(val.id);
        });
      print('/////////////////////////');
          print(ctvsalll);*/
            });
          }).catchError((e){
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('ctVSAll1Path $e')),
            );
          });
          /* print('//////////ctlll///////////////');
      ctvsalll.forEach((val){
          print(val.id);
      });
      print('/////////////////////////');*/
          //  print(ctvsalll);
        });
      }).catchError((e){
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('ctVSAlllPath $e')),
        );
      });

        /* print('//////////cconnect///////////////');
        courses.forEach((val){
          print(val.id);
        });
      print('/////////////////////////');*/
      });
    }).catchError((e){
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('connectPath $e')),
      );
    });

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
       // toolbarHeight: 150,
        title: Column(
          children: [
            TextFormField(
              controller: searchController,
              onTap: () {
                setState(() {
                  searchCourses = List.from(copyCourses); // Make a new copy
                  searchCtvsall1 = List.from(copyCtvsall1);
                  searchCtvsalll = List.from(copyCtvsalll);
                });
              },
              onChanged: (val) {
                setState(() {
                  searchCourses.clear();  // Clear before adding new results
                  searchCtvsalll.clear();
                  searchCtvsall1.clear();

                  if (val.isNotEmpty) {
                    for (int i = 0; i < copyCourses.length; i++) {
                      bool codeMatch = copyCourses[i].courseCode.toLowerCase().contains(val.toLowerCase());
                      bool nameMatch = copyCourses[i].courseName.toLowerCase().contains(val.toLowerCase());

                      if (codeMatch || nameMatch) {
                        searchCourses.add(copyCourses[i]);
                        searchCtvsalll.add(copyCtvsalll[i]);
                        searchCtvsall1.add(copyCtvsall1[i]);
                      }
                    }
                  }
                });
              },
              decoration: InputDecoration(
                label: const Text('Search with Course Name or Course Code'),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15.0),
                ),
                suffixIcon: IconButton(
                  onPressed: () {
                    setState(() {
                      searchController.clear();
                      searchCourses.clear();
                      searchCtvsalll.clear();
                      searchCtvsall1.clear();
                    });
                  },
                  icon: const Icon(Icons.cancel_outlined),
                ),
              ),
            ),
//////////
         /*   Row(
              children: [
                Text('Filter',style: TextStyle(fontWeight: FontWeight.bold),),
                Expanded(
                  child: dropDownList(
                    iconData: Icons.arrow_drop_down,
                    textController: level,
                    itemList: levelDataEN,
                    hintText: 'Level',
                    onChanged: (val) {
                      level.text = val;
                      filterCourses(); // Apply filtering
                    },
                  ),
                ),

                Expanded(
                  child: dropDownList(
                    iconData: Icons.arrow_drop_down,
                    textController: programTitle,
                    itemList: programTitleDataEN,
                    hintText: 'Program Title & Bylaw',
                    onChanged: (val) {
                      programTitle.text = val;
                      filterCourses(); // Apply filtering
                    },
                  ),
                ),

                Expanded(
                  child: dropDownList(
                    iconData: Icons.arrow_drop_down,
                    textController: academicYear,
                    itemList: academicYearData,
                    hintText: 'Academic Year',
                    onChanged: (val) {
                      academicYear.text = val;
                      filterCourses(); // Apply filtering
                    },
                  ),
                ),

              ],
            ),
*/
            /////////////////
          ],
        ),
      ),
      body: (courses.isEmpty&&ctvsalll.isEmpty&&ctvsall1.isEmpty)?Center(child: CircularProgressIndicator()):LayoutBuilder(
        builder: (context, constraints) {
          int crossAxisCount = constraints.maxWidth > 1500 ? 3 : constraints.maxWidth > 980? 2 : 1;
          return GridView.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 2.1,
            ),
            itemCount: searchCourses.isEmpty?copyCourses.length:searchCourses.length,
            itemBuilder: (context, index) {
              CourseForm course = searchCourses.isEmpty?copyCourses[index]:searchCourses[index];
              Ctvsall1Class ctvsall1class = searchCtvsall1.isEmpty?copyCtvsall1[index]:searchCtvsall1[index];
              CtvsalllClass ctvsalllClass = searchCtvsalll.isEmpty?copyCtvsalll[index]:searchCtvsalll[index];
              return Card(
                margin: EdgeInsets.all(10),
                elevation: 5,
                child: Padding(
                  padding: EdgeInsets.all(15),
                  child: Row(
                    children: [
                      Column(
                       crossAxisAlignment:  CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 420,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  course.programTitleBylaw,
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                IconButton(
                                    onPressed: (){
                                      showDialog(
                                        context: context,
                                        builder: (BuildContext context) {
                                          return AlertDialog(
                                            title: Column(
                                              children: [
                                                Text('${course.programTitleBylaw}',style: TextStyle(fontWeight: FontWeight.bold),),
                                                Text('${course.courseName} (${course.courseCode})'),
                                              ],
                                            ),
                                            content: SizedBox(
                                              height: 200,
                                              child: Column(
                                                children: [
                                                /*  TextButton(
                                                    child: Text('Delete Course'),
                                                    onPressed: () async {
                                                      try {
                                                        print('${course.id}');
                                                        print('${ctvsalllClass.id}');
                                                        print('${ctvsall1class.id}');
                                                        Navigator.of(context).pop;
                                                        await deleteCourse(connectPath, '${course.id}');
                                                        await deleteCTvsAll(ctVSAlllPath, '${ctvsalllClass.id}');
                                                        await deleteCTvsAll1(ctVSAllPath1, '${ctvsall1class.id}');
                                                        // Show confirmation to user
                                                        ScaffoldMessenger.of(context).showSnackBar(
                                                          SnackBar(content: Text('Course deleted successfully!')),
                                                        );

                                                        // Optionally navigate back or refresh UI
                                                        // Navigator.pop(context);
                                                      } catch (e) {
                                                        ScaffoldMessenger.of(context).showSnackBar(
                                                          SnackBar(content: Text('Failed to delete course: $e')),
                                                        );
                                                      }
                                                    },
                                                  ),
                                                  Spacer(),*/
                                                  TextButton(
                                                      onPressed: (){
                                                    c.idctvsall1.value = '${ctvsall1class.id}';
                                                    c.idform.value = '${course.id}';
                                                    c.idctvsall.value = '${ctvsalllClass.id}';
                                                    c.listPage.value = 0;
                                                    c.fullDataBasic.value=true;
                                                    c.insert.value = false;
                                                    c.academicYearController.text = '${course.academicyear}';
                                                    c.programTitleController.text = '${course.programTitleBylaw}';
                                                    c.courseNameController.text = '${course.courseName}';
                                                    c.courseAimsController.text = '${course.courseAims}';
                                                    c.knowledgeAndUnderstandingController.text = '${course.knowledgeAndUnderstanding}';
                                                    c.intellectualSkillsController.text = '${course.intellectualSkills}';
                                                    c.professionalPracticalSkillsController.text = '${course.professionalPracticalSkills}';
                                                    c.generalTransferableSkillsController.text = '${course.generalTransferableSkills}';
                                                    c.courseContentController.text = '${course.courseContent}';
                                                    c.notesController.text = '${course.notes}';
                                                    c.textBooksController.text = '${course.textBooks}';
                                                    c.recommendedBooksController.text = '${course.recommendedBooks}';
                                                    c.periodicalsController.text = '${course.periodicals}';
                                                    c.secondTableController11.text = '${course.secondTableController11}';
                                                    c.secondTableController12.text = '${course.secondTableController12}';
                                                    c.secondTableController13.text = '${course.secondTableController13}';
                                                    c.secondTableController21.text = '${course.secondTableController21}';
                                                    c.secondTableController22.text = '${course.secondTableController22}';
                                                    c.secondTableController23.text = '${course.secondTableController23}';
                                                    c.secondTableController41.text = '${course.secondTableController41}';
                                                    c.secondTableController42.text = '${course.secondTableController42}';
                                                    c.secondTableController43.text = '${course.secondTableController43}';
                                                    c.secondTableController51.text = '${course.secondTableController51}';
                                                    c.secondTableController52.text = '${course.secondTableController52}';
                                                    c.secondTableController53.text = '${course.secondTableController53}';
                                                    c.secondTableController61.text = '${course.secondTableController61}';
                                                    c.secondTableController62.text = '${course.secondTableController62}';
                                                    c.secondTableController63.text = '${course.secondTableController63}';
                                                    c.secondTableController71.text = '${course.secondTableController71}';
                                                    c.secondTableController72.text = '${course.secondTableController72}';
                                                    c.secondTableController73.text = '${course.secondTableController73}';
                                                    c.secondTableController81.text = '${course.secondTableController81}';
                                                    c.secondTableController82.text = '${course.secondTableController82}';


                                                    c.c1.value = '${course.c1}'=='true'?true:false;
                                                    if(c.c1.value==true)c.cheekBox.value++;
                                                    c.c2.value = '${course.c2}'=='true'?true:false;
                                                    if(c.c2.value==true)c.cheekBox.value++;
                                                    c.c3.value = '${course.c3}'=='true'?true:false;
                                                    if(c.c3.value==true)c.cheekBox.value++;
                                                    c.c4.value = '${course.c4}'=='true'?true:false;
                                                    if(c.c4.value==true)c.cheekBox.value++;
                                                    c.c5.value = '${course.c5}'=='true'?true:false;
                                                    if(c.c5.value==true)c.cheekBox.value++;
                                                    c.c6.value = '${course.c6}'=='true'?true:false;
                                                    if(c.c6.value==true)c.cheekBox.value++;
                                                    c.c7.value = '${course.c7}'=='true'?true:false;
                                                    if(c.c7.value==true)c.cheekBox.value++;
                                                    c.c8.value = '${course.c8}'=='true'?true:false;
                                                    if(c.c8.value==true)c.cheekBox.value++;
                                                    c.c9.value = '${course.c9}'=='true'?true:false;
                                                    if(c.c9.value==true)c.cheekBox.value++;

                                                    c.firstTableController11 .text = '${course.firstTableController11}';
                                                    c.firstTableController12 .text = '${course.firstTableController12}';
                                                    c.firstTableController13 .text = '${course.firstTableController13}';
                                                    c.firstTableController14 .text = '${course.firstTableController14}';
                                                    c.firstTableController21 .text = '${course.firstTableController21}';
                                                    c.firstTableController22 .text = '${course.firstTableController22}';
                                                    c.firstTableController23 .text = '${course.firstTableController23}';
                                                    c.firstTableController24 .text = '${course.firstTableController24}';
                                                    c.firstTableController31 .text = '${course.firstTableController31}';
                                                    c.firstTableController32 .text = '${course.firstTableController32}';
                                                    c.firstTableController33 .text = '${course.firstTableController33}';
                                                    c.firstTableController34 .text = '${course.firstTableController34}';
                                                    c.firstTableController41 .text = '${course.firstTableController41}';
                                                    c.firstTableController42 .text = '${course.firstTableController42}';
                                                    c.firstTableController43 .text = '${course.firstTableController43}';
                                                    c.firstTableController44 .text = '${course.firstTableController44}';
                                                    c.firstTableController51 .text = '${course.firstTableController51}';
                                                    c.firstTableController52 .text = '${course.firstTableController52}';
                                                    c.firstTableController53 .text = '${course.firstTableController53}';
                                                    c.firstTableController54 .text = '${course.firstTableController54}';
                                                    c.firstTableController61 .text = '${course.firstTableController61}';
                                                    c.firstTableController62 .text = '${course.firstTableController62}';
                                                    c.firstTableController63 .text = '${course.firstTableController63}';
                                                    c.firstTableController64 .text = '${course.firstTableController64}';
                                                    c.firstTableController71 .text = '${course.firstTableController71}';
                                                    c.firstTableController72 .text = '${course.firstTableController72}';
                                                    c.firstTableController73 .text = '${course.firstTableController73}';
                                                    c.firstTableController74 .text = '${course.firstTableController74}';
                                                    c.firstTableController91 .text = '${course.firstTableController91}';
                                                    c.firstTableController92 .text = '${course.firstTableController92}';
                                                    c.firstTableController93 .text = '${course.firstTableController93}';
                                                    c.firstTableController94 .text = '${course.firstTableController94}';
                                                    c.firstTableController101.text = '${course.firstTableController101}';
                                                    c.firstTableController102.text = '${course.firstTableController102}';
                                                    c.firstTableController103.text = '${course.firstTableController103}';
                                                    c.firstTableController104.text = '${course.firstTableController104}';
                                                    c.firstTableController111.text = '${course.firstTableController111}';
                                                    c.firstTableController112.text = '${course.firstTableController112}';
                                                    c.firstTableController113.text = '${course.firstTableController113}';
                                                    c.firstTableController114.text = '${course.firstTableController114}';
                                                    c.firstTableController121.text = '${course.firstTableController121}';
                                                    c.firstTableController122.text = '${course.firstTableController122}';
                                                    c.firstTableController123.text = '${course.firstTableController123}';
                                                    c.firstTableController124.text = '${course.firstTableController124}';
                                                    c.firstTableController132.text = '${course.firstTableController132}';
                                                    c.firstTableController133.text = '${course.firstTableController133}';
                                                    c.firstTableController134.text = '${course.firstTableController134}';
                                                    c.firstTableController142.text = '${course.firstTableController142}';
                                                    c.firstTableController143.text = '${course.firstTableController143}';
                                                    c.firstTableController144.text = '${course.firstTableController144}';


                                                    if(c.number(course.lab) + c.number(course.tutorial) > 0){
                                                      c.labTableController11.text = '${course.labTableController11}';
                                                      c.labTableController21.text = '${course.labTableController21}';
                                                      c.labTableController31.text = '${course.labTableController31}';
                                                      c.labTableController41.text = '${course.labTableController41}';
                                                      c.labTableController51.text = '${course.labTableController51}';
                                                      c.labTableController61.text = '${course.labTableController61}';
                                                      c.labTableController71.text = '${course.labTableController71}';
                                                      c.labTableController81.text = '${course.labTableController81}';
                                                      c.labTableController91.text = '${course.labTableController91}';
                                                      c.labTableController101.text = '${course.labTableController101}';
                                                      c.labTableController111.text = '${course.labTableController111}';
                                                    }

                                                    c.courseLecturerController.text = '${ctvsall1class.courseLecturer}';



                                                    c.courseTopicsController1.text = '${ctvsalllClass.courseTopicsController1}';
                                                    c.courseTopicsController2.text = '${ctvsalllClass.courseTopicsController2}';
                                                    c.courseTopicsController3.text = '${ctvsalllClass.courseTopicsController3}';
                                                    c.courseTopicsController4.text = '${ctvsalllClass.courseTopicsController4}';
                                                    c.courseTopicsController5.text = '${ctvsalllClass.courseTopicsController5}';
                                                    c.courseTopicsController6.text = '${ctvsalllClass.courseTopicsController6}';
                                                    c.courseTopicsController7.text = '${ctvsalllClass.courseTopicsController7}';
                                                    c.courseTopicsController9.text = '${ctvsalllClass.courseTopicsController9}';
                                                    c.courseTopicsController10.text = '${ctvsalllClass.courseTopicsController10}';
                                                    c.courseTopicsController11.text = '${ctvsalllClass.courseTopicsController11}';
                                                    c.courseTopicsController12.text = '${ctvsalllClass.courseTopicsController12}';


                                                    c.knowledgeController1.text = '${ctvsalllClass.knowledgeController1}';
                                                    c.knowledgeController2.text = '${ctvsalllClass.knowledgeController2}';
                                                    c.knowledgeController3.text = '${ctvsalllClass.knowledgeController3}';
                                                    c.knowledgeController4.text = '${ctvsalllClass.knowledgeController4}';
                                                    c.knowledgeController5.text = '${ctvsalllClass.knowledgeController5}';
                                                    c.knowledgeController6.text = '${ctvsalllClass.knowledgeController6}';
                                                    c.knowledgeController7.text = '${ctvsalllClass.knowledgeController7}';
                                                    c.knowledgeController9.text = '${ctvsalllClass.knowledgeController9}';
                                                    c.knowledgeController10.text = '${ctvsalllClass.knowledgeController10}';
                                                    c.knowledgeController11.text = '${ctvsalllClass.knowledgeController11}';
                                                    c.knowledgeController12.text = '${ctvsalllClass.knowledgeController12}';

                                                    c.intellectualController1.text = '${ctvsalllClass.intellectualController1}';
                                                    c.intellectualController2.text = '${ctvsalllClass.intellectualController2}';
                                                    c.intellectualController3.text = '${ctvsalllClass.intellectualController3}';
                                                    c.intellectualController4.text = '${ctvsalllClass.intellectualController4}';
                                                    c.intellectualController5.text = '${ctvsalllClass.intellectualController5}';
                                                    c.intellectualController6.text = '${ctvsalllClass.intellectualController6}';
                                                    c.intellectualController7.text = '${ctvsalllClass.intellectualController7}';
                                                    c.intellectualController9.text = '${ctvsalllClass.intellectualController9}';
                                                    c.intellectualController10.text = '${ctvsalllClass.intellectualController10}';
                                                    c.intellectualController11.text = '${ctvsalllClass.intellectualController11}';
                                                    c.intellectualController12.text = '${ctvsalllClass.intellectualController12}';

                                                    c.professionalController1.text = '${ctvsalllClass.professionalController1}';
                                                    c.professionalController2.text = '${ctvsalllClass.professionalController2}';
                                                    c.professionalController3.text = '${ctvsalllClass.professionalController3}';
                                                    c.professionalController4.text = '${ctvsalllClass.professionalController4}';
                                                    c.professionalController5.text = '${ctvsalllClass.professionalController5}';
                                                    c.professionalController6.text = '${ctvsalllClass.professionalController6}';
                                                    c.professionalController7.text = '${ctvsalllClass.professionalController7}';
                                                    c.professionalController9.text = '${ctvsalllClass.professionalController9}';
                                                    c.professionalController10.text = '${ctvsalllClass.professionalController10}';
                                                    c.professionalController11.text = '${ctvsalllClass.professionalController11}';
                                                    c.professionalController12.text = '${ctvsalllClass.professionalController12}';


                                                    c.generalController1.text = '${ctvsalllClass.generalController1}';
                                                    c.generalController2.text = '${ctvsalllClass.generalController2}';
                                                    c.generalController3.text = '${ctvsalllClass.generalController3}';
                                                    c.generalController4.text = '${ctvsalllClass.generalController4}';
                                                    c.generalController5.text = '${ctvsalllClass.generalController5}';
                                                    c.generalController6.text = '${ctvsalllClass.generalController6}';
                                                    c.generalController7.text = '${ctvsalllClass.generalController7}';
                                                    c.generalController9.text = '${ctvsalllClass.generalController9}';
                                                    c.generalController10.text = '${ctvsalllClass.generalController10}';
                                                    c.generalController11.text = '${ctvsalllClass.generalController11}';
                                                    c.generalController12.text = '${ctvsalllClass.generalController12}';

                                                    c.direct1.value = '${ctvsalllClass.direct1}'=='true'?true:false;
                                                    c.direct2.value = '${ctvsalllClass.direct2}'=='true'?true:false;
                                                    c.direct3.value = '${ctvsalllClass.direct3}'=='true'?true:false;
                                                    c.direct4.value = '${ctvsalllClass.direct4}'=='true'?true:false;
                                                    c.direct5.value = '${ctvsalllClass.direct5}'=='true'?true:false;
                                                    c.direct6.value = '${ctvsalllClass.direct6}'=='true'?true:false;
                                                    c.direct7.value = '${ctvsalllClass.direct7}'=='true'?true:false;
                                                    c.direct9.value = '${ctvsalllClass.direct9}'=='true'?true:false;
                                                    c.direct10.value = '${ctvsalllClass.direct10}'=='true'?true:false;
                                                    c.direct11.value = '${ctvsalllClass.direct11}'=='true'?true:false;
                                                    c.direct12.value = '${ctvsalllClass.direct12}'=='true'?true:false;


                                                    c.active1.value = '${ctvsalllClass.active1}'=='true'?true:false;
                                                    c.active2.value = '${ctvsalllClass.active2}'=='true'?true:false;
                                                    c.active3.value = '${ctvsalllClass.active3}'=='true'?true:false;
                                                    c.active4.value = '${ctvsalllClass.active4}'=='true'?true:false;
                                                    c.active5.value = '${ctvsalllClass.active5}'=='true'?true:false;
                                                    c.active6.value = '${ctvsalllClass.active6}'=='true'?true:false;
                                                    c.active7.value = '${ctvsalllClass.active7}'=='true'?true:false;
                                                    c.active9.value = '${ctvsalllClass.active9}'=='true'?true:false;
                                                    c.active10.value = '${ctvsalllClass.active10}'=='true'?true:false;
                                                    c.active11.value = '${ctvsalllClass.active11}'=='true'?true:false;
                                                    c.active12.value = '${ctvsalllClass.active12}'=='true'?true:false;


                                                    c.brainstorming1.value = '${ctvsalllClass.brainstorming1}'=='true'?true:false;
                                                    c.brainstorming2.value = '${ctvsalllClass.brainstorming2}'=='true'?true:false;
                                                    c.brainstorming3.value = '${ctvsalllClass.brainstorming3}'=='true'?true:false;
                                                    c.brainstorming4.value = '${ctvsalllClass.brainstorming4}'=='true'?true:false;
                                                    c.brainstorming5.value = '${ctvsalllClass.brainstorming5}'=='true'?true:false;
                                                    c.brainstorming6.value = '${ctvsalllClass.brainstorming6}'=='true'?true:false;
                                                    c.brainstorming7.value = '${ctvsalllClass.brainstorming7}'=='true'?true:false;
                                                    c.brainstorming9.value = '${ctvsalllClass.brainstorming9}'=='true'?true:false;
                                                    c.brainstorming10.value = '${ctvsalllClass.brainstorming10}'=='true'?true:false;
                                                    c.brainstorming11.value = '${ctvsalllClass.brainstorming11}'=='true'?true:false;
                                                    c.brainstorming12.value = '${ctvsalllClass.brainstorming12}'=='true'?true:false;

                                                    c.distance1.value = '${ctvsalllClass.distance1}'=='true'?true:false;
                                                    c.distance2.value = '${ctvsalllClass.distance2}'=='true'?true:false;
                                                    c.distance3.value = '${ctvsalllClass.distance3}'=='true'?true:false;
                                                    c.distance4.value = '${ctvsalllClass.distance4}'=='true'?true:false;
                                                    c.distance5.value = '${ctvsalllClass.distance5}'=='true'?true:false;
                                                    c.distance6.value = '${ctvsalllClass.distance6}'=='true'?true:false;
                                                    c.distance7.value = '${ctvsalllClass.distance7}'=='true'?true:false;
                                                    c.distance9.value = '${ctvsalllClass.distance9}'=='true'?true:false;
                                                    c.distance10.value = '${ctvsalllClass.distance10}'=='true'?true:false;
                                                    c.distance11.value = '${ctvsalllClass.distance11}'=='true'?true:false;
                                                    c.distance12.value = '${ctvsalllClass.distance12}'=='true'?true:false;


                                                    c.problem1.value = '${ctvsall1class.problem1}'=='true'?true:false;
                                                    c.problem2.value = '${ctvsall1class.problem2}'=='true'?true:false;
                                                    c.problem3.value = '${ctvsall1class.problem3}'=='true'?true:false;
                                                    c.problem4.value = '${ctvsall1class.problem4}'=='true'?true:false;
                                                    c.problem5.value = '${ctvsall1class.problem5}'=='true'?true:false;
                                                    c.problem6.value = '${ctvsall1class.problem6}'=='true'?true:false;
                                                    c.problem7.value = '${ctvsall1class.problem7}'=='true'?true:false;
                                                    c.problem9.value = '${ctvsall1class.problem9}'=='true'?true:false;
                                                    c.problem10.value = '${ctvsall1class.problem10}'=='true'?true:false;
                                                    c.problem11.value = '${ctvsall1class.problem11}'=='true'?true:false;
                                                    c.problem12.value = '${ctvsall1class.problem12}'=='true'?true:false;

                                                    c.critical1.value = '${ctvsall1class.critical1}'=='true'?true:false;
                                                    c.critical2.value = '${ctvsall1class.critical2}'=='true'?true:false;
                                                    c.critical3.value = '${ctvsall1class.critical3}'=='true'?true:false;
                                                    c.critical4.value = '${ctvsall1class.critical4}'=='true'?true:false;
                                                    c.critical5.value = '${ctvsall1class.critical5}'=='true'?true:false;
                                                    c.critical6.value = '${ctvsall1class.critical6}'=='true'?true:false;
                                                    c.critical7.value = '${ctvsall1class.critical7}'=='true'?true:false;
                                                    c.critical9.value = '${ctvsall1class.critical9}'=='true'?true:false;
                                                    c.critical10.value = '${ctvsall1class.critical10}'=='true'?true:false;
                                                    c.critical11.value = '${ctvsall1class.critical11}'=='true'?true:false;
                                                    c.critical12.value = '${ctvsall1class.critical12}'=='true'?true:false;


                                                    c.collaborative1.value = '${ctvsall1class.collaborative1}'=='true'?true:false;
                                                    c.collaborative2.value = '${ctvsall1class.collaborative2}'=='true'?true:false;
                                                    c.collaborative3.value = '${ctvsall1class.collaborative3}'=='true'?true:false;
                                                    c.collaborative4.value = '${ctvsall1class.collaborative4}'=='true'?true:false;
                                                    c.collaborative5.value = '${ctvsall1class.collaborative5}'=='true'?true:false;
                                                    c.collaborative6.value = '${ctvsall1class.collaborative6}'=='true'?true:false;
                                                    c.collaborative7.value = '${ctvsall1class.collaborative7}'=='true'?true:false;
                                                    c.collaborative9.value = '${ctvsall1class.collaborative9}'=='true'?true:false;
                                                    c.collaborative10.value = '${ctvsall1class.collaborative10}'=='true'?true:false;
                                                    c.collaborative11.value = '${ctvsall1class.collaborative11}'=='true'?true:false;
                                                    c.collaborative12.value = '${ctvsall1class.collaborative12}'=='true'?true:false;


                                                    c.self1.value = '${ctvsall1class.self1}'=='true'?true:false;
                                                    c.self2.value = '${ctvsall1class.self2}'=='true'?true:false;
                                                    c.self3.value = '${ctvsall1class.self3}'=='true'?true:false;
                                                    c.self4.value = '${ctvsall1class.self4}'=='true'?true:false;
                                                    c.self5.value = '${ctvsall1class.self5}'=='true'?true:false;
                                                    c.self6.value = '${ctvsall1class.self6}'=='true'?true:false;
                                                    c.self7.value = '${ctvsall1class.self7}'=='true'?true:false;
                                                    c.self9.value = '${ctvsall1class.self9}'=='true'?true:false;
                                                    c.self10.value = '${ctvsall1class.self10}'=='true'?true:false;
                                                    c.self11.value = '${ctvsall1class.self11}'=='true'?true:false;
                                                    c.self12.value = '${ctvsall1class.self12}'=='true'?true:false;


                                                    c.project1.value = '${ctvsall1class.project1}'=='true'?true:false;
                                                    c.project2.value = '${ctvsall1class.project2}'=='true'?true:false;
                                                    c.project3.value = '${ctvsall1class.project3}'=='true'?true:false;
                                                    c.project4.value = '${ctvsall1class.project4}'=='true'?true:false;
                                                    c.project5.value = '${ctvsall1class.project5}'=='true'?true:false;
                                                    c.project6.value = '${ctvsall1class.project6}'=='true'?true:false;
                                                    c.project7.value = '${ctvsall1class.project7}'=='true'?true:false;
                                                    c.project9.value = '${ctvsall1class.project9}'=='true'?true:false;
                                                    c.project10.value = '${ctvsall1class.project10}'=='true'?true:false;
                                                    c.project11.value = '${ctvsall1class.project11}'=='true'?true:false;
                                                    c.project12.value = '${ctvsall1class.project12}'=='true'?true:false;


                                                    c.assignments1.value = '${ctvsall1class.assignments1}'=='true'?true:false;
                                                    c.assignments2.value = '${ctvsall1class.assignments2}'=='true'?true:false;
                                                    c.assignments3.value = '${ctvsall1class.assignments3}'=='true'?true:false;
                                                    c.assignments4.value = '${ctvsall1class.assignments4}'=='true'?true:false;
                                                    c.assignments5.value = '${ctvsall1class.assignments5}'=='true'?true:false;
                                                    c.assignments6.value = '${ctvsall1class.assignments6}'=='true'?true:false;
                                                    c.assignments7.value = '${ctvsall1class.assignments7}'=='true'?true:false;
                                                    c.assignments9.value = '${ctvsall1class.assignments9}'=='true'?true:false;
                                                    c.assignments10.value = '${ctvsall1class.assignments10}'=='true'?true:false;
                                                    c.assignments11.value = '${ctvsall1class.assignments11}'=='true'?true:false;
                                                    c.assignments12.value = '${ctvsall1class.assignments12}'=='true'?true:false;

                                                    c.quizzes1.value = '${ctvsall1class.quizzes1}'=='true'?true:false;
                                                    c.quizzes2.value = '${ctvsall1class.quizzes2}'=='true'?true:false;
                                                    c.quizzes3.value = '${ctvsall1class.quizzes3}'=='true'?true:false;
                                                    c.quizzes4.value = '${ctvsall1class.quizzes4}'=='true'?true:false;
                                                    c.quizzes5.value = '${ctvsall1class.quizzes5}'=='true'?true:false;
                                                    c.quizzes6.value = '${ctvsall1class.quizzes6}'=='true'?true:false;
                                                    c.quizzes7.value = '${ctvsall1class.quizzes7}'=='true'?true:false;
                                                    c.quizzes9.value = '${ctvsall1class.quizzes9}'=='true'?true:false;
                                                    c.quizzes10.value = '${ctvsall1class.quizzes10}'=='true'?true:false;
                                                    c.quizzes11.value = '${ctvsall1class.quizzes11}'=='true'?true:false;
                                                    c.quizzes12.value = '${ctvsall1class.quizzes12}'=='true'?true:false;

                                                    c.lab1.value = '${ctvsall1class.lab1}'=='true'?true:false;
                                                    c.lab2.value = '${ctvsall1class.lab2}'=='true'?true:false;
                                                    c.lab3.value = '${ctvsall1class.lab3}'=='true'?true:false;
                                                    c.lab4.value = '${ctvsall1class.lab4}'=='true'?true:false;
                                                    c.lab5.value = '${ctvsall1class.lab5}'=='true'?true:false;
                                                    c.lab6.value = '${ctvsall1class.lab6}'=='true'?true:false;
                                                    c.lab7.value = '${ctvsall1class.lab7}'=='true'?true:false;
                                                    c.lab9.value = '${ctvsall1class.lab9}'=='true'?true:false;
                                                    c.lab10.value = '${ctvsall1class.lab10}'=='true'?true:false;
                                                    c.lab11.value = '${ctvsall1class.lab11}'=='true'?true:false;
                                                    c.lab12.value = '${ctvsall1class.lab12}'=='true'?true:false;

                                                    c.midterm1.value = '${ctvsall1class.midterm1}'=='true'?true:false;
                                                    c.midterm2.value = '${ctvsall1class.midterm2}'=='true'?true:false;
                                                    c.midterm3.value = '${ctvsall1class.midterm3}'=='true'?true:false;
                                                    c.midterm4.value = '${ctvsall1class.midterm4}'=='true'?true:false;
                                                    c.midterm5.value = '${ctvsall1class.midterm5}'=='true'?true:false;
                                                    c.midterm6.value = '${ctvsall1class.midterm6}'=='true'?true:false;
                                                    c.midterm7.value = '${ctvsall1class.midterm7}'=='true'?true:false;
                                                    c.midterm9.value = '${ctvsall1class.midterm9}'=='true'?true:false;
                                                    c.midterm10.value = '${ctvsall1class.midterm10}'=='true'?true:false;
                                                    c.midterm11.value = '${ctvsall1class.midterm11}'=='true'?true:false;
                                                    c.midterm12.value = '${ctvsall1class.midterm12}'=='true'?true:false;


                                                    c.finalExam1.value = '${ctvsall1class.finalExam1}'=='true'?true:false;
                                                    c.finalExam2.value = '${ctvsall1class.finalExam2}'=='true'?true:false;
                                                    c.finalExam3.value = '${ctvsall1class.finalExam3}'=='true'?true:false;
                                                    c.finalExam4.value = '${ctvsall1class.finalExam4}'=='true'?true:false;
                                                    c.finalExam5.value = '${ctvsall1class.finalExam5}'=='true'?true:false;
                                                    c.finalExam6.value = '${ctvsall1class.finalExam6}'=='true'?true:false;
                                                    c.finalExam7.value = '${ctvsall1class.finalExam7}'=='true'?true:false;
                                                    c.finalExam9.value = '${ctvsall1class.finalExam9}'=='true'?true:false;
                                                    c.finalExam10.value = '${ctvsall1class.finalExam10}'=='true'?true:false;
                                                    c.finalExam11.value = '${ctvsall1class.finalExam11}'=='true'?true:false;
                                                    c.finalExam12.value = '${ctvsall1class.finalExam12}'=='true'?true:false;


                                                    c.courseCode.value = '${course.courseCode}';
                                                    c.semester.value = '${course.semester}';
                                                    c.level.value = '${course.level}';
                                                    c.noofcredits.value = '${course.noofcredits}';
                                                    c.lecture.value = '${course.lecture}';
                                                    c.tutorial.value = '${course.tutorial}';
                                                    c.course_type.value = '${course.course_type}';
                                                    c.prerequisite_code.value = '${course.prerequisite_code}';
                                                    c.prerequisite_name.value = '${course.prerequisite_name}';
                                                    c.education_system.value = '${course.education_system}';
                                                    c.lab.value = '${course.lab}';
                                                    c.dept_offering_the_course.value = '${course.dept_offering_the_course}';
                                                    c.director.value = '${course.director}';
                                                    Navigator.of(context).pop();
                                                  },
                                                      child: Text('Edit on Course')),
                                                  Spacer(),
                                                  TextButton(onPressed: (){
                                                    try{
                                                      createDocumentEN(course,ctvsalllClass,ctvsall1class);
                                                    }
                                                    catch(e){
                                                      ScaffoldMessenger.of(context).showSnackBar(
                                                        SnackBar(content: Text('$e')),
                                                      );
                                                    }
                                                    Navigator.of(context).pop();
                                                  }, child: Text('Print in English')),
                                                  Spacer(),
                                                  TextButton(onPressed: (){
                                                    try{
                                                      createDocumentAR(course,ctvsalllClass,ctvsall1class);
                                                    }
                                                    catch(e){
                                                      ScaffoldMessenger.of(context).showSnackBar(
                                                        SnackBar(content: Text('$e')),
                                                      );
                                                    }
                                                    Navigator.of(context).pop();
                                                  }, child: Text('طباعة بالعربية')),
                                                  Spacer(),
                                                  TextButton(onPressed: (){
                                                    try{
                                                      generateSimpleDocEN(course,ctvsalllClass,ctvsall1class);
                                                     // generateWordDocument("Hello, World!", "This is a test Word document generated from Flutter Web!");
                                                      //    createWordDocument(courseForm: course,ctvsalll: ctvsalllClass,ctvsall1: ctvsall1class);
                                                    }
                                                    catch(e){
                                                      ScaffoldMessenger.of(context).showSnackBar(
                                                        SnackBar(content: Text('$e')),
                                                      );
                                                      print(e);
                                                    }
                                                    Navigator.of(context).pop();
                                                  }, child: Text('Word English')),
                                                  Spacer(),
                                                  TextButton(onPressed: (){
                                                    try{
                                                      generateSimpleDocAR(course,ctvsalllClass,ctvsall1class);
                                                      // generateWordDocument("Hello, World!", "This is a test Word document generated from Flutter Web!");
                                                      //    createWordDocument(courseForm: course,ctvsalll: ctvsalllClass,ctvsall1: ctvsall1class);
                                                    }
                                                    catch(e){
                                                      ScaffoldMessenger.of(context).showSnackBar(
                                                        SnackBar(content: Text('$e')),
                                                      );
                                                      print(e);
                                                    }
                                                    Navigator.of(context).pop();
                                                  }, child: Text('ورد عربي')),
                                                ],
                                              ),
                                            ),
                                          );
                                        },
                                      );
                                    },
                                    icon: Icon(Icons.list)
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 5),
                          _buildRow(ENorAR(course.programTitleBylaw)?'Course Name':'إسم المقرر', course.courseName),
                          _buildRow(ENorAR(course.programTitleBylaw)?'Course Code':'كود المقرر', course.courseCode),
                          _buildRow(ENorAR(course.programTitleBylaw)?'Academic Year':'العام الدراسى', course.academicyear),
                          _buildRow(ENorAR(course.programTitleBylaw)?'Dept. offering the course':'القسم المسئول عن المقرر', course.dept_offering_the_course),
                          _buildRow(ENorAR(course.programTitleBylaw)?'Level':'الفرقة', course.level),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildRow(String label, String? value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: ENorAR(label)?Row(
        children: [
          Text(
            '$label: ',
            textDirection: ENorAR(label)? TextDirection.ltr : TextDirection.rtl,
            style: TextStyle(
              fontWeight: FontWeight.w600,
            ),
          ),
          Text(value ?? 'N/A'),
        ],
      ):
      Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Text(value ?? 'N/A'),
          Text(
            '$label: ',
            textDirection: ENorAR(label)? TextDirection.ltr : TextDirection.rtl,
            style: TextStyle(
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

bool ENorAR(String s){
  if ((s.codeUnitAt(0) >= 'a'.codeUnitAt(0) && s.codeUnitAt(0) <= 'z'.codeUnitAt(0)) ||
      (s.codeUnitAt(0) >= 'A'.codeUnitAt(0) && s.codeUnitAt(0) <= 'Z'.codeUnitAt(0))) {
    return true;
  }
return false;
}


bool areNamesSimilar(String name1, String name2) {
  // Convert to lowercase and split into words
  List<String> tokens1 = name1.toLowerCase().split(RegExp(r'\s+'));
  List<String> tokens2 = name2.toLowerCase().split(RegExp(r'\s+'));

  // Convert to sets for easier comparison
  Set<String> set1 = tokens1.toSet();
  Set<String> set2 = tokens2.toSet();

  // Find common words
  int commonWords = set1.intersection(set2).length;
  int totalWords = set1.union(set2).length;

  // Similarity ratio
  double similarity = commonWords / totalWords;

  return similarity >= 0.3; // Adjust threshold as needed
}

String getArabicLevel(String englishLevel) {
  switch (englishLevel) {
    case 'First':
      return 'الأولي';
    case 'Second':
      return 'الثانية';
    case 'Third':
      return 'الثالثة';
    case 'Fourth':
      return 'الرابعة';
    default:
      return '';
  }
}