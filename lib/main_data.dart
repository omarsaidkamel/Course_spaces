Map<int, Map<String, String>> headerTitlesData = {
  1: {
    'en':'Course Specs.',
    'ar':'توصيف مقرر',
  },
  2: {
    'en':'(1) Basic Information',
    'ar':'١- معلومات أساسية',
  },
  3: {
    'en':'(3) Course Aims',
    'ar':'٣- أهداف المقرر',
  },
  4: {
    'en':'(4) Course ILOs',
    'ar':'٤- نواتج التعلم المستهدفة من المقرر',
  },
  5: {
    'en':'After completing the course students will be able to:',
    'ar':'بعد إتمام دراسة الطالب لهذا المقرر يصبح قادرا على أن:',
  },
  6: {
    'en':'(2) Course Content',
    'ar':'٢- محتوى المقرر',
  },
  7: {
    'en':'(5a) Course Outline',
    'ar':'٥أ- توزيع المقرر',
  },
  8: {
    'en':'(6) Teaching & Learning Strategies',
    'ar':'٦- استراتيجيات التعليم والتعلم',
  },
  9: {
    'en':'(7) Assessment Methods',
    'ar':'٧- تقويم الطلاب',
  },
  10: {
    'en':'(8) Text Books and References',
    'ar':'٨- الكتب الدراسية والمراجع',
  },
  11: {
    'en':'(5b) Tutorial / Lab. Outline',
    'ar':'٥ب- توزيع التطبيقى / العملى',
  },
  12: {
    'en':'(9) Course Topics Vs. (Course ILOs) & (Teaching & Learning Strategies) & (Assessment Methods)',
    'ar':'(٩) مصفوفة ربط موضوعات المقرر مع (نواتج التعلم المستهدفة للمقرر - وإستراتيجيات التعليم والتعلم - وتقويم الطلاب)',
  },
};

Map<int, Map<String, String>> basicInformationData = {
  1: {
    'en':'Program title & bylaw',
    'ar':'إسم البرنامج واللائحة',
  },
  2: {
    'en':'Course name',
    'ar':'إسم المقرر',
  },
  3: {
    'en':'Course code',
    'ar':'كود المقرر',
  },
  4: {
    'en':'Academic year',
    'ar':'العام الدراسى',
  },
  5: {
    'en':'Semester',
    'ar':'الفصل',
  },
  6: {
    'en':'Level',
    'ar':'الفرقة',
  },
  7: {
    'en':'No. of credits',
    'ar':'اجمالي الساعات',
  },
  8: {
    'en':'Lectures',
    'ar':'نظرى',
  },
  9: {
    'en':'Tutorial',
    'ar':'تطبيقى',
  },
  10: {
    'en':'Lab.',
    'ar':'عملى (إن وجد)',
  },
  11: {
    'en':'Dept. offering course',
    'ar':'القسم المسئول عن المقرر',
  },
  12: {
    'en':'Prerequisite',
    'ar':'متطلب (إن وجد)',
  },
  13: {
    'en':'Education system',
    'ar':'نظام الدراسة',
  },
  14: {
    'en':'Course type',
    'ar':'نوع المقرر',
  },
  15: {
    'en':'Course description approval date',
    'ar':'تاريخ اعتماد توصيف المقرر',
  },
  16: {
    'en':'Course description accreditation body',
    'ar':'جهة اعتماد توصيف المقرر',
  },
};

Map<int, Map<String, String>> courseILOsData = {
  1: {
    'en':'A- Knowledge and Understanding',
    'ar':'(a) المعارف والمفاهيم',
  },
  2: {
    'en':'B- Intellectual Skills',
    'ar':'(b) المهارات الذهنية'
  },
  3: {
    'en':'C- Professional & Practical Skills',
    'ar':'(c) المهارات المهنية الخاصة بالمقرر',
  },
  4: {
    'en':'D- General & Transferable Skills',
    'ar':'(d) المهارات العامة',
  },
};

Map<int, Map<String, String>> textBooksAndReferencesData = {
  1: {
    'en':'a- Notes',
    'ar':'أ- مذكرات',
  },
  2: {
    'en':'b-Text Books',
    'ar':'ب- كتب ملزمة'
  },
  3: {
    'en':'c- Recommended Books',
    'ar':'ج- كتب مقترحة',
  },
  4: {
    'en':'d- Periodicals,Web Sites,.....etc.',
    'ar':'د- دوريات عملية أو نشرات ....إلخ',
  },
};

