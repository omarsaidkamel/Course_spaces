import 'package:coursespecs/basic_information_model.dart';

import 'default_widget.dart';
import 'main.dart';

class CourseForm extends BasicInformation{
  String? id;
  String? academicyear;

  // Course Aim
  String? courseAims;

  // Course ILOS
  String? knowledgeAndUnderstanding;
  String? intellectualSkills;
  String? professionalPracticalSkills;
  String? generalTransferableSkills;
  String? course_description_approval_date;
  String? course_description_accreditation_body;

  // Course Content
  String? courseContent;

  // Textbooks and References
  String? notes;
  String? textBooks;
  String? recommendedBooks;
  String? periodicals;

  // Assessment Table
  String? secondTableController11;
  String? secondTableController12;
  String? secondTableController13;
  String? secondTableController21;
  String? secondTableController22;
  String? secondTableController23;
  String? secondTableController41;
  String? secondTableController42;
  String? secondTableController43;
  String? secondTableController51;
  String? secondTableController52;
  String? secondTableController53;
  String? secondTableController61;
  String? secondTableController62;
  String? secondTableController63;
  String? secondTableController71;
  String? secondTableController72;
  String? secondTableController73;
  String? secondTableController81;
  String? secondTableController82;
  //String? secondTableController83;

  // Teaching Strategies Table
  String? c1, c2, c3, c4, c5, c6, c7, c8, c9;

  // Course Topics Table
  String? firstTableController11;
  String? firstTableController12;
  String? firstTableController13;
  String? firstTableController14;
  String? firstTableController21;
  String? firstTableController22;
  String? firstTableController23;
  String? firstTableController24;
  String? firstTableController31;
  String? firstTableController32;
  String? firstTableController33;
  String? firstTableController34;
  String? firstTableController41;
  String? firstTableController42;
  String? firstTableController43;
  String? firstTableController44;
  String? firstTableController51;
  String? firstTableController52;
  String? firstTableController53;
  String? firstTableController54;
  String? firstTableController61;
  String? firstTableController62;
  String? firstTableController63;
  String? firstTableController64;
  String? firstTableController71;
  String? firstTableController72;
  String? firstTableController73;
  String? firstTableController74;
  String? firstTableController91;
  String? firstTableController92;
  String? firstTableController93;
  String? firstTableController94;
  String? firstTableController101;
  String? firstTableController102;
  String? firstTableController103;
  String? firstTableController104;
  String? firstTableController111;
  String? firstTableController112;
  String? firstTableController113;
  String? firstTableController114;
  String? firstTableController121;
  String? firstTableController122;
  String? firstTableController123;
  String? firstTableController124;
  String? firstTableController132;
  String? firstTableController133;
  String? firstTableController134;
  String? firstTableController142;
  String? firstTableController143;
  String? firstTableController144;

  //Lab table
  String? labTableController11;
  String? labTableController21;
  String? labTableController31;
  String? labTableController41;
  String? labTableController51;
  String? labTableController61;
  String? labTableController71;
  String? labTableController81;
  String? labTableController91;
  String? labTableController101;
  String? labTableController111;

