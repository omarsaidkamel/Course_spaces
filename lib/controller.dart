
import 'package:flutter/cupertino.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

import 'basic_information_model.dart';

class Controller extends GetxController{
  //Basic information
  TextEditingController programTitleController = TextEditingController();
  TextEditingController courseNameController = TextEditingController();
  TextEditingController academicYearController = TextEditingController();
  TextEditingController course_description_accreditation_body_Controller = TextEditingController();
  TextEditingController course_description_approval_date_Controller = TextEditingController();
  /*TextEditingController courseCodeController = TextEditingController();
  TextEditingController termController = TextEditingController();
  TextEditingController levelController = TextEditingController();
  TextEditingController bylawController = TextEditingController();
  TextEditingController noOfCreditsController = TextEditingController();
  TextEditingController lecturesController = TextEditingController();
  TextEditingController tutorialController = TextEditingController();
  TextEditingController practicalController = TextEditingController();*/

  //Course Aim
  TextEditingController courseAimsController = TextEditingController();

  //courseILOSWidget
  TextEditingController knowledgeAndUnderstandingController = TextEditingController();
  TextEditingController intellectualSkillsController = TextEditingController();
  TextEditingController professionalPracticalSkillsController = TextEditingController();
  TextEditingController generalTransferableSkillsController = TextEditingController();

  //courseContentWidget
  TextEditingController courseContentController = TextEditingController();

  //textBooksAndReferencesData
  TextEditingController notesController = TextEditingController();
  TextEditingController textBooksController = TextEditingController();
  TextEditingController recommendedBooksController = TextEditingController();
  TextEditingController periodicalsController = TextEditingController();

  //AssessmntTable
  TextEditingController secondTableController11 =TextEditingController();
  TextEditingController secondTableController12 =TextEditingController();
  TextEditingController secondTableController13 =TextEditingController();
  TextEditingController secondTableController21 =TextEditingController();
  TextEditingController secondTableController22 =TextEditingController();
  TextEditingController secondTableController23 =TextEditingController();
  TextEditingController secondTableController41 =TextEditingController();
  TextEditingController secondTableController42 =TextEditingController();
  TextEditingController secondTableController43 =TextEditingController();
  TextEditingController secondTableController51 =TextEditingController();
  TextEditingController secondTableController52 =TextEditingController();
  TextEditingController secondTableController53 =TextEditingController();
  TextEditingController secondTableController61 =TextEditingController();
  TextEditingController secondTableController62 =TextEditingController();
  TextEditingController secondTableController63 =TextEditingController();
  TextEditingController secondTableController71 =TextEditingController();
  TextEditingController secondTableController72 =TextEditingController();
  TextEditingController secondTableController73 =TextEditingController();
  TextEditingController secondTableController81 =TextEditingController();
  TextEditingController secondTableController82 =TextEditingController();
 // TextEditingController secondTableController83 =TextEditingController();

  //TeachingStrategiesTable
  RxBool c1=false.obs,c2=false.obs,c3=false.obs,c4=false.obs,c5=false.obs,c6=false.obs,c7=false.obs,c8=false.obs,c9=false.obs;

  //CourseTopicsTable
  TextEditingController firstTableController11 =TextEditingController();

  TextEditingController firstTableController12 =TextEditingController();

  TextEditingController firstTableController13 =TextEditingController();

  TextEditingController firstTableController14 =TextEditingController();

  TextEditingController firstTableController21 =TextEditingController();

  TextEditingController firstTableController22 =TextEditingController();

  TextEditingController firstTableController23 =TextEditingController();

  TextEditingController firstTableController24 =TextEditingController();

  TextEditingController firstTableController31 =TextEditingController();

  TextEditingController firstTableController32 =TextEditingController();

  TextEditingController firstTableController33 =TextEditingController();

  TextEditingController firstTableController34 =TextEditingController();

  TextEditingController firstTableController41 =TextEditingController();

  TextEditingController firstTableController42 =TextEditingController();

