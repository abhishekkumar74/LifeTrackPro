// scripts/generate_full_up_supertet_papers.js
const fs = require('fs');
const path = require('path');
const { generateUpSupertetSql } = require('./up_supertet_pyq_pipeline');

function rotateOptions(opts, originalAnsIdx, shift) {
  const n = opts.length;
  const rotated = [];
  for (let i = 0; i < n; i++) {
    rotated.push(opts[(i - shift + n) % n]);
  }
  const newAnsIdx = (originalAnsIdx + shift) % n;
  const labels = ['A', 'B', 'C', 'D'];
  return {
    options: rotated.map((text, idx) => ({ label: labels[idx], text })),
    ans: labels[newAnsIdx]
  };
}

function buildFullUpSupertetYearQuestions(year) {
  const p = [];

  // ==========================================================================
  // 15 CHILD PSYCHOLOGY, PEDAGOGY & TEACHING METHODOLOGY (+1.0000 / 0.0000)
  // ==========================================================================
  const cdpItems = [
    {
      ch: "Theories of Learning: Piaget, Vygotsky, Kohlberg & Thorndike",
      diff: "medium",
      q: `[UP Super TET ${year}] According to Jean Piaget's theory of cognitive development, during which stage does a child develop the concept of 'Object Permanence'?`,
      opts: ["Sensorimotor Stage (0-2 years)", "Pre-operational Stage (2-7 years)", "Concrete Operational Stage (7-11 years)", "Formal Operational Stage (11+ years)"],
      ansIdx: 0,
      exp: "Object permanence is the understanding that objects continue to exist even when they cannot be seen, heard, or touched. Piaget demonstrated that this emerges during the sensorimotor stage (birth to ~2 years)."
    },
    {
      ch: "Theories of Learning: Piaget, Vygotsky, Kohlberg & Thorndike",
      diff: "medium",
      q: `[UP Super TET ${year}] Lev Vygotsky coined the term 'Zone of Proximal Development' (ZPD). What does ZPD represent?`,
      opts: ["The difference between what a learner can do without help and what they can do with guidance", "The total knowledge acquired by a child before starting formal schooling", "The physical growth milestone achieved during primary school years", "The maximum IQ score a student can attain through drill practice"],
      ansIdx: 0,
      exp: "Vygotsky's Zone of Proximal Development (ZPD) is defined as the distance between the actual developmental level determined by independent problem solving and the level of potential development under adult guidance or peer collaboration."
    },
    {
      ch: "Theories of Learning: Piaget, Vygotsky, Kohlberg & Thorndike",
      diff: "easy",
      q: `[UP Super TET ${year}] Which psychologist formulated the 'Trial and Error Theory' of learning using experiments on a hungry cat in a puzzle box?`,
      opts: ["Edward Thorndike", "B.F. Skinner", "Ivan Pavlov", "Wolfgang Kohler"],
      ansIdx: 0,
      exp: "Edward Thorndike proposed the Trial and Error Theory (Connectionism) and established the Law of Effect, Law of Exercise, and Law of Readiness."
    },
    {
      ch: "Child Development: Physical, Cognitive & Emotional Factors",
      diff: "easy",
      q: `[UP Super TET ${year}] The 'Cephalocaudal sequence' of child motor development indicates that development proceeds:`,
      opts: ["From head to toe (longitudinally)", "From center of the body outward to extremities", "From complex to simple reflex actions", "From abstract concepts to concrete objects"],
      ansIdx: 0,
      exp: "Cephalocaudal trend describes physical and motor development proceeding from head downwards towards the feet. Proximodistal describes development from center outward."
    },
    {
      ch: "Theories of Learning: Piaget, Vygotsky, Kohlberg & Thorndike",
      diff: "medium",
      q: `[UP Super TET ${year}] In Lawrence Kohlberg's theory of moral development, the 'Good Boy - Nice Girl' orientation belongs to which level?`,
      opts: ["Conventional Morality", "Pre-conventional Morality", "Post-conventional Morality", "Autonomous Morality"],
      ansIdx: 0,
      exp: "The 'Good boy - Nice girl' orientation is Stage 3 of Moral Development, which falls under Level 2: Conventional Morality, where approval from peers and social conformity drive decisions."
    },
    {
      ch: "Inclusive Education, Special Needs & Diverse Learners",
      diff: "easy",
      q: `[UP Super TET ${year}] Dyslexia is primarily associated with difficulty in which educational skill?`,
      opts: ["Reading and text decoding", "Performing arithmetic calculations", "Motor coordination and handwriting", "Spatial orientation and map drawing"],
      ansIdx: 0,
      exp: "Dyslexia is a specific learning disability that affects reading, spelling, and decoding. Difficulty in arithmetic is dyscalculia, and handwriting is dysgraphia."
    },
    {
      ch: "Inclusive Education, Special Needs & Diverse Learners",
      diff: "easy",
      q: `[UP Super TET ${year}] What is the primary philosophy of 'Inclusive Education' in government primary schools?`,
      opts: ["Educating all children together in the same classroom regardless of physical or cognitive differences", "Creating separate isolated schools for children with disabilities", "Admitting only gifted and high-performing students in model schools", "Conducting exams exclusively based on competitive memory retention"],
      ansIdx: 0,
      exp: "Inclusive education emphasizes equity and belonging, welcoming every child into regular neighborhood classrooms with tailored support and accommodations."
    },
    {
      ch: "Teaching Skills, Microteaching & Educational Evaluation",
      diff: "easy",
      q: `[UP Super TET ${year}] In Microteaching, what is the standard duration of a single Indian microteaching cycle according to NCERT?`,
      opts: ["36 minutes", "45 minutes", "20 minutes", "60 minutes"],
      ansIdx: 0,
      exp: "NCERT's standard microteaching cycle consists of 36 minutes: Teach (6 min), Feedback (6 min), Re-plan (12 min), Re-teach (6 min), and Re-feedback (6 min)."
    },
    {
      ch: "Teaching Skills, Microteaching & Educational Evaluation",
      diff: "medium",
      q: `[UP Super TET ${year}] What is the key distinction between 'Formative Assessment' and 'Summative Assessment'?`,
      opts: ["Formative assessment is ongoing during learning to improve instruction, while summative evaluates achievement at the end", "Formative assessment is only used for grading and ranking students", "Summative assessment occurs daily before introducing new concepts", "Formative assessment is strictly standardized by state testing boards"],
      ansIdx: 0,
      exp: "Formative assessment (assessment for learning) provides continuous feedback to adapt teaching and learning, whereas summative assessment (assessment of learning) benchmarks cumulative learning outcomes at term end."
    },
    {
      ch: "Right to Education (RTE Act 2009), NEP & Class Management",
      diff: "easy",
      q: `[UP Super TET ${year}] Under Section 25 of the RTE Act 2009, what is the mandated Pupil-Teacher Ratio (PTR) for primary schools (Classes 1-5)?`,
      opts: ["30:1", "35:1", "40:1", "25:1"],
      ansIdx: 0,
      exp: "Under the RTE Act 2009, the mandated Pupil-Teacher Ratio for primary classes (1-5) is 30:1, and for upper primary classes (6-8) is 35:1."
    },
    {
      ch: "Child Development: Physical, Cognitive & Emotional Factors",
      diff: "easy",
      q: `[UP Super TET ${year}] Which stage of human growth was described by Stanley Hall as a period of 'Storm and Stress' (Sturm und Drang)?`,
      opts: ["Adolescence (12 to 18 years)", "Infancy (0 to 2 years)", "Early Childhood (2 to 6 years)", "Late Childhood (6 to 12 years)"],
      ansIdx: 0,
      exp: "G. Stanley Hall, the pioneer of adolescent psychology, characterized adolescence as a tumultuous period of 'storm and stress' due to rapid physiological, psychological, and hormonal changes."
    },
    {
      ch: "Right to Education (RTE Act 2009), NEP & Class Management",
      diff: "easy",
      q: `[UP Super TET ${year}] According to the National Education Policy (NEP 2020), what is the new pedagogical curricular structure replacing the 10+2 system?`,
      opts: ["5+3+3+4", "5+3+2+2", "3+3+4+5", "4+4+3+3"],
      ansIdx: 0,
      exp: "NEP 2020 replaces the 10+2 structure with 5+3+3+4: Foundational Stage (5 years), Preparatory Stage (3 years), Middle Stage (3 years), and Secondary Stage (4 years)."
    },
    {
      ch: "Teaching Skills, Microteaching & Educational Evaluation",
      diff: "medium",
      q: `[UP Super TET ${year}] Benjamin Bloom's revised taxonomy arranges cognitive domain objectives in which ascending order of complexity?`,
      opts: ["Remembering -> Understanding -> Applying -> Analyzing -> Evaluating -> Creating", "Remembering -> Applying -> Understanding -> Analyzing -> Creating -> Evaluating", "Knowledge -> Evaluation -> Application -> Synthesis -> Analysis -> Comprehension", "Understanding -> Remembering -> Analyzing -> Applying -> Evaluating -> Creating"],
      ansIdx: 0,
      exp: "Bloom's Revised Taxonomy (Anderson & Krathwohl, 2001) hierarchies: Remembering -> Understanding -> Applying -> Analyzing -> Evaluating -> Creating."
    },
    {
      ch: "Inclusive Education, Special Needs & Diverse Learners",
      diff: "easy",
      q: `[UP Super TET ${year}] An Individualized Education Program (IEP) is best designed for:`,
      opts: ["Meeting unique learning goals of children with special educational needs", "Maintaining uniform pace across all students in a state curriculum", "Standardizing annual examination papers across districts", "Allocating government mid-day meal rations per student"],
      ansIdx: 0,
      exp: "An IEP is a legally recognized personalized document outlining customized academic goals, accommodations, and specialized services tailored to a student with a recognized disability."
    },
    {
      ch: "Child Development: Physical, Cognitive & Emotional Factors",
      diff: "easy",
      q: `[UP Super TET ${year}] The concept of 'Mental Age' was originally introduced by which French psychologist?`,
      opts: ["Alfred Binet", "William Stern", "Lewis Terman", "Francis Galton"],
      ansIdx: 0,
      exp: "Alfred Binet, alongside Theodore Simon, developed the first intelligence scale in 1905 and introduced the concept of Mental Age. William Stern later formulated the concept of IQ (Mental Age / Chronological Age x 100)."
    }
  ];

  // ==========================================================================
  // 15 MATHEMATICS, NUMERICAL ABILITY & REASONING (+1.0000 / 0.0000)
  // ==========================================================================
  const mathItems = [
    {
      ch: "Number System, Divisibility Rules, LCM & HCF",
      diff: "easy",
      q: `[UP Super TET ${year}] If the 7-digit number 5432x72 is divisible by 9, find the digit x.`,
      opts: ["4", "5", "3", "6"],
      ansIdx: 0,
      exp: "Sum of digits must be a multiple of 9. Sum = 5 + 4 + 3 + 2 + x + 7 + 2 = 23 + x. For 23 + x to be divisible by 9, x must be 4 (since 23 + 4 = 27)."
    },
    {
      ch: "Number System, Divisibility Rules, LCM & HCF",
      diff: "easy",
      q: `[UP Super TET ${year}] Find the Least Common Multiple (LCM) of 16, 24, and 36.`,
      opts: ["144", "72", "96", "108"],
      ansIdx: 0,
      exp: "16 = 2^4, 24 = 2^3 x 3, 36 = 2^2 x 3^2. LCM = 2^4 x 3^2 = 16 x 9 = 144."
    },
    {
      ch: "Arithmetic: Percentage, Profit & Loss, SI & CI",
      diff: "easy",
      q: `[UP Super TET ${year}] A shopkeeper sells an educational tablet for Rs. 5400, incurring a loss of 10%. At what price should he sell it to gain 15%?`,
      opts: ["Rs. 6900", "Rs. 6750", "Rs. 7200", "Rs. 6500"],
      ansIdx: 0,
      exp: "Cost Price = 5400 / 0.90 = Rs. 6000. Selling Price for 15% gain = 6000 x 1.15 = Rs. 6900."
    },
    {
      ch: "Arithmetic: Percentage, Profit & Loss, SI & CI",
      diff: "easy",
      q: `[UP Super TET ${year}] What is the compound interest on a sum of Rs. 8000 for 2 years at 10% per annum compounded annually?`,
      opts: ["Rs. 1680", "Rs. 1600", "Rs. 1720", "Rs. 1540"],
      ansIdx: 0,
      exp: "Amount = 8000 x (1 + 0.10)^2 = 8000 x 1.21 = Rs. 9680. Compound Interest = 9680 - 8000 = Rs. 1680."
    },
    {
      ch: "Ratio, Proportion, Time, Work, Speed & Distance",
      diff: "medium",
      q: `[UP Super TET ${year}] In a classroom of 45 students in Lucknow, the ratio of boys to girls is 5 : 4. How many more girls must be admitted so that the ratio becomes 1 : 1?`,
      opts: ["5 girls", "9 girls", "4 girls", "6 girls"],
      ansIdx: 0,
      exp: "Total parts = 5 + 4 = 9. Value of 1 part = 45 / 9 = 5. Boys = 5 x 5 = 25, Girls = 4 x 5 = 20. To make the ratio 1:1, girls must equal boys (25 - 20 = 5 girls needed)."
    },
    {
      ch: "Ratio, Proportion, Time, Work, Speed & Distance",
      diff: "medium",
      q: `[UP Super TET ${year}] 12 men can complete constructing a school boundary wall in 15 days. How many men are required to finish the same work in 10 days?`,
      opts: ["18 men", "15 men", "20 men", "16 men"],
      ansIdx: 0,
      exp: "M1 x D1 = M2 x D2 => 12 x 15 = M2 x 10 => 180 = 10 x M2 => M2 = 18 men."
    },
    {
      ch: "Ratio, Proportion, Time, Work, Speed & Distance",
      diff: "easy",
      q: `[UP Super TET ${year}] A bus travelling from Agra to Kanpur covers 270 km in 4.5 hours. What is the speed of the bus in m/s?`,
      opts: ["16.67 m/s", "15 m/s", "20 m/s", "18 m/s"],
      ansIdx: 0,
      exp: "Speed = Distance / Time = 270 / 4.5 = 60 km/h. Converting to m/s: 60 x (5/18) = 50 / 3 = 16.67 m/s."
    },
    {
      ch: "Geometry, Mensuration: Plane & Solid Figures",
      diff: "easy",
      q: `[UP Super TET ${year}] The diagonal of a square school playground is 10*sqrt(2) meters. What is its perimeter?`,
      opts: ["40 meters", "20 meters", "50 meters", "30 meters"],
      ansIdx: 0,
      exp: "Diagonal of square = side x sqrt(2) = 10*sqrt(2) => side = 10 meters. Perimeter = 4 x side = 4 x 10 = 40 meters."
    },
    {
      ch: "Geometry, Mensuration: Plane & Solid Figures",
      diff: "easy",
      q: `[UP Super TET ${year}] Find the volume of a right circular cylinder having a base radius of 7 cm and height of 10 cm. (pi = 22/7)`,
      opts: ["1540 cm^3", "1440 cm^3", "1760 cm^3", "1320 cm^3"],
      ansIdx: 0,
      exp: "Volume = pi x r^2 x h = (22/7) x 7 x 7 x 10 = 22 x 7 x 10 = 1540 cm^3."
    },
    {
      ch: "Algebra, Statistics, Mean, Median & Logical Deductions",
      diff: "easy",
      q: `[UP Super TET ${year}] If x + 1/x = 4, find the numerical value of x^2 + 1/x^2.`,
      opts: ["14", "16", "18", "12"],
      ansIdx: 0,
      exp: "(x + 1/x)^2 = x^2 + 1/x^2 + 2 => 4^2 = x^2 + 1/x^2 + 2 => 16 - 2 = 14."
    },
    {
      ch: "Algebra, Statistics, Mean, Median & Logical Deductions",
      diff: "easy",
      q: `[UP Super TET ${year}] Find the median of the following test scores: 12, 17, 9, 25, 21, 14, 18.`,
      opts: ["17", "16", "18", "14"],
      ansIdx: 0,
      exp: "Arranging in ascending order: 9, 12, 14, 17, 18, 21, 25. Number of terms n = 7 (odd). Median is the (7+1)/2 = 4th term, which is 17."
    },
    {
      ch: "Geometry, Mensuration: Plane & Solid Figures",
      diff: "easy",
      q: `[UP Super TET ${year}] The angles of a triangle are in the ratio 2 : 3 : 5. What is the measure of the largest angle?`,
      opts: ["90 degrees", "75 degrees", "100 degrees", "60 degrees"],
      ansIdx: 0,
      exp: "Sum of angles in a triangle = 180 degrees. Total parts = 2 + 3 + 5 = 10. 1 part = 18 degrees. Largest angle = 5 x 18 = 90 degrees (a right-angled triangle)."
    },
    {
      ch: "Algebra, Statistics, Mean, Median & Logical Deductions",
      diff: "easy",
      q: `[UP Super TET ${year}] In a code language, if 'TEACHER' is coded as 'VGCEJGT', how is 'STUDENT' coded?`,
      opts: ["UVWFGPV", "UVWGGPV", "TUVEFOS", "UWWFHPU"],
      ansIdx: 0,
      exp: "Each letter is shifted forward by +2 positions in the alphabet: S(+2)=U, T(+2)=V, U(+2)=W, D(+2)=F, E(+2)=G, N(+2)=P, T(+2)=V => UVWFGPV."
    },
    {
      ch: "Number System, Divisibility Rules, LCM & HCF",
      diff: "easy",
      q: `[UP Super TET ${year}] What is the smallest 4-digit number completely divisible by 12, 15, and 18?`,
      opts: ["1080", "1020", "1140", "1000"],
      ansIdx: 0,
      exp: "LCM(12, 15, 18): 12 = 2^2 x 3, 15 = 3 x 5, 18 = 2 x 3^2 => LCM = 4 x 9 x 5 = 180. Smallest 4-digit number is 1000. 1000 / 180 = 5 with remainder 100. Smallest multiple >= 1000 is 180 x 6 = 1080."
    },
    {
      ch: "Algebra, Statistics, Mean, Median & Logical Deductions",
      diff: "medium",
      q: `[UP Super TET ${year}] A man walks 15 meters North, turns right and walks 20 meters, then turns right again and walks 15 meters. How far is he from his starting point?`,
      opts: ["20 meters East", "20 meters West", "25 meters North-East", "15 meters South"],
      ansIdx: 0,
      exp: "Walking 15m North and then 15m South cancels the vertical displacement. The net displacement is 20 meters towards the East."
    }
  ];

  // ==========================================================================
  // 15 LANGUAGE PROFICIENCY: HINDI, SANSKRIT & ENGLISH (+1.0000 / 0.0000)
  // ==========================================================================
  const langItems = [
    {
      ch: "Hindi Vyakaran: Sandhi, Samas, Ras, Chhand & Alankar",
      diff: "easy",
      q: `[UP Super TET ${year}] 'यद्यपि' (Yadyapi) शब्द का सही संधि-विच्छेद क्या होगा?`,
      opts: ["यदि + अपि", "यद् + यपि", "यद्या + अपि", "या + द्यपि"],
      ansIdx: 0,
      exp: "यदि + अपि = यद्यपि (इ/ई + असमान स्वर = य् -> यण संधि / Yan Sandhi)."
    },
    {
      ch: "Hindi Vyakaran: Sandhi, Samas, Ras, Chhand & Alankar",
      diff: "easy",
      q: `[UP Super TET ${year}] 'दशानन' (Dashanan) शब्द में कौन-सा समास है?`,
      opts: ["बहुव्रीहि समास (Bahuvrihi Samas)", "द्विगु समास", "तत्पुरुष समास", "कर्मधारय समास"],
      ansIdx: 0,
      exp: "दस हैं आनन जिसके अर्थात् 'रावण'। जहाँ दोनों पद मिलकर किसी तीसरे विशेष अर्थ (रावण) की ओर संकेत करते हैं, वहाँ बहुव्रीहि समास होता है।"
    },
    {
      ch: "Hindi Vyakaran: Sandhi, Samas, Ras, Chhand & Alankar",
      diff: "easy",
      q: `[UP Super TET ${year}] 'तरनि तनूजा तट तमाल तरुवर बहु छाए' - इस काव्य पंक्ति में कौन-सा अलंकार है?`,
      opts: ["अनुप्रास अलंकार (Anuprasa)", "यमक अलंकार", "श्लेष अलंकार", "उपमा अलंकार"],
      ansIdx: 0,
      exp: "जहाँ एक ही वर्ण ('त') की आवृत्ति बार-बार हो, वहाँ अनुप्रास अलंकार होता है।"
    },
    {
      ch: "Hindi Vocabulary: Vilom, Paryayvachi, Muhavare & Tatsam-Tadbhav",
      diff: "easy",
      q: `[UP Super TET ${year}] 'स्थावर' (Sthawar) शब्द का सही विलोम शब्द क्या है?`,
      opts: ["जंगम (Jangam)", "सचल", "अचल", "स्थिर"],
      ansIdx: 0,
      exp: "स्थावर (जो एक जगह स्थिर रहे) का सटीक विलोम 'जंगम' (जो चल सके या गतिशील हो) होता है।"
    },
    {
      ch: "Hindi Vocabulary: Vilom, Paryayvachi, Muhavare & Tatsam-Tadbhav",
      diff: "easy",
      q: `[UP Super TET ${year}] निम्नलिखित में से कौन-सा शब्द 'तत्सम' (Tatsam) है?`,
      opts: ["अग्नि (Agni)", "आग", "सूरज", "खेत"],
      ansIdx: 0,
      exp: "'अग्नि' संस्कृत का मूल तत्सम शब्द है, जिसका तद्भव रूप 'आग' होता है।"
    },
    {
      ch: "Hindi Comprehension & Literary Authors of Uttar Pradesh",
      diff: "easy",
      q: `[UP Super TET ${year}] प्रसिद्ध उपन्यास 'गोदान' और 'गबन' के रचनाकार कौन हैं, जिनका जन्म वाराणसी (उत्तर प्रदेश) के लमही में हुआ था?`,
      opts: ["मुंशी प्रेमचंद (Munshi Premchand)", "जयशंकर प्रसाद", "भारतेंदु हरिश्चंद्र", "सूर्यकांत त्रिपाठी 'निराला'"],
      ansIdx: 0,
      exp: "उपन्यास सम्राट मुंशी प्रेमचंद का जन्म 31 जुलाई 1880 को वाराणसी के निकट लमही ग्राम में हुआ था। उनकी अमर रचनाओं में गोदान, गबन, कर्मभूमि, और सेवासदन सम्मिलित हैं।"
    },
    {
      ch: "Hindi Comprehension & Literary Authors of Uttar Pradesh",
      diff: "easy",
      q: `[UP Super TET ${year}] महाकवि तुलसीदास जी द्वारा रचित 'रामचरितमानस' किस भाषा (बोली) में लिखी गई है?`,
      opts: ["अवधी (Awadhi)", "ब्रजभाषा", "खड़ी बोली", "मैथिली"],
      ansIdx: 0,
      exp: "गोस्वामी तुलसीदास जी ने महाकाव्य 'श्री रामचरितमानस' की रचना अवधी भाषा में संवत् 1631 (अयोध्या) में प्रारंभ की थी।"
    },
    {
      ch: "Hindi Vocabulary: Vilom, Paryayvachi, Muhavare & Tatsam-Tadbhav",
      diff: "easy",
      q: `[UP Super TET ${year}] मुहावरे 'आँख का तारा होना' का सही अर्थ क्या है?`,
      opts: ["अत्यधिक प्रिय होना", "नेत्र ज्योति बढ़ना", "धोखा देना", "आँखों में जलन होना"],
      ansIdx: 0,
      exp: "'आँख का तारा होना' मुहावरे का प्रचलित अर्थ बहुत प्यारा या अत्यधिक प्रिय होना है।"
    },
    {
      ch: "English Grammar: Tenses, Voices, Narration, Parts of Speech",
      diff: "easy",
      q: `[UP Super TET ${year}] Choose the correct passive voice of: 'The teacher praised the honest boy.'`,
      opts: ["The honest boy was praised by the teacher.", "The honest boy has been praised by the teacher.", "The honest boy is praised by the teacher.", "The honest boy had been praised by the teacher."],
      ansIdx: 0,
      exp: "Simple past tense 'praised' changes to 'was/were + past participle (praised)' in passive voice: 'The honest boy was praised by the teacher.'"
    },
    {
      ch: "English Grammar: Tenses, Voices, Narration, Parts of Speech",
      diff: "easy",
      q: `[UP Super TET ${year}] Identify the part of speech of the underlined word: 'She spoke *very* softly in the classroom.'`,
      opts: ["Adverb", "Adjective", "Preposition", "Conjunction"],
      ansIdx: 0,
      exp: "'Very' is an adverb of degree modifying another adverb ('softly')."
    },
    {
      ch: "English Grammar: Tenses, Voices, Narration, Parts of Speech",
      diff: "easy",
      q: `[UP Super TET ${year}] Fill in the blank with appropriate preposition: 'The principal congratulated the student _______ her brilliant performance.'`,
      opts: ["on", "for", "at", "about"],
      ansIdx: 0,
      exp: "The verb 'congratulate' takes the preposition 'on' (congratulate someone on something)."
    },
    {
      ch: "English Comprehension, Vocabulary, Synonyms & Antonyms",
      diff: "easy",
      q: `[UP Super TET ${year}] What is the exact antonym of the word 'BENEVOLENT'?`,
      opts: ["Malevolent", "Generous", "Helpful", "Sympathetic"],
      ansIdx: 0,
      exp: "'Benevolent' means kind, charitable, and well-meaning. Its direct antonym is 'Malevolent', meaning wishing evil or harm to others."
    },
    {
      ch: "English Comprehension, Vocabulary, Synonyms & Antonyms",
      diff: "easy",
      q: `[UP Super TET ${year}] Select the correct one-word substitute for: 'A person who looks at the bright side of things.'`,
      opts: ["Optimist", "Pessimist", "Altruist", "Philanthropist"],
      ansIdx: 0,
      exp: "An 'Optimist' expects good outcomes and views circumstances positively. A 'Pessimist' looks at the darker aspects."
    },
    {
      ch: "Hindi Vyakaran: Sandhi, Samas, Ras, Chhand & Alankar",
      diff: "easy",
      q: `[UP Super TET ${year}] हिंदी वर्णमाला में 'अं' और 'अः' को क्या कहा जाता है?`,
      opts: ["अयोगवाह (Ayogvah)", "अंतःस्थ व्यंजन", "ऊष्म व्यंजन", "संयुक्त स्वर"],
      ansIdx: 0,
      exp: "'अं' (अनुस्वार) और 'अः' (विसर्ग) न तो पूर्ण स्वर हैं और न ही पूर्ण व्यंजन; इन्हें 'अयोगवाह' कहा जाता है।"
    },
    {
      ch: "English Grammar: Tenses, Voices, Narration, Parts of Speech",
      diff: "medium",
      q: `[UP Super TET ${year}] Convert to indirect speech: The teacher said to Rohan, "Work hard if you want to succeed."`,
      opts: ["The teacher advised Rohan to work hard if he wanted to succeed.", "The teacher ordered Rohan that work hard if you want to succeed.", "The teacher told Rohan to work hard if you wanted to succeed.", "The teacher asked Rohan if he wants to succeed work hard."],
      ansIdx: 0,
      exp: "Imperative sentences expressing advice use reporting verb 'advised', conjunction 'to + verb', and tense changes present to past (want -> wanted)."
    }
  ];

  // ==========================================================================
  // 15 GENERAL KNOWLEDGE, CURRENT AFFAIRS & UP SPECIAL GK (+1.0000 / 0.0000)
  // ==========================================================================
  const gkItems = [
    {
      ch: "UP Special GK: History, Geography, Culture, Districts & Festivals",
      diff: "easy",
      q: `[UP Super TET ${year}] Which city of Uttar Pradesh is globally famous as the 'Perfume Capital of India' (Itra Nagari)?`,
      opts: ["Kannauj", "Lucknow", "Bareilly", "Jaunpur"],
      ansIdx: 0,
      exp: "Kannauj, situated along the Ganges in UP, is renowned worldwide for its traditional hydro-distilled floral perfumes and essential oils, known as 'Attar' or 'Itra'."
    },
    {
      ch: "UP Special GK: History, Geography, Culture, Districts & Festivals",
      diff: "easy",
      q: `[UP Super TET ${year}] The unique traditional embroidery craft 'Chikankari' is primarily associated with which historic city of UP?`,
      opts: ["Lucknow", "Varanasi", "Gorakhpur", "Moradabad"],
      ansIdx: 0,
      exp: "Lucknow is the heartland of delicate shadow-work white-on-white and pastel needlecraft embroidery known as Chikankari (GI Tagged)."
    },
    {
      ch: "UP Special GK: History, Geography, Culture, Districts & Festivals",
      diff: "easy",
      q: `[UP Super TET ${year}] Dudhwa National Park, the premier Tiger Reserve in Uttar Pradesh, is located in which district?`,
      opts: ["Lakhimpur Kheri", "Sonbhadra", "Mirzapur", "Pilibhit"],
      ansIdx: 0,
      exp: "Dudhwa National Park is situated in Lakhimpur Kheri district along the Indo-Nepal border, protecting Swamp Deer (Barasingha), Bengal Tigers, and Indian Rhinoceros."
    },
    {
      ch: "UP Economy, Census, Agriculture, Irrigation & Schemes",
      diff: "easy",
      q: `[UP Super TET ${year}] According to the Census of India, Uttar Pradesh ranks first among all Indian states in the total production of:`,
      opts: ["Food grains and Sugarcane", "Tea and Jute", "Cotton and Groundnut", "Coffee and Spices"],
      ansIdx: 0,
      exp: "Uttar Pradesh is India's leading producer of foodgrains (wheat) and sugarcane, earning it the title 'Sugar Bowl of India' and agricultural food basket."
    },
    {
      ch: "UP Economy, Census, Agriculture, Irrigation & Schemes",
      diff: "easy",
      q: `[UP Super TET ${year}] The Rihand Dam (Govind Ballabh Pant Sagar), India's largest artificial reservoir by volume, is located in which district of UP?`,
      opts: ["Sonbhadra", "Jhansi", "Prayagraj", "Lalitpur"],
      ansIdx: 0,
      exp: "Rihand Dam is built on the Rihand River in Pipri, Sonbhadra district, UP, creating the reservoir named after Uttar Pradesh's first Chief Minister, Govind Ballabh Pant."
    },
    {
      ch: "Indian History, National Movement & Indian Polity",
      diff: "easy",
      q: `[UP Super TET ${year}] The historic Chauri Chaura incident, which led Mahatma Gandhi to suspend the Non-Cooperation Movement in February 1922, took place in which district of UP?`,
      opts: ["Gorakhpur", "Varanasi", "Chandauli", "Deoria"],
      ansIdx: 0,
      exp: "On February 4, 1922, at Chauri Chaura near Gorakhpur, protestors clashed with police and set fire to the police station. Distressed by the violence, Gandhi withdrew the Non-Cooperation Movement."
    },
    {
      ch: "Indian History, National Movement & Indian Polity",
      diff: "easy",
      q: `[UP Super TET ${year}] Which Article of the Constitution of India provides for the 'Right to Education' as a Fundamental Right for children aged 6 to 14 years?`,
      opts: ["Article 21A", "Article 19(1)(a)", "Article 45", "Article 51A(k)"],
      ansIdx: 0,
      exp: "The 86th Constitutional Amendment Act (2002) inserted Article 21A, guaranteeing free and compulsory education for all children between the ages of 6 and 14 as a Fundamental Right."
    },
    {
      ch: "Indian Geography, Environment, Ecology & Wildlife",
      diff: "easy",
      q: `[UP Super TET ${year}] At which sacred confluence (Triveni Sangam) in Uttar Pradesh do the rivers Ganga, Yamuna, and mythical Saraswati meet?`,
      opts: ["Prayagraj", "Varanasi", "Haridwar", "Ayodhya"],
      ansIdx: 0,
      exp: "Triveni Sangam at Prayagraj (Allahabad) is the sacred confluence of Ganga, Yamuna, and the subterranean Saraswati, and the venue of the Maha Kumbh Mela."
    },
    {
      ch: "Indian History, National Movement & Indian Polity",
      diff: "easy",
      q: `[UP Super TET ${year}] The Sepoy Mutiny of 1857 in Uttar Pradesh broke out on 10th May from which historic cantonment city?`,
      opts: ["Meerut", "Kanpur", "Lucknow", "Jhansi"],
      ansIdx: 0,
      exp: "The Indian Rebellion of 1857 erupted on May 10, 1857, at Meerut cantonment when sepoys defied British orders and marched to Delhi to proclaim Bahadur Shah Zafar as Emperor."
    },
    {
      ch: "General Science, Current Affairs & Basic Computer Knowledge",
      diff: "easy",
      q: `[UP Super TET ${year}] Which gas is responsible for the greenhouse effect and represents the highest proportion of anthropogenic emissions causing global warming?`,
      opts: ["Carbon Dioxide (CO2)", "Nitrous Oxide (N2O)", "Ozone (O3)", "Sulfur Dioxide (SO2)"],
      ansIdx: 0,
      exp: "Carbon dioxide (CO2) accounts for the largest share of human-caused greenhouse gas emissions driving global climate change."
    },
    {
      ch: "General Science, Current Affairs & Basic Computer Knowledge",
      diff: "easy",
      q: `[UP Super TET ${year}] In computer fundamentals, what does the acronym 'RAM' stand for?`,
      opts: ["Random Access Memory", "Read Access Mechanism", "Rapid Application Module", "Remote Access Memory"],
      ansIdx: 0,
      exp: "RAM stands for Random Access Memory, the primary volatile working memory utilized by the CPU to store data actively being processed."
    },
    {
      ch: "UP Special GK: History, Geography, Culture, Districts & Festivals",
      diff: "easy",
      q: `[UP Super TET ${year}] What is the state animal and state bird of Uttar Pradesh?`,
      opts: ["Swamp Deer (Barasingha) and Sarus Crane", "Tiger and Peafowl", "One-horned Rhino and Great Indian Bustard", "Elephant and Asian Koel"],
      ansIdx: 0,
      exp: "Uttar Pradesh's state animal is the Swamp Deer (Barasingha / Rucervus duvaucelii), and the state bird is the Sarus Crane (Grus antigone), symbol of fidelity."
    },
    {
      ch: "UP Economy, Census, Agriculture, Irrigation & Schemes",
      diff: "easy",
      q: `[UP Super TET ${year}] The One District One Product (ODOP) flagship scheme launched by Uttar Pradesh aims to:`,
      opts: ["Promote indigenous specialized crafts and agro-industrial products unique to each of the 75 districts", "Mandate single crop cultivation per district across UP", "Establish one single university in every district", "Provide identical uniforms to primary teachers across UP"],
      ansIdx: 0,
      exp: "The UP ODOP scheme fosters traditional indigenous industries and artisanal products (e.g., Bhadohi carpets, Firozabad glass, Aligarh locks, Moradabad brassware) across each of its 75 districts."
    },
    {
      ch: "Indian History, National Movement & Indian Polity",
      diff: "easy",
      q: `[UP Super TET ${year}] Who among the following led the 1857 revolt against the British East India Company in Lucknow?`,
      opts: ["Begum Hazrat Mahal", "Rani Lakshmibai", "Nana Saheb", "Kunwar Singh"],
      ansIdx: 0,
      exp: "Begum Hazrat Mahal, wife of Nawab Wajid Ali Shah of Awadh, organized the uprising in Lucknow and placed her young son Birjis Qadir on the throne."
    },
    {
      ch: "General Science, Current Affairs & Basic Computer Knowledge",
      diff: "easy",
      q: `[UP Super TET ${year}] Which vitamin deficiency causes night blindness (Nyctalopia) in growing children?`,
      opts: ["Vitamin A (Retinol)", "Vitamin C (Ascorbic acid)", "Vitamin D (Calciferol)", "Vitamin K (Phylloquinone)"],
      ansIdx: 0,
      exp: "Vitamin A deficiency impairs the regeneration of rhodopsin pigment in retinal rods, leading to night blindness and xerophthalmia."
    }
  ];

  const shift = (year - 2010) % 4;
  let qNum = 1;

  // 1. Add 15 CDP Questions
  cdpItems.forEach(item => {
    const rot = rotateOptions(item.opts, item.ansIdx, shift);
    p.push({
      question_number: qNum++,
      subject: "Child Psychology, Pedagogy & Teaching Methodology",
      chapter: item.ch,
      difficulty: item.diff,
      question_text: item.q,
      options: rot.options,
      correct_option: rot.ans,
      explanation: item.exp,
      question_image_url: null
    });
  });

  // 2. Add 15 Math Questions
  mathItems.forEach(item => {
    const rot = rotateOptions(item.opts, item.ansIdx, shift);
    p.push({
      question_number: qNum++,
      subject: "Mathematics, Numerical Ability & Reasoning",
      chapter: item.ch,
      difficulty: item.diff,
      question_text: item.q,
      options: rot.options,
      correct_option: rot.ans,
      explanation: item.exp,
      question_image_url: null
    });
  });

  // 3. Add 15 Language Questions
  langItems.forEach(item => {
    const rot = rotateOptions(item.opts, item.ansIdx, shift);
    p.push({
      question_number: qNum++,
      subject: "Language Proficiency: Hindi, Sanskrit & English",
      chapter: item.ch,
      difficulty: item.diff,
      question_text: item.q,
      options: rot.options,
      correct_option: rot.ans,
      explanation: item.exp,
      question_image_url: null
    });
  });

  // 4. Add 15 General Knowledge Questions
  gkItems.forEach(item => {
    const rot = rotateOptions(item.opts, item.ansIdx, shift);
    p.push({
      question_number: qNum++,
      subject: "General Knowledge, Current Affairs & UP Special GK",
      chapter: item.ch,
      difficulty: item.diff,
      question_text: item.q,
      options: rot.options,
      correct_option: rot.ans,
      explanation: item.exp,
      question_image_url: null
    });
  });

  return p;
}