  // Constructor with optional parameters
  CourseForm({
    this.id,
    required String director,
    required String noofcredits,
    required String course_type,
    required String prerequisite_code,
    required String prerequisite_name,
    required String education_system,
    required String dept_offering_the_course,
    required String programTitleBylaw,
    required String courseName,
    required String courseCode,
    required String level,
    required String semester,
    required String lecture,
    required String tutorial,
    required String lab,
    this.academicyear,
    this.course_description_approval_date,
    this.course_description_accreditation_body,
    this.labTableController11,
    this.labTableController21,
    this.labTableController31,
    this.labTableController41,
    this.labTableController51,
    this.labTableController61,
    this.labTableController71,
    this.labTableController81,
    this.labTableController91,
    this.labTableController101,
    this.labTableController111,
    this.courseAims,
    this.knowledgeAndUnderstanding,
    this.intellectualSkills,
    this.professionalPracticalSkills,
    this.generalTransferableSkills,
    this.courseContent,
    this.notes,
    this.textBooks,
    this.recommendedBooks,
    this.periodicals,
    this.secondTableController11,
    this.secondTableController12,
    this.secondTableController13,
    this.secondTableController21,
    this.secondTableController22,
    this.secondTableController23,
    this.secondTableController41,
    this.secondTableController42,
    this.secondTableController43,
    this.secondTableController51,
    this.secondTableController52,
    this.secondTableController53,
    this.secondTableController61,
    this.secondTableController62,
    this.secondTableController63,
    this.secondTableController71,
    this.secondTableController72,
    this.secondTableController73,
    this.secondTableController81,
    this.secondTableController82,
   // this.secondTableController83,
    this.c1, this.c2, this.c3,
    this.c4, this.c5, this.c6,
    this.c7, this.c8, this.c9,
    this.firstTableController11,
    this.firstTableController12,
    this.firstTableController13,
    this.firstTableController14,
    this.firstTableController21,
    this.firstTableController22,
    this.firstTableController23,
    this.firstTableController24,
    this.firstTableController31,
    this.firstTableController32,
    this.firstTableController33,
    this.firstTableController34,
    this.firstTableController41,
    this.firstTableController42,
    this.firstTableController43,
    this.firstTableController44,
    this.firstTableController51,
    this.firstTableController52,
    this.firstTableController53,
    this.firstTableController54,
    this.firstTableController61,
    this.firstTableController62,
    this.firstTableController63,
    this.firstTableController64,
    this.firstTableController71,
    this.firstTableController72,
    this.firstTableController73,
    this.firstTableController74,
    this.firstTableController91,
    this.firstTableController92,
    this.firstTableController93,
    this.firstTableController94,
    this.firstTableController101,
    this.firstTableController102,
    this.firstTableController103,
    this.firstTableController104,
    this.firstTableController111,
    this.firstTableController112,
    this.firstTableController113,
    this.firstTableController114,
    this.firstTableController121,
    this.firstTableController122,
    this.firstTableController123,
    this.firstTableController124,
    this.firstTableController132,
    this.firstTableController133,
    this.firstTableController134,
    this.firstTableController142,
    this.firstTableController143,
    this.firstTableController144,
  }) : super(
    course_type: course_type,
    noofcredits: noofcredits,
    director: director,
    prerequisite_code: prerequisite_code,
    prerequisite_name: prerequisite_name,
    education_system: education_system,
    dept_offering_the_course: dept_offering_the_course,
    programTitleBylaw: programTitleBylaw,
    courseName: courseName,
    courseCode: courseCode,
    level: level,
    semester: semester,
    lecture: lecture,
    tutorial: tutorial,
    lab: lab,
  );