  TextEditingController firstTableController43 =TextEditingController();

  TextEditingController firstTableController44 =TextEditingController();

  TextEditingController firstTableController51 =TextEditingController();

  TextEditingController firstTableController52 =TextEditingController();

  TextEditingController firstTableController53 =TextEditingController();

  TextEditingController firstTableController54 =TextEditingController();

  TextEditingController firstTableController61 =TextEditingController();

  TextEditingController firstTableController62 =TextEditingController();

  TextEditingController firstTableController63 =TextEditingController();

  TextEditingController firstTableController64 =TextEditingController();

  TextEditingController firstTableController71 =TextEditingController();

  TextEditingController firstTableController72 =TextEditingController();

  TextEditingController firstTableController73 =TextEditingController();

  TextEditingController firstTableController74 =TextEditingController();

  TextEditingController firstTableController91 =TextEditingController();

  TextEditingController firstTableController92 =TextEditingController();

  TextEditingController firstTableController93 =TextEditingController();

  TextEditingController firstTableController94 =TextEditingController();

  TextEditingController firstTableController101 =TextEditingController();

  TextEditingController firstTableController102 =TextEditingController();

  TextEditingController firstTableController103 =TextEditingController();

  TextEditingController firstTableController104 =TextEditingController();

  TextEditingController firstTableController111 =TextEditingController();

  TextEditingController firstTableController112 =TextEditingController();

  TextEditingController firstTableController113 =TextEditingController();

  TextEditingController firstTableController114 =TextEditingController();

  TextEditingController firstTableController121 =TextEditingController();

  TextEditingController firstTableController122 =TextEditingController();

  TextEditingController firstTableController123 =TextEditingController();

  TextEditingController firstTableController124 =TextEditingController();

  TextEditingController firstTableController132 =TextEditingController();

  TextEditingController firstTableController133 =TextEditingController();

  TextEditingController firstTableController134 =TextEditingController();

  TextEditingController firstTableController142 =TextEditingController();

  TextEditingController firstTableController143 =TextEditingController();

  TextEditingController firstTableController144 =TextEditingController();

  //Lab text
  TextEditingController labTableController11 =TextEditingController();
  TextEditingController labTableController21 =TextEditingController();
  TextEditingController labTableController31 =TextEditingController();
  TextEditingController labTableController41 =TextEditingController();
  TextEditingController labTableController51 =TextEditingController();
  TextEditingController labTableController61 =TextEditingController();
  TextEditingController labTableController71 =TextEditingController();
  TextEditingController labTableController81 =TextEditingController();
  TextEditingController labTableController91 =TextEditingController();
  TextEditingController labTableController101 =TextEditingController();
  TextEditingController labTableController111 =TextEditingController();

  //Course Lecturer
  TextEditingController courseLecturerController =TextEditingController();

  //last Table

  TextEditingController courseTopicsController1 =TextEditingController();
  TextEditingController courseTopicsController2 =TextEditingController();
  TextEditingController courseTopicsController3 =TextEditingController();
  TextEditingController courseTopicsController4 =TextEditingController();
  TextEditingController courseTopicsController5 =TextEditingController();
  TextEditingController courseTopicsController6 =TextEditingController();
  TextEditingController courseTopicsController7 =TextEditingController();
  TextEditingController courseTopicsController9 =TextEditingController();
  TextEditingController courseTopicsController10 =TextEditingController();
  TextEditingController courseTopicsController11 =TextEditingController();
  TextEditingController courseTopicsController12 =TextEditingController();


  TextEditingController knowledgeController1 =TextEditingController();
  TextEditingController knowledgeController2 =TextEditingController();
  TextEditingController knowledgeController3 =TextEditingController();
  TextEditingController knowledgeController4 =TextEditingController();
  TextEditingController knowledgeController5 =TextEditingController();
  TextEditingController knowledgeController6 =TextEditingController();
  TextEditingController knowledgeController7 =TextEditingController();
  TextEditingController knowledgeController9 =TextEditingController();
  TextEditingController knowledgeController10 =TextEditingController();
  TextEditingController knowledgeController11 =TextEditingController();
  TextEditingController knowledgeController12 =TextEditingController();