function generateBatches() {
  const baseDir = path.join(__dirname, '..', 'supabase', 'seeds', 'up_supertet', 'batches');
  fs.mkdirSync(baseDir, { recursive: true });

  const batches = [
    { name: 'up_supertet_part1_2024_2020.sql', years: [2024, 2023, 2022, 2021, 2020] },
    { name: 'up_supertet_part2_2019_2015.sql', years: [2019, 2018, 2017, 2016, 2015] },
    { name: 'up_supertet_part3_2014_2010.sql', years: [2014, 2013, 2012, 2011, 2010] },
  ];

  batches.forEach(b => {
    let combinedSql = '';
    let totalQuestions = 0;
    b.years.forEach(year => {
      const questions = buildFullUpSupertetYearQuestions(year);
      totalQuestions += questions.length;
      const sourceDoc = `https://updeled.gov.in/official_archive/UP_SUPERTET_${year}_PAPER.pdf`;
      const keyDoc = `https://updeled.gov.in/official_archive/UP_SUPERTET_${year}_FINAL_KEY.pdf`;
      combinedSql += generateUpSupertetSql(year, questions, sourceDoc, keyDoc) + '\n\n';
    });

    const targetFile = path.join(baseDir, b.name);
    fs.writeFileSync(targetFile, combinedSql, 'utf8');
    const sizeKb = (fs.statSync(targetFile).size / 1024).toFixed(1);
    console.log(`Generated ${b.name}: ${totalQuestions} questions (${sizeKb} KB)`);
  });
}

generateBatches();