List<String> programTitleDataAR = [
  'ادارة الاعمال',
  'علوم الحاسب',
  'نظم المعلومات الادارية',
  'نظم معلومات الاعمال',
  'المحاسبة والمراجعة',
];
List<String> programTitleDataEN = [
   /*'Business Administration',
   'Computer Science',
   'Management Information Systems',
   'Business Information Systems',
   'Accounting and Auditing',*/
];


List<String> termDataAR = [
  'الاول',
  'الثاني',
  'الصيفي',
];
List<String> termDataEN = [
  'First',
  'Second',
  'Summer',
];

List<String> levelDataAR = [
  'الاولي',
  'الثانية',
  'الثالثة',
  'الرابعة',
];
List<String> levelDataEN = [
  'First',
  'Second',
  'Third',
  'Fourth',
];

List<String> countList = [
  '-',
  '1',
  '2',
  '3',
  '4',
  '5',
  '6',
  '7',
  '8',
  '9',
  '10',
  '11',
  '12',
  '13',
  '14',
  '15',
];

final List<String> strategiesEN = [
  'Direct learning', 'Distance learning (synchronous/asynchronou)', 'Collaborative learning',
  'Active learning', 'Problem solving', 'Self learning',
  'Brainstorming', 'Critical thinking', 'Project-based learning',
];

final List<String> strategiesAR = ['التعلم المباشر', 'التعلم عن بعد (متزامن/ غير متزامن)', 'التعلم التعاونى', 'التعلم النشط', 'حل المشكلات', 'التعلم الذاتى', 'العصف الذهنى', 'التفكير الناقد', 'التعلم القائم على المشروعات',];

List<String> academicYearData = List.generate(
  21, // Total number of items (2040 - 2020 + 1)
      (index) {
    int startYear = 2020 + index;
    int endYear = startYear + 1;
    return '$startYear - $endYear';
  },
);

Map<int, Map<String, String>> studentAssessmentData = {
  1: {
    'en':'Assignments',
    'ar':'تكليفات',
  },
  2: {
    'en':'Quizzes',
    'ar':'إمتحانات مفاجئة (كويز)'
  },
  3: {
    'en':'Lab. Exam',
    'ar':'لإمتحان العملى (إن وجد)',
  },
  4: {
    'en':'Mid- Term Exam ',
    'ar':'إمتحان الميد ترم',
  },
  5: {
    'en':'Final Exam (Written)',
    'ar':'الإمتحان النهائى (التحريرى)',
  },
  6: {
    'en':'Attendance & participation',
    'ar':'الحضور والمشاركة',
  },
};

