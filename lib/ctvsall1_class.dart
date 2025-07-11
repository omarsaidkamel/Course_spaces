class Ctvsall1Class {
  String? id;

  //Course Lecturer
  String? courseLecturer;

  String? problem1;
  String? problem2;
  String? problem3;
  String? problem4;
  String? problem5;
  String? problem6;
  String? problem7;
  String? problem9;
  String? problem10;
  String? problem11;
  String? problem12;


  String? critical1;
  String? critical2;
  String? critical3;
  String? critical4;
  String? critical5;
  String? critical6;
  String? critical7;
  String? critical9;
  String? critical10;
  String? critical11;
  String? critical12;

  String? collaborative1;
  String? collaborative2;
  String? collaborative3;
  String? collaborative4;
  String? collaborative5;
  String? collaborative6;
  String? collaborative7;
  String? collaborative9;
  String? collaborative10;
  String? collaborative11;
  String? collaborative12;

  String? self1;
  String? self2;
  String? self3;
  String? self4;
  String? self5;
  String? self6;
  String? self7;
  String? self9;
  String? self10;
  String? self11;
  String? self12;

  String? project1;
  String? project2;
  String? project3;
  String? project4;
  String? project5;
  String? project6;
  String? project7;
  String? project9;
  String? project10;
  String? project11;
  String? project12;

////////////////////////////////

  String? assignments1;
  String? assignments2;
  String? assignments3;
  String? assignments4;
  String? assignments5;
  String? assignments6;
  String? assignments7;
  String? assignments9;
  String? assignments10;
  String? assignments11;
  String? assignments12;

  String? quizzes1;
  String? quizzes2;
  String? quizzes3;
  String? quizzes4;
  String? quizzes5;
  String? quizzes6;
  String? quizzes7;
  String? quizzes9;
  String? quizzes10;
  String? quizzes11;
  String? quizzes12;

  String? lab1;
  String? lab2;
  String? lab3;
  String? lab4;
  String? lab5;
  String? lab6;
  String? lab7;
  String? lab9;
  String? lab10;
  String? lab11;
  String? lab12;

  String? midterm1;
  String? midterm2;
  String? midterm3;
  String? midterm4;
  String? midterm5;
  String? midterm6;
  String? midterm7;
  String? midterm9;
  String? midterm10;
  String? midterm11;
  String? midterm12;

  String? finalExam1;
  String? finalExam2;
  String? finalExam3;
  String? finalExam4;
  String? finalExam5;
  String? finalExam6;
  String? finalExam7;
  String? finalExam9;
  String? finalExam10;
  String? finalExam11;
  String? finalExam12;

  /////////////////////////////

  // Constructor with optional parameters
  Ctvsall1Class({
    this.id,
    this.courseLecturer,
    this.problem1,
    this.problem2,
    this.problem3,
    this.problem4,
    this.problem5,
    this.problem6,
    this.problem7,
    this.problem9,
    this.problem10,
    this.problem11,
    this.problem12,
    this.critical1,
    this.critical2,
    this.critical3,
    this.critical4,
    this.critical5,
    this.critical6,
    this.critical7,
    this.critical9,
    this.critical10,
    this.critical11,
    this.critical12,
    this.collaborative1,
    this.collaborative2,
    this.collaborative3,
    this.collaborative4,
    this.collaborative5,
    this.collaborative6,
    this.collaborative7,
    this.collaborative9,
    this.collaborative10,
    this.collaborative11,
    this.collaborative12,
    this.self1,
    this.self2,
    this.self3,
    this.self4,
    this.self5,
    this.self6,
    this.self7,
    this.self9,
    this.self10,
    this.self11,
    this.self12,
    this.project1,
    this.project2,
    this.project3,
    this.project4,
    this.project5,
    this.project6,
    this.project7,
    this.project9,
    this.project10,
    this.project11,
    this.project12,
    this.assignments1,
    this.assignments2,
    this.assignments3,
    this.assignments4,
    this.assignments5,
    this.assignments6,
    this.assignments7,
    this.assignments9,
    this.assignments10,
    this.assignments11,
    this.assignments12,
    this.quizzes1,
    this.quizzes2,
    this.quizzes3,
    this.quizzes4,
    this.quizzes5,
    this.quizzes6,
    this.quizzes7,
    this.quizzes9,
    this.quizzes10,
    this.quizzes11,
    this.quizzes12,
    this.lab1,
    this.lab2,
    this.lab3,
    this.lab4,
    this.lab5,
    this.lab6,
    this.lab7,
    this.lab9,
    this.lab10,
    this.lab11,
    this.lab12,
    this.midterm1,
    this.midterm2,
    this.midterm3,
    this.midterm4,
    this.midterm5,
    this.midterm6,
    this.midterm7,
    this.midterm9,
    this.midterm10,
    this.midterm11,
    this.midterm12,
    this.finalExam1,
    this.finalExam2,
    this.finalExam3,
    this.finalExam4,
    this.finalExam5,
    this.finalExam6,
    this.finalExam7,
    this.finalExam9,
    this.finalExam10,
    this.finalExam11,
    this.finalExam12,
  }) ;

  factory Ctvsall1Class.fromJson(Map<String, dynamic> json) {
    return Ctvsall1Class(
      id: json['id'],
      courseLecturer: json['v210'],

      problem1: json['v10'],
      problem2: json['v29'],
      problem3: json['v48'],
      problem4: json['v67'],
      problem5: json['v86'],
      problem6: json['v105'],
      problem7: json['v124'],
      problem9: json['v143'],
      problem10: json['v162'],
      problem11: json['v181'],
      problem12: json['v200'],




      critical1: json['v11'],
      critical2: json['v30'],
      critical3: json['v49'],
      critical4: json['v68'],
      critical5: json['v87'],
      critical6: json['v106'],
      critical7: json['v125'],
      critical9: json['v144'],
      critical10: json['v163'],
      critical11: json['v182'],
      critical12: json['v201'],



      collaborative1: json['v12'],
      collaborative2: json['v31'],
      collaborative3: json['v50'],
      collaborative4: json['v69'],
      collaborative5: json['v88'],
      collaborative6: json['v107'],
      collaborative7: json['v126'],
      collaborative9: json['v145'],
      collaborative10: json['v164'],
      collaborative11: json['v183'],
      collaborative12: json['v202'],

      self1: json['v13'],
      self2: json['v32'],
      self3: json['v51'],
      self4: json['v70'],
      self5: json['v89'],
      self6: json['v108'],
      self7: json['v127'],
      self9: json['v146'],
      self10: json['v165'],
      self11: json['v184'],
      self12: json['v203'],

      project1: json['v14'],
      project2: json['v33'],
      project3: json['v52'],
      project4: json['v71'],
      project5: json['v90'],
      project6: json['v109'],
      project7: json['v128'],
      project9: json['v147'],
      project10: json['v166'],
      project11: json['v185'],
      project12: json['v204'],



      assignments1: json['v15'],
      assignments2: json['v34'],
      assignments3: json['v53'],
      assignments4: json['v72'],
      assignments5: json['v91'],
      assignments6: json['v110'],
      assignments7: json['v129'],
      assignments9: json['v148'],
      assignments10: json['v167'],
      assignments11: json['v186'],
      assignments12: json['v205'],

      quizzes1: json['v16'],
      quizzes2: json['v35'],
      quizzes3: json['v54'],
      quizzes4: json['v73'],
      quizzes5: json['v92'],
      quizzes6: json['v111'],
      quizzes7: json['v130'],
      quizzes9: json['v149'],
      quizzes10: json['v168'],
      quizzes11: json['v187'],
      quizzes12: json['v206'],

      lab1: json['v17'],
      lab2: json['v36'],
      lab3: json['v55'],
      lab4: json['v74'],
      lab5: json['v93'],
      lab6: json['v112'],
      lab7: json['v131'],
      lab9: json['v150'],
      lab10: json['v169'],
      lab11: json['v188'],
      lab12: json['v207'],

      midterm1: json['v18'],
      midterm2: json['v37'],
      midterm3: json['v56'],
      midterm4: json['v75'],
      midterm5: json['v94'],
      midterm6: json['v113'],
      midterm7: json['v132'],
      midterm9: json['v151'],
      midterm10: json['v170'],
      midterm11: json['v189'],
      midterm12: json['v208'],


      finalExam1: json['v19'],
      finalExam2: json['v38'],
      finalExam3: json['v57'],
      finalExam4: json['v76'],
      finalExam5: json['v95'],
      finalExam6: json['v114'],
      finalExam7: json['v133'],
      finalExam9: json['v152'],
      finalExam10: json['v171'],
      finalExam11: json['v190'],
      finalExam12: json['v209'],

    );
  }


}