  TextEditingController intellectualController1 =TextEditingController();
  TextEditingController intellectualController2 =TextEditingController();
  TextEditingController intellectualController3 =TextEditingController();
  TextEditingController intellectualController4 =TextEditingController();
  TextEditingController intellectualController5 =TextEditingController();
  TextEditingController intellectualController6 =TextEditingController();
  TextEditingController intellectualController7 =TextEditingController();
  TextEditingController intellectualController9 =TextEditingController();
  TextEditingController intellectualController10 =TextEditingController();
  TextEditingController intellectualController11 =TextEditingController();
  TextEditingController intellectualController12 =TextEditingController();

  TextEditingController professionalController1 =TextEditingController();
  TextEditingController professionalController2 =TextEditingController();
  TextEditingController professionalController3 =TextEditingController();
  TextEditingController professionalController4 =TextEditingController();
  TextEditingController professionalController5 =TextEditingController();
  TextEditingController professionalController6 =TextEditingController();
  TextEditingController professionalController7 =TextEditingController();
  TextEditingController professionalController9 =TextEditingController();
  TextEditingController professionalController10 =TextEditingController();
  TextEditingController professionalController11 =TextEditingController();
  TextEditingController professionalController12 =TextEditingController();

  TextEditingController generalController1 =TextEditingController();
  TextEditingController generalController2 =TextEditingController();
  TextEditingController generalController3 =TextEditingController();
  TextEditingController generalController4 =TextEditingController();
  TextEditingController generalController5 =TextEditingController();
  TextEditingController generalController6 =TextEditingController();
  TextEditingController generalController7 =TextEditingController();
  TextEditingController generalController9 =TextEditingController();
  TextEditingController generalController10 =TextEditingController();
  TextEditingController generalController11 =TextEditingController();
  TextEditingController generalController12 =TextEditingController();

  RxBool direct1=false.obs;
  RxBool direct2=false.obs;
  RxBool direct3=false.obs;
  RxBool direct4=false.obs;
  RxBool direct5=false.obs;
  RxBool direct6=false.obs;
  RxBool direct7=false.obs;
  RxBool direct9=false.obs;
  RxBool direct10=false.obs;
  RxBool direct11=false.obs;
  RxBool direct12=false.obs;

  RxBool active1=false.obs;
  RxBool active2=false.obs;
  RxBool active3=false.obs;
  RxBool active4=false.obs;
  RxBool active5=false.obs;
  RxBool active6=false.obs;
  RxBool active7=false.obs;
  RxBool active9=false.obs;
  RxBool active10=false.obs;
  RxBool active11=false.obs;
  RxBool active12=false.obs;

  RxBool brainstorming1=false.obs;
  RxBool brainstorming2=false.obs;
  RxBool brainstorming3=false.obs;
  RxBool brainstorming4=false.obs;
  RxBool brainstorming5=false.obs;
  RxBool brainstorming6=false.obs;
  RxBool brainstorming7=false.obs;
  RxBool brainstorming9=false.obs;
  RxBool brainstorming10=false.obs;
  RxBool brainstorming11=false.obs;
  RxBool brainstorming12=false.obs;

  RxBool distance1=false.obs;
  RxBool distance2=false.obs;
  RxBool distance3=false.obs;
  RxBool distance4=false.obs;
  RxBool distance5=false.obs;
  RxBool distance6=false.obs;
  RxBool distance7=false.obs;
  RxBool distance9=false.obs;
  RxBool distance10=false.obs;
  RxBool distance11=false.obs;
  RxBool distance12=false.obs;

