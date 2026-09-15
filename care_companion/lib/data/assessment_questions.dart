import '../models/assessment_question.dart';

final List<AssessmentQuestion> assessmentQuestions = [
  // ------------------------------------------------------------
  // Q1 - AGE
  // ------------------------------------------------------------
  AssessmentQuestion(
    id: 1,
    question: 'What is your age?',
    options: [
      'Under 30',
      '30â€“39',
      '40â€“49',
      '50â€“59',
      '60+',
    ],
  ),

  // ------------------------------------------------------------
  // Q2 - CURRENT SYMPTOMS?
  // ------------------------------------------------------------
  AssessmentQuestion(
    id: 2,
    question:
        'Are you currently experiencing any breast changes or symptoms?',
    options: [
      'Yes',
      'No',
    ],
    nextQuestionByAnswer: {
      'Yes': 3,
      'No': 5,
    },
  ),

  // ------------------------------------------------------------
  // Q3 - SYMPTOMS
  // ------------------------------------------------------------
  AssessmentQuestion(
    id: 3,
    question: 'What symptoms are you experiencing?',
    options: [
      'New lump/thickening',
      'Change in breast size or shape',
      'Skin dimpling/pulling',
      'Nipple turning inward',
      'Unusual nipple discharge',
      'Persistent breast pain',
      'Redness or skin changes',
      'Underarm lump/swelling',
      'Other',
    ],
    allowMultiple: true,
  ),

  // ------------------------------------------------------------
  // Q4 - HAS SYMPTOM BEEN CHECKED?
  // ------------------------------------------------------------
  AssessmentQuestion(
    id: 4,
    question:
        'Have you had this symptom checked by a healthcare professional?',
    options: [
      'Yes',
      'No',
    ],
    nextQuestionByAnswer: {
      'Yes': 5,
      'No': 5,
    },
  ),

  // ------------------------------------------------------------
  // Q5 - PREVIOUS BREAST CONDITION
  // ------------------------------------------------------------
  AssessmentQuestion(
    id: 5,
    question:
        'Have you ever been diagnosed with breast cancer or another breast condition?',
    options: [
      'Yes',
      'No',
      'Not sure',
    ],
    nextQuestionByAnswer: {
      'Yes': 6,
      'No': 7,
      'Not sure': 7,
    },
  ),

  // ------------------------------------------------------------
  // Q6 - DIAGNOSIS
  // ------------------------------------------------------------
  AssessmentQuestion(
    id: 6,
    question: 'What were you diagnosed with?',
    options: [
      'Breast cancer',
      'Previous breast lump/cyst',
      'Abnormal biopsy',
      'Other',
      'Not sure',
    ],
    nextQuestionByAnswer: {
      'Breast cancer': 7,
      'Previous breast lump/cyst': 7,
      'Abnormal biopsy': 7,
      'Other': 7,
      'Not sure': 7,
    },
  ),

  // ------------------------------------------------------------
  // Q7 - FAMILY HISTORY
  // ------------------------------------------------------------
  AssessmentQuestion(
    id: 7,
    question:
        'Has a close family member had breast or ovarian cancer?',
    options: [
      'Yes',
      'No',
      'Not sure',
    ],
    nextQuestionByAnswer: {
      'Yes': 8,
      'No': 9,
      'Not sure': 9,
    },
  ),

  // ------------------------------------------------------------
  // Q8 - CLOSE RELATIVE(S)
  // ------------------------------------------------------------
  AssessmentQuestion(
    id: 8,
    question: 'Which close relative(s)?',
    options: [
      'Mother',
      'Sister',
      'Daughter',
      'Grandmother',
      'Aunt',
      'More than one relative',
      'Not sure',
    ],
    allowMultiple: true,
    nextQuestionByAnswer: {
      'Mother': 9,
      'Sister': 9,
      'Daughter': 9,
      'Grandmother': 9,
      'Aunt': 9,
      'More than one relative': 9,
      'Not sure': 9,
    },
  ),

  // ------------------------------------------------------------
  // Q9 - PREGNANCY
  // ------------------------------------------------------------
  AssessmentQuestion(
    id: 9,
    question: 'Have you ever been pregnant?',
    options: [
      'Yes',
      'No',
      'Not sure',
    ],
    nextQuestionByAnswer: {
      'Yes': 10,
      'No': 11,
      'Not sure': 11,
    },
  ),

  // ------------------------------------------------------------
  // Q10 - FIRST FULL-TERM PREGNANCY
  // ------------------------------------------------------------
  AssessmentQuestion(
    id: 10,
    question:
        'How old were you when you had your first full-term pregnancy?',
    options: [
      'Under 25',
      '25â€“29',
      '30 or older',
      'I have not had a full-term pregnancy',
      'Not sure',
    ],
    nextQuestionByAnswer: {
      'Under 25': 11,
      '25â€“29': 11,
      '30 or older': 11,
      'I have not had a full-term pregnancy': 11,
      'Not sure': 11,
    },
  ),

  // ------------------------------------------------------------
  // Q11 - MENOPAUSE
  // ------------------------------------------------------------
  AssessmentQuestion(
    id: 11,
    question: 'Have you gone through menopause?',
    options: [
      'Yes',
      'No',
      'Not sure',
    ],
    nextQuestionByAnswer: {
      'Yes': 12,
      'No': 13,
      'Not sure': 13,
    },
  ),

  // ------------------------------------------------------------
  // Q12 - HRT
  // ------------------------------------------------------------
  AssessmentQuestion(
    id: 12,
    question:
        'Have you used hormone replacement therapy (HRT) after menopause?',
    options: [
      'Yes',
      'No',
      'Not sure',
    ],
    nextQuestionByAnswer: {
      'Yes': 13,
      'No': 13,
      'Not sure': 13,
    },
  ),

  // ------------------------------------------------------------
  // Q13 - SCREENING
  // ------------------------------------------------------------
  AssessmentQuestion(
    id: 13,
    question:
        'Have you ever had a mammogram or other breast screening?',
    options: [
      'Yes',
      'No',
      'Not sure',
    ],
    nextQuestionByAnswer: {
      'Yes': 14,
      'No': -1,
      'Not sure': -1,
    },
  ),

  // ------------------------------------------------------------
  // Q14 - MOST RECENT SCREENING
  // ------------------------------------------------------------
  AssessmentQuestion(
    id: 14,
    question: 'When was your most recent screening?',
    options: [
      'Within the last year',
      '1â€“2 years ago',
      'More than 2 years ago',
      'I donâ€™t remember',
    ],
    nextQuestionByAnswer: {
      'Within the last year': -1,
      '1â€“2 years ago': -1,
      'More than 2 years ago': -1,
      'I donâ€™t remember': -1,
    },
  ),
];