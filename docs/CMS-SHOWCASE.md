# Course Spaces · CMS showcase

A bilingual academic workflow application for organizing assigned courses, preparing specifications, and compiling course reports.

[English portfolio](https://omarsaidkamel.github.io/projects/course/) · [العرض بالعربية](https://omarsaidkamel.github.io/ar/projects/course/)

## The newer local iteration

| Area | Implemented interface / source behavior |
| --- | --- |
| Course workspace | Search assigned courses; show code, level, semester, credits and contact hours; open specifications and reports |
| Specification | Arabic and English forms, basic information, overview, learning outcomes, teaching strategies, weekly schedule, assessment and references |
| Course report | Teaching data, assessment methods, aggregate results, student feedback, instructor reflection and development plans |
| Results | Result percentages and a grade-distribution chart |
| Administration | User-management and course-assignment interfaces |
| Documents | Separate specification/report PDF-generation code |
| Integration | Flutter, Dart, GetX, HTTP / JSON, external PHP endpoints, fl_chart and PDF / printing libraries |

Screenshots are from the **newer local CMS workspace** supplied for this showcase. Source already tracked on the default branch is an earlier course-specification version. This publication adds documentation and images without replacing that implementation.

## Selected screens

### Assigned courses

![Assigned course workspace](screenshots/course-courses.jpg)

### English specification

![English course specification](screenshots/course-specification-en.jpg)

### Arabic specification

![Arabic RTL course specification](screenshots/course-specification-ar.jpg)

### Course-report results

![Synthetic result percentages and distribution chart](screenshots/course-statistics.jpg)

## Capture and verification scope

- Actual Flutter interfaces captured in a local browser session; no generated UI mockups.
- Synthetic accounts, course information and aggregate results only. Cohort size and percentages are illustrative, not adoption or client-outcome claims.
- Client name, logo and institutional service addresses omitted from this showcase.
- A screenshot-only local copy used reserved preview endpoints and mocked HTTP. No institutional backend was accessed or modified.
- Trailing null padding was removed from several files in the preview copy. The original workspace was preserved.
- Listing courses, switching languages, specification forms and report-chart rendering were exercised.
- Production authentication, authorization, persistence, real records and PDF output were not validated.
- A GetX reactive-usage warning was observed during the reporting review. A full application release review remains separate from this presentation update.

## بالعربية

منصة لتنظيم المقررات وإعداد التوصيفات والتقارير الأكاديمية بالعربية والإنجليزية، مع نواتج التعلم وخطط التدريس والتقييم وتحليل النتائج وخطط التطوير.

الصور من واجهات Flutter الفعلية في النسخة المحلية الأحدث، ببيانات تجريبية بالكامل ومن دون هوية الجهة. يظل الكود الموجود سابقًا في المستودع نسخة أقدم؛ هذا التحديث مخصص للوصف والصور، ولا يقدّم خدمة خلفية عامة أو ادعاء باكتمال اختبار النظام.