  RxBool problem1=false.obs;
  RxBool problem2=false.obs;
  RxBool problem3=false.obs;
  RxBool problem4=false.obs;
  RxBool problem5=false.obs;
  RxBool problem6=false.obs;
  RxBool problem7=false.obs;
  RxBool problem9=false.obs;
  RxBool problem10=false.obs;
  RxBool problem11=false.obs;
  RxBool problem12=false.obs;


  RxBool critical1=false.obs;
  RxBool critical2=false.obs;
  RxBool critical3=false.obs;
  RxBool critical4=false.obs;
  RxBool critical5=false.obs;
  RxBool critical6=false.obs;
  RxBool critical7=false.obs;
  RxBool critical9=false.obs;
  RxBool critical10=false.obs;
  RxBool critical11=false.obs;
  RxBool critical12=false.obs;

  RxBool collaborative1=false.obs;
  RxBool collaborative2=false.obs;
  RxBool collaborative3=false.obs;
  RxBool collaborative4=false.obs;
  RxBool collaborative5=false.obs;
  RxBool collaborative6=false.obs;
  RxBool collaborative7=false.obs;
  RxBool collaborative9=false.obs;
  RxBool collaborative10=false.obs;
  RxBool collaborative11=false.obs;
  RxBool collaborative12=false.obs;

  RxBool self1=false.obs;
  RxBool self2=false.obs;
  RxBool self3=false.obs;
  RxBool self4=false.obs;
  RxBool self5=false.obs;
  RxBool self6=false.obs;
  RxBool self7=false.obs;
  RxBool self9=false.obs;
  RxBool self10=false.obs;
  RxBool self11=false.obs;
  RxBool self12=false.obs;

  RxBool project1=false.obs;
  RxBool project2=false.obs;
  RxBool project3=false.obs;
  RxBool project4=false.obs;
  RxBool project5=false.obs;
  RxBool project6=false.obs;
  RxBool project7=false.obs;
  RxBool project9=false.obs;
  RxBool project10=false.obs;
  RxBool project11=false.obs;
  RxBool project12=false.obs;

////////////////////////////////

  RxBool assignments1=false.obs;
  RxBool assignments2=false.obs;
  RxBool assignments3=false.obs;
  RxBool assignments4=false.obs;
  RxBool assignments5=false.obs;
  RxBool assignments6=false.obs;
  RxBool assignments7=false.obs;
  RxBool assignments9=false.obs;
  RxBool assignments10=false.obs;
  RxBool assignments11=false.obs;
  RxBool assignments12=false.obs;

  RxBool quizzes1=false.obs;
  RxBool quizzes2=false.obs;
  RxBool quizzes3=false.obs;
  RxBool quizzes4=false.obs;
  RxBool quizzes5=false.obs;
  RxBool quizzes6=false.obs;
  RxBool quizzes7=false.obs;
  RxBool quizzes9=false.obs;
  RxBool quizzes10=false.obs;
  RxBool quizzes11=false.obs;
  RxBool quizzes12=false.obs;

  RxBool lab1=false.obs;
  RxBool lab2=false.obs;
  RxBool lab3=false.obs;
  RxBool lab4=false.obs;
  RxBool lab5=false.obs;
  RxBool lab6=false.obs;
  RxBool lab7=false.obs;
  RxBool lab9=false.obs;
  RxBool lab10=false.obs;
  RxBool lab11=false.obs;
  RxBool lab12=false.obs;

  RxBool midterm1=false.obs;
  RxBool midterm2=false.obs;
  RxBool midterm3=false.obs;
  RxBool midterm4=false.obs;
  RxBool midterm5=false.obs;
  RxBool midterm6=false.obs;
  RxBool midterm7=false.obs;
  RxBool midterm9=false.obs;
  RxBool midterm10=false.obs;
  RxBool midterm11=false.obs;
  RxBool midterm12=false.obs;

