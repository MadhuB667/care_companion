import '../models/assessment_question.dart';
final List<AssessmentQuestion> assessmentQuestions = [

  AssessmentQuestion(
    id: 1,
    question: "Are you female?",
    options: ["Yes", "No"],
    weight: 1,
  ),

  AssessmentQuestion(
    id: 2,
    question: "Are you over 50 years old?",
    options: ["Yes", "No"],
    weight: 2,
  ),

  AssessmentQuestion(
    id: 3,
    question: "Has your mother, sister, or daughter had breast cancer?",
    options: ["Yes", "No"],
    weight: 5,
  ),

  AssessmentQuestion(
    id: 4,
    question:
        "Have two or more relatives on the same side of your family had breast or ovarian cancer?",
    options: ["Yes", "No"],
    weight: 4,
  ),

  AssessmentQuestion(
    id: 5,
    question:
        "Has anyone in your family tested positive for a BRCA1 or BRCA2 mutation?",
    options: ["Yes", "No"],
    weight: 5,
  ),

  AssessmentQuestion(
    id: 6,
    question:
        "Did any family member get breast cancer before age 50?",
    options: ["Yes", "No"],
    weight: 4,
  ),

  AssessmentQuestion(
    id: 7,
    question:
        "Have you ever had a breast biopsy with abnormal cells?",
    options: ["Yes", "No"],
    weight: 4,
  ),

  AssessmentQuestion(
    id: 8,
    question:
        "Have you ever had chest radiation therapy?",
    options: ["Yes", "No"],
    weight: 4,
  ),

  AssessmentQuestion(
    id: 9,
    question:
        "Did you begin menstruation before age 12 and experience menopause after age 55?",
    options: ["Yes", "No"],
    weight: 2,
  ),

  AssessmentQuestion(
    id: 10,
    question:
        "Have you never been pregnant or never breastfed?",
    options: ["Yes", "No"],
    weight: 2,
  ),

  AssessmentQuestion(
    id: 11,
    question:
        "Do you drink alcohol almost daily?",
    options: ["Yes", "No"],
    weight: 1,
  ),

  AssessmentQuestion(
    id: 12,
    question:
        "Are you overweight (especially after menopause)?",
    options: ["Yes", "No"],
    weight: 1,
  ),

  AssessmentQuestion(
    id: 13,
    question:
        "Do you exercise less than 30 minutes per week?",
    options: ["Yes", "No"],
    weight: 1,
  ),
];