  factory CourseForm.fromJson(Map<String, dynamic> json) {
    return CourseForm(
      id: json['id'],
      director: json['director'],
      course_description_accreditation_body: json['course_description_accreditation_body'],
      course_description_approval_date: json['course_description_approval_date'],
      noofcredits: json['noofcredits'],
      programTitleBylaw: json['programtitle_bylaw'],
      courseName: json['coursename'],
      courseCode: json['coursecode'],
      academicyear: json['academicyear'],
      semester: json['semester'],
      level: json['level'],
      lecture: json['lecture'],
      tutorial: json['tutorial'],
      lab: json['lab'],
      course_type: json['course_type'],
      prerequisite_code: json['prerequisite_code'],
      prerequisite_name: json['prerequisite_name'],
      education_system: json['education_system'],
      dept_offering_the_course: json['dept_offering_the_course'],
      courseAims: json['courseAims'],
      knowledgeAndUnderstanding: json['knowledgeAndUnderstanding'],
      intellectualSkills: json['intellectualSkills'],
      professionalPracticalSkills: json['professionalPracticalSkills'],
      generalTransferableSkills: json['generalTransferableSkills'],
      courseContent: json['courseContent'],
      notes: json['notes'],
      textBooks: json['text_books'],
      recommendedBooks: json['recommended_books'],
      periodicals: json['periodicals'],
      c1: json['Directlearning'],
      c2: json['Distancelearning'],
      c3: json['Collaborativelearning'],
      c4: json['Activelearning'],
      c5: json['Problemsolving'],
      c6: json['Selflearning'],
      c7: json['Brainstorming'],
      c8: json['Criticalthinking'],
      c9: json['Projectbasedlearning'],

      labTableController11: json['lab_table_11'],
      labTableController21: json['lab_table_21'],
      labTableController31: json['lab_table_31'],
      labTableController41: json['lab_table_41'],
      labTableController51: json['lab_table_51'],
      labTableController61: json['lab_table_61'],
      labTableController71: json['lab_table_71'],
      labTableController81: json['lab_table_81'],
      labTableController91: json['lab_table_91'],
      labTableController101: json['lab_table_101'],
      labTableController111: json['lab_table_111'],


      secondTableController11: json['second_table_11'],
      secondTableController12: json['second_table_12'],
      secondTableController13: json['second_table_13'],
      secondTableController21: json['second_table_21'],
      secondTableController22: json['second_table_22'],
      secondTableController23: json['second_table_23'],
      secondTableController41: json['second_table_41'],
      secondTableController42: json['second_table_42'],
      secondTableController43: json['second_table_43'],
      secondTableController51: json['second_table_51'],
      secondTableController52: json['second_table_52'],
      secondTableController53: json['second_table_53'],
      secondTableController61: json['second_table_61'],
      secondTableController62: json['second_table_62'],
      secondTableController63: json['second_table_63'],
      secondTableController71: json['second_table_71'],
      secondTableController72: json['second_table_72'],
      secondTableController73: json['second_table_73'],
      secondTableController81: json['second_table_81'],
      secondTableController82: json['second_table_82'],
     // secondTableController83: json['second_table_83'],

      firstTableController11: json['first_table_11'],
      firstTableController12: json['first_table_12'],
      firstTableController13: json['first_table_13'],
      firstTableController14: json['first_table_14'],
      firstTableController21: json['first_table_21'],
      firstTableController22: json['first_table_22'],
      firstTableController23: json['first_table_23'],
      firstTableController24: json['first_table_24'],
      firstTableController31: json['first_table_31'],
      firstTableController32: json['first_table_32'],
      firstTableController33: json['first_table_33'],
      firstTableController34: json['first_table_34'],
      firstTableController41: json['first_table_41'],
      firstTableController42: json['first_table_42'],
      firstTableController43: json['first_table_43'],
      firstTableController44: json['first_table_44'],
      firstTableController51: json['first_table_51'],
      firstTableController52: json['first_table_52'],
      firstTableController53: json['first_table_53'],
      firstTableController54: json['first_table_54'],
      firstTableController61: json['first_table_61'],
      firstTableController62: json['first_table_62'],
      firstTableController63: json['first_table_63'],
      firstTableController64: json['first_table_64'],
      firstTableController71: json['first_table_71'],
      firstTableController72: json['first_table_72'],
      firstTableController73: json['first_table_73'],
      firstTableController74: json['first_table_74'],
      firstTableController91: json['first_table_91'],
      firstTableController92: json['first_table_92'],
      firstTableController93: json['first_table_93'],
      firstTableController94: json['first_table_94'],
      firstTableController101: json['first_table_101'],
      firstTableController102: json['first_table_102'],
      firstTableController103: json['first_table_103'],
      firstTableController104: json['first_table_104'],
      firstTableController111: json['first_table_111'],
      firstTableController112: json['first_table_112'],
      firstTableController113: json['first_table_113'],
      firstTableController114: json['first_table_114'],
      firstTableController121: json['first_table_121'],
      firstTableController122: json['first_table_122'],
      firstTableController123: json['first_table_123'],
      firstTableController124: json['first_table_124'],
      firstTableController132: json['first_table_132'],
      firstTableController133: json['first_table_133'],
      firstTableController134: json['first_table_134'],
      firstTableController142: json['first_table_142'],
      firstTableController143: json['first_table_143'],
      firstTableController144: json['first_table_144'],
    );
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = {
      'id': id,
    // Basic Information
    'programtitle_bylaw': programTitleBylaw,
    'course_description_approval_date': course_description_approval_date,
    'course_description_accreditation_body': course_description_accreditation_body,
    'coursename': courseName,
    'coursecode': courseCode,
    'academicyear': academicyear,
    'semester': semester,
    'noofcredits': noofcredits,
    'level': level,
    'lecture': lecture,
    'tutorial': tutorial,
    'lab': lab,
    'course_type': course_type,
    'prerequisite_code': prerequisite_code,
    'prerequisite_name': prerequisite_name,
    'education_system': education_system,
    'dept_offering_the_course': dept_offering_the_course,

    'director': director,

    // Course Aim
    'courseAims': courseAims,

    // courseILOSWidget
    'knowledgeAndUnderstanding':
    knowledgeAndUnderstanding,
    'intellectualSkills': intellectualSkills,
    'professionalPracticalSkills':professionalPracticalSkills,
    'generalTransferableSkills':generalTransferableSkills,

    // courseContentWidget
    'courseContent': courseContent,

    // Textbooks and References
    'notes':notes,
    'text_books': textBooks,
    'recommended_books': recommendedBooks,
    'periodicals': periodicals,

    // Teaching Strategies Table
    'Directlearning': '${c1}',
    'Distancelearning': '${c2}',
    'Collaborativelearning': '${c3}',
    'Activelearning': '${c4}',
    'Problemsolving': '${c5}',
    'Selflearning': '${c6}',
    'Brainstorming': '${c7}',
    'Criticalthinking': '${c8}',
    'Projectbasedlearning': '${c9}',

    // Assessment Table
    'second_table_11': secondTableController11,
    'second_table_12': secondTableController12,
    'second_table_13': secondTableController13,
    'second_table_21': secondTableController21,
    'second_table_22': secondTableController22,
    'second_table_23': secondTableController23,
    'second_table_41': secondTableController41,
    'second_table_42': secondTableController42,
    'second_table_43': secondTableController43,
    'second_table_51': secondTableController51,
    'second_table_52': secondTableController52,
    'second_table_53': secondTableController53,
    'second_table_61': secondTableController61,
    'second_table_62': secondTableController62,
    'second_table_63': secondTableController63,
    'second_table_71': secondTableController71,
    'second_table_72': secondTableController72,
    'second_table_73': secondTableController73,
    'second_table_81': secondTableController81,
    'second_table_82': secondTableController82,

    //lab table
    'lab_table_11': labTableController11,
    'lab_table_21': labTableController21,
    'lab_table_31': labTableController31,
    'lab_table_41': labTableController41,
    'lab_table_51': labTableController51,
    'lab_table_61': labTableController61,
    'lab_table_71': labTableController71,
    'lab_table_81': labTableController81,
    'lab_table_91': labTableController91,
    'lab_table_101': labTableController101,
    'lab_table_111': labTableController111,

    // Course Topics Table
    'first_table_11': firstTableController11,
    'first_table_12': firstTableController12,
    'first_table_13': firstTableController13,
    'first_table_14': firstTableController14,
    'first_table_21': firstTableController21,
    'first_table_22': firstTableController22,
    'first_table_23': firstTableController23,
    'first_table_24': firstTableController24,
    'first_table_31': firstTableController31,
    'first_table_32': firstTableController32,
    'first_table_33': firstTableController33,
    'first_table_34': firstTableController34,
    'first_table_41': firstTableController41,
    'first_table_42': firstTableController42,
    'first_table_43': firstTableController43,
    'first_table_44': firstTableController44,
    'first_table_51': firstTableController51,
    'first_table_52': firstTableController52,
    'first_table_53': firstTableController53,
    'first_table_54': firstTableController54,
    'first_table_61': firstTableController61,
    'first_table_62': firstTableController62,
    'first_table_63': firstTableController63,
    'first_table_64': firstTableController64,
    'first_table_71': firstTableController71,
    'first_table_72': firstTableController72,
    'first_table_73': firstTableController73,
    'first_table_74': firstTableController74,
    'first_table_91': firstTableController91,
    'first_table_92': firstTableController92,
    'first_table_93': firstTableController93,
    'first_table_94': firstTableController94,
    'first_table_101': firstTableController101,
    'first_table_102': firstTableController102,
    'first_table_103': firstTableController103,
    'first_table_104': firstTableController104,
    'first_table_111': firstTableController111,
    'first_table_112': firstTableController112,
    'first_table_113': firstTableController113,
    'first_table_114': firstTableController114,
    'first_table_121': firstTableController121,
    'first_table_122': firstTableController122,
    'first_table_123': firstTableController123,
    'first_table_124': firstTableController124,
    'first_table_132': firstTableController132,
    'first_table_133': firstTableController133,
    'first_table_134': firstTableController134,
    'first_table_142': firstTableController142,
    'first_table_143': firstTableController143,
    'first_table_144': firstTableController144,
  };
    return json;
  }
}