  RxBool finalExam1=false.obs;
  RxBool finalExam2=false.obs;
  RxBool finalExam3=false.obs;
  RxBool finalExam4=false.obs;
  RxBool finalExam5=false.obs;
  RxBool finalExam6=false.obs;
  RxBool finalExam7=false.obs;
  RxBool finalExam9=false.obs;
  RxBool finalExam10=false.obs;
  RxBool finalExam11=false.obs;
  RxBool finalExam12=false.obs;

  /////////////////////////////

  RxBool allDirect=false.obs;
  RxBool allActive=false.obs;
  RxBool allBrainstorming=false.obs;
  RxBool allDistance=false.obs;
  RxBool allProblem=false.obs;
  RxBool allCritical=false.obs;
  RxBool allCollaborative=false.obs;
  RxBool allSelf=false.obs;
  RxBool allProject=false.obs;
  RxBool allAssignments=false.obs;
  RxBool allQuizzes=false.obs;
  RxBool allLab=false.obs;
  RxBool allMidterm=false.obs;
  RxBool allFinalExam=false.obs;

  /////////////////////////////


  /* @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    programTitleController;
    courseNameController;
    courseCodeController;
    academicYearController;
    termController;
    levelController;
    bylawController;
    noOfCreditsController;
    lecturesController;
    tutorialController;
    practicalController;
    courseAimsController;
    knowledgeAndUnderstandingController;
    intellectualSkillsController;
    professionalPracticalSkillsController;
    generalTransferableSkillsController;
    courseContentController;
    notesController;
    textBooksController;
    recommendedBooksController;
    periodicalsController;
  }*/
  RxInt listPage = 0.obs;
  RxString idctvsall1 = ''.obs;
  RxString idform = ''.obs;
  RxString idctvsall = ''.obs;
  RxBool insert = true.obs;
  RxBool arabic = false.obs;
  RxDouble cheekBox = 0.0.obs;
  RxInt length2=0.obs;
  RxString textdrop='-'.obs;
  RxString dropdownValue='-'.obs;

  RxString courseSpecsYear='( - )'.obs;


  RxString courseCode=''.obs;
  RxString semester=''.obs;
  RxString level=''.obs;
  RxString noofcredits=''.obs;
  RxString lecture=''.obs;
  RxString tutorial=''.obs;
  RxString course_type=''.obs;
  RxString prerequisite_code=''.obs;
  RxString 	prerequisite_name=''.obs;
  RxString education_system=''.obs;
  RxString lab='0'.obs;
  RxString dept_offering_the_course=''.obs;
  RxString director=''.obs;


  List<BasicInformation> basicInformationList=[];
  List<String> coursesName = [];
  List<String> coursesNameSearch = [];
  RxBool fullDataBasic=false.obs;

  void changeBasicInformation(val){
    for (var val1 in basicInformationList) {
      if(val == val1.courseName && programTitleController.text == val1.programTitleBylaw){
        courseCode.value = val1.courseCode;
        director.value = val1.director;
        semester.value = val1.semester;
        level.value = val1.level;
        lecture.value = val1.lecture;
        tutorial.value = val1.tutorial;
        dept_offering_the_course.value = val1.dept_offering_the_course;
        tutorial.value = val1.tutorial;
        education_system.value = val1.education_system;
        prerequisite_name.value = val1.prerequisite_name;
        prerequisite_code.value = val1.prerequisite_code;
        course_type.value = val1.course_type;
        lab.value = val1.lab;
        noofcredits.value = val1.noofcredits;
        update();
      }
    }
    update();
  }
  int number(String s) {
    s = s.replaceAll(RegExp(r'[^0-9]'), ''); // Remove all non-numeric characters
    return s.isNotEmpty ? int.parse(s) : 0; // Parse to int or return 0 if empty
  }

  void updateDate(){
    if(arabic.value)
    courseSpecsYear.value = '(${academicYearController.text[2]+academicYearController.text[3]} - ${academicYearController.text[9]+academicYearController.text[10]})';
  else
    courseSpecsYear.value = '(${academicYearController.text[9]+academicYearController.text[10]} - ${academicYearController.text[2]+academicYearController.text[3]})';
  }
}