List<Map<String, String>> usersData = [
  {"arabic": "كل", "english": "all", "code": "all74852"},
  {"arabic": "علوم", "english": "cs", "code": "cs58643"},
  {"arabic": "نظم", "english": "mis", "code": "mis8616"},
  {"arabic": "ادارة", "english": "bis", "code": "bis8546"},
  {"arabic": "إيهاب محمد كامل محمد عاشور", "english": "Ehab Mohamed Kamel Mohamed Ashour", "code": "sad4r"},
  {"arabic": "سعيد السيد حميده حميده", "english": "Saeed Al Sayed Hemeda Hemeda", "code": "43f4"},
  {"arabic": "هيثم محمد عبد الفتاح السيد البسيونى", "english": "Haitham Mohamed AbdelFattah El-Sayed ElBasiouni", "code": "42dd32"},
  {"arabic": "حسن رضوان محمد رضوان", "english": "Hassan Radwan Mohamed Radwan", "code": "wefw432"},
  {"arabic": "إسلام نمير رامى سيد عبد العزيز", "english": "Islam Nameer Ramy Sayed Abd ElAziz", "code": "2d12r31c"},
  {"arabic": "محمد عبد العزيز محمد مشهور", "english": "Mohamed AbdelAziz Mohamed Mashhour", "code": "r32fr"},
  {"arabic": "أمانى صلاح محمود حسين المخزنجى", "english": "Amany Salah Mahmoud Hussin ElMakhzangy", "code": "f3r12r3f21"},
  {"arabic": "سحر صبحى محمد موسى الطويل", "english": "Sahar Subhi Mahamed Mousa AlTawil", "code": "ctgchvy5"},
  {"arabic": "نشأت ادوارد ناشد جرجس", "english": "Nashaat Edward Nashed Gerges", "code": "867h"},
  {"arabic": "محمد عبد الواحد اسماعيل حسن", "english": "Mohamed AbdelWahid Ismael Hassan", "code": "o8ki6j7u"},
  {"arabic": "تامر حامد محمد حامد", "english": "Tamer Hamed Mohamed Hamed", "code": "75ju"},
  {"arabic": "وائل شحاته عبد الحميد فودة", "english": "Wael Shehata AbdelHammed Foda", "code": "ju6hy4"},
  {"arabic": "نبيهه محمود بيومي علي", "english": "Nabiha Mahmoud Bayoumi Ali", "code": "68mi"},
  {"arabic": "منال دسوقى منسى عبده", "english": "Manal Desouky Mansy Abdo", "code": "j7u56y4"},
  {"arabic": "أحمد أحمد عطية سيد أحمد", "english": "Ahmed Ahmed Attia Sayed Ahmed", "code": "j7u6b"},
  {"arabic": "نيفين ناجى أنيس متريوس", "english": "Nevin Nagy Anis Mitrios", "code": "liu5y6"},
  {"arabic": "دينا عزت محمود عبدالله", "english": "Dina Ezzat Mahmoud Abd Allah", "code": "n5b4"},
  {"arabic": "إبراهيم عبد اللطيف أحمد", "english": "Ibrahim Abdulatief Ahmed", "code": "un64b"},
  {"arabic": "آيات طه زكى فوده", "english": "Ayat Taha Zaki Fouda", "code": "nu6by4"},
  {"arabic": "مجدى عبد الغنى طلبه زيد", "english": "Magdy AbdelGhany Tolba Zeid", "code": "hy6g45tr"},
  {"arabic": "أسامة مختار حسن حسانين", "english": "Osama Mukhtar Hassan Hassanein", "code": "6yb4tv"},
  {"arabic": "رشا عبد الستار على سطوحى", "english": "Rasha AbdelSattar Ali Stohy", "code": "nu6by4"},
  {"arabic": "أشرف فاروق سيد احمد هيكل", "english": "Ashraf Farouk Sayed Ahmed Heikal", "code": "mn7ued"},
  {"arabic": "زياد على ابراهيم خليل", "english": "Zeyad Ali Ibrahim Khalil", "code": "3ddvr"},
  {"arabic": "دعاء وجدى على عبدالله طرباى", "english": "Doaa Wagdy Ali Abd-Allah Trabay", "code": "5frcrr"},
  {"arabic": "مدحت محمد عبد المنعم صالح على احمد", "english": "Medhat Mohamed AbdelMonem Saleh Ali Ahmed", "code": "33de3e"},
  {"arabic": "هدى سليمان محمود محمد العزونى", "english": "Hoda Suliman Mahmoud Mohamed ElAzouny", "code": "rcedr3c"},
  {"arabic": "يسرية احمد السعيد محمد حسان", "english": "Yousria Ahmed ElSaeid Mohamed Hassaan", "code": "c2e3"},
  {"arabic": "نعمة محمد على سلامه الوكيل", "english": "Neama Mohamed Ali Salama ElWakeel", "code": "ce323"},
  {"arabic": "محمد عبد العزيزعبد العزيز صيام", "english": "Mohamed AbdulAziz AbdulAziz Syam", "code": "fr23ex"},
  {"arabic": "أحمد السيد عبد القادر زيدان", "english": "Ahmed Elsayed Abdelkader Zeidan", "code": "rcedr3c"},
  {"arabic": "أحمد السعيد عبدالحميد عبد النبى صالح", "english": "rasha AbdelSattar Ali Stohy", "code": "jv32djv3"},
  {"arabic": "إيهاب جمال الدين عبد الحليم الصادق", "english": "Ehab Gamal ElDien AbdelHaliem ElSadek", "code": "2d12r31c"},
  {"arabic": "محمد نصر زكى السيد الهمشرى", "english": "Mohamed Nasr Zaki Elsaid ElHamshary", "code": "gv32djd32"},
  {"arabic": "نورا يسرى منصور على", "english": "Nora Yousry Mansour Ali", "code": "rve231"},
  {"arabic": "جابر حسن", "english": "Dr. Gaber Hassan", "code": "v3sa8vc2"},
];

