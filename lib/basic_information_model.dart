class BasicInformation {
  String programTitleBylaw;
  String courseName;
  String courseCode;
  String level;
  String semester;
  String lecture;
  String tutorial;
  String director;
  String lab;
  String course_type;
  String prerequisite_code;
  String prerequisite_name;
  String education_system;
  String dept_offering_the_course;
  String noofcredits;

  // Constructor
  BasicInformation({
    required this.director,
    required this.course_type,
    required this.prerequisite_code,
    required this.prerequisite_name,
    required this.education_system,
    required this.dept_offering_the_course,
    required this.programTitleBylaw,
    required this.courseName,
    required this.courseCode,
    required this.level,
    required this.semester,
    required this.lecture,
    required this.tutorial,
    required this.lab,
    required this.noofcredits,
  });
  // Factory method to create an instance from JSON data
  factory BasicInformation.fromJson(Map<String, dynamic> json) {
    return BasicInformation(
      noofcredits : json['noofcredits'],
      director :json['director'],
      course_type :json['course_type'],
      prerequisite_code:json['prerequisite_code'],
      prerequisite_name:json['prerequisite_name'],
      education_system:json['education_system'],
      dept_offering_the_course: json['dept_offering_the_course'],
      programTitleBylaw: json['programtitle_bylaw'],
      courseName: json['coursename'],
      courseCode: json['coursecode'],
      level: json['level'],
      semester: json['semester'],
      lecture: json['lecture'],
      tutorial: json['tutorial'],
      lab: json['lab'],
    );
  }
/*
  // Method to convert instance to JSON format
  Map<String, dynamic> toJson() {
    return {
      'course_type' : course_type ,
      'prerequisite_code':prerequisite_code,
      'prerequisite_name':prerequisite_name,
      'education_system': education_system,
      'programtitle_bylaw': programTitleBylaw,
      'dept_offering_the_course': dept_offering_the_course,
      'coursename': courseName,
      'coursecode': courseCode,
      'level': level,
      'semester': semester,
      'lecture': lecture,
      'tutorial': tutorial,
      'lab': lab,
    };
  }*/
}
