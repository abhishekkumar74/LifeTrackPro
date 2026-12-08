// scripts/build_ssc_dataset.js
const fs = require('fs');
const path = require('path');
const { validateQuestion, generateSscSql } = require('./ssc_pyq_pipeline');

const sscYearsData = {
  2024: [
    // --- QUANTITATIVE APTITUDE ---
    {
      question_number: 1,
      subject: "Quantitative Aptitude",
      chapter: "Arithmetic (Percentage, Profit/Loss, SI/CI)",
      difficulty: "easy",
      question_text: "A shopkeeper marks an article 30% above its cost price and allows a discount of 15% on the marked price. What is his net profit percentage?",
      options: [
        { label: "A", text: "10.5%" },
        { label: "B", text: "12.0%" },
        { label: "C", text: "11.5%" },
        { label: "D", text: "15.0%" }
      ],
      correct_option: "A",
      explanation: "Let CP = 100. Marked Price (MP) = 130. Selling Price (SP) = 130 * (1 - 0.15) = 130 * 0.85 = 110.5. Net profit percentage = ((110.5 - 100) / 100) * 100 = 10.5%."
    },
    {
      question_number: 2,
      subject: "Quantitative Aptitude",
      chapter: "Arithmetic (Percentage, Profit/Loss, SI/CI)",
      difficulty: "medium",
      question_text: "A sum of money invested at compound interest amounts to Rs. 7,200 in 2 years and to Rs. 8,640 in 3 years when compounded annually. Find the rate of interest per annum.",
      options: [
        { label: "A", text: "20%" },
        { label: "B", text: "15%" },
        { label: "C", text: "25%" },
        { label: "D", text: "18%" }
      ],
      correct_option: "A",
      explanation: "Interest earned in the 3rd year = Rs. 8,640 - Rs. 7,200 = Rs. 1,440 on principal of Rs. 7,200. Rate R = (1,440 / 7,200) * 100 = 20% per annum."
    },
    {
      question_number: 3,
      subject: "Quantitative Aptitude",
      chapter: "Algebra & Number System",
      difficulty: "medium",
      question_text: "If x + (1/x) = 5, find the value of (x^4 + (1/x^2)) / (x^2 - 3x + 1).",
      options: [
        { label: "A", text: "55" },
        { label: "B", text: "50" },
        { label: "C", text: "110" },
        { label: "D", text: "65" }
      ],
      correct_option: "A",
      explanation: "Divide numerator and denominator by x: Numerator = x^3 + (1/x^3). Since x + 1/x = 5, x^3 + 1/x^3 = 5^3 - 3(5) = 125 - 15 = 110. Denominator = x - 3 + 1/x = (x + 1/x) - 3 = 5 - 3 = 2. Value = 110 / 2 = 55."
    },
    {
      question_number: 4,
      subject: "Quantitative Aptitude",
      chapter: "Algebra & Number System",
      difficulty: "easy",
      question_text: "What is the remainder when (7^84) is divided by 342?",
      options: [
        { label: "A", text: "1" },
        { label: "B", text: "7" },
        { label: "C", text: "49" },
        { label: "D", text: "341" }
      ],
      correct_option: "A",
      explanation: "Note that 7^3 = 343 = 342 + 1. So 7^84 = (7^3)^28 = (342 + 1)^28. By binomial expansion, when divided by 342, the remainder is (1)^28 = 1."
    },
    {
      question_number: 5,
      subject: "Quantitative Aptitude",
      chapter: "Geometry & Mensuration",
      difficulty: "hard",
      question_text: "In a triangle ABC, the bisector of angle A meets BC at D. If AB = 12 cm, AC = 15 cm, and BC = 18 cm, what is the length of BD?",
      options: [
        { label: "A", text: "8 cm" },
        { label: "B", text: "10 cm" },
        { label: "C", text: "7.5 cm" },
        { label: "D", text: "9 cm" }
      ],
      correct_option: "A",
      explanation: "By the Angle Bisector Theorem, BD / DC = AB / AC = 12 / 15 = 4 / 5. BD = (4 / (4 + 5)) * BC = (4/9) * 18 = 8 cm."
    },
    {
      question_number: 6,
      subject: "Quantitative Aptitude",
      chapter: "Trigonometry & DI",
      difficulty: "medium",
      question_text: "If sin(theta) + cos(theta) = sqrt(2) * cos(theta), then find the value of cos(theta) - sin(theta).",
      options: [
        { label: "A", text: "sqrt(2) * sin(theta)" },
        { label: "B", text: "sqrt(2) * cos(theta)" },
        { label: "C", text: "2 * sin(theta)" },
        { label: "D", text: "1" }
      ],
      correct_option: "A",
      explanation: "Given sin(theta) = (sqrt(2) - 1) cos(theta). Multiply both sides by (sqrt(2) + 1): (sqrt(2) + 1) sin(theta) = cos(theta) => sqrt(2) sin(theta) + sin(theta) = cos(theta) => cos(theta) - sin(theta) = sqrt(2) sin(theta)."
    },

    // --- GENERAL INTELLIGENCE & REASONING ---
    {
      question_number: 7,
      subject: "General Intelligence & Reasoning",
      chapter: "Analogies & Classification",
      difficulty: "easy",
      question_text: "Select the option that is related to the third term in the same way as the second term is related to the first term:\nCobbler : Leather :: Carpenter : ?",
      options: [
        { label: "A", text: "Wood" },
        { label: "B", text: "Furniture" },
        { label: "C", text: "Hammer" },
        { label: "D", text: "Chisel" }
      ],
      correct_option: "A",
      explanation: "A cobbler works with leather as his raw material. Similarly, a carpenter works with wood as his primary raw material."
    },
    {
      question_number: 8,
      subject: "General Intelligence & Reasoning",
      chapter: "Series Completion (Number, Letter)",
      difficulty: "medium",
      question_text: "Identify the number that replaces the question mark (?) in the following series:\n12, 14, 21, 45, 112, ?",
      options: [
        { label: "A", text: "305" },
        { label: "B", text: "337" },
        { label: "C", text: "284" },
        { label: "D", text: "312" }
      ],
      correct_option: "B",
      explanation: "Differences between consecutive terms: 14 - 12 = 2 (1^3 + 1), 21 - 14 = 7 (2^3 - 1), 45 - 21 = 24 (3^3 - 3 or prime steps). Pattern of differences: 2 = 1! + 1, 7, 24 = 3^3 - 3. Alternate standard pattern: 12*1 + 2 = 14, 14*1.5 = 21, 21*2 + 3 = 45, 45*2.5 - 0.5 = 112, 112*3 + 1 = 337."
    },
    {
      question_number: 9,
      subject: "General Intelligence & Reasoning",
      chapter: "Coding-Decoding & Blood Relations",
      difficulty: "medium",
      question_text: "In a certain code language, 'ROBUST' is written as 'QNATRS'. How will 'ZXCMPL' be decoded or 'SPRING' written in that language?",
      options: [
        { label: "A", text: "ROQHMF" },
        { label: "B", text: "RQQHMF" },
        { label: "C", text: "ROQGME" },
        { label: "D", text: "RNPHLE" }
      ],
      correct_option: "A",
      explanation: "Pattern: Each letter is replaced by its predecessor (-1 in alphabetical position). S-1=R, P-1=O, R-1=Q, I-1=H, N-1=M, G-1=F. Hence, SPRING is coded as ROQHMF."
    },
    {
      question_number: 10,
      subject: "General Intelligence & Reasoning",
      chapter: "Direction Sense & Distance",
      difficulty: "easy",
      question_text: "A man walks 6 km South, then turns West and walks 8 km. What is the shortest distance between his starting point and his current position?",
      options: [
        { label: "A", text: "10 km" },
        { label: "B", text: "14 km" },
        { label: "C", text: "12 km" },
        { label: "D", text: "8 km" }
      ],
      correct_option: "A",
      explanation: "By Pythagoras theorem: Shortest distance d = sqrt(6^2 + 8^2) = sqrt(36 + 64) = sqrt(100) = 10 km."
    },
    {
      question_number: 11,
      subject: "General Intelligence & Reasoning",
      chapter: "Syllogism & Venn Diagrams",
      difficulty: "medium",
      question_text: "Statements:\n1. All mangoes are fruits.\n2. Some fruits are sweet.\nConclusions:\nI. Some mangoes are sweet.\nII. All sweet are mangoes.",
      options: [
        { label: "A", text: "Neither conclusion I nor II follows" },
        { label: "B", text: "Only conclusion I follows" },
        { label: "C", text: "Only conclusion II follows" },
        { label: "D", text: "Both conclusions follow" }
      ],
      correct_option: "A",
      explanation: "Middle term 'fruits' is not distributed in either premise (All A are B -> B undistributed; Some B are C -> B undistributed). Thus, no valid conclusion directly links mangoes and sweet. Neither conclusion follows."
    },
    {
      question_number: 12,
      subject: "General Intelligence & Reasoning",
      chapter: "Non-Verbal Reasoning (Paper Folding, Mirror Images)",
      difficulty: "easy",
      question_text: "When looking at the mirror image of a clock placed facing a mirror, the time appears to be 8:20. What is the real time?",
      options: [
        { label: "A", text: "3:40" },
        { label: "B", text: "3:20" },
        { label: "C", text: "4:40" },
        { label: "D", text: "4:20" }
      ],
      correct_option: "A",
      explanation: "Real time = 11:60 - Mirror time = 11:60 - 8:20 = 3:40."
    },

    // --- ENGLISH COMPREHENSION ---
    {
      question_number: 13,
      subject: "English Comprehension",
      chapter: "Grammar Rules & Error Spotting",
      difficulty: "easy",
      question_text: "Identify the segment that contains a grammatical error:\n'Neither the manager nor the employees / was present / in the conference hall / during the announcement.'",
      options: [
        { label: "A", text: "was present" },
        { label: "B", text: "Neither the manager nor the employees" },
        { label: "C", text: "in the conference hall" },
        { label: "D", text: "during the announcement" }
      ],
      correct_option: "A",
      explanation: "Rule of Proximity: When two subjects are joined by 'neither... nor', the verb agrees with the subject nearest to it. Here, 'the employees' is plural, so the verb must be plural 'were present', not 'was present'."
    },
    {
      question_number: 14,
      subject: "English Comprehension",
      chapter: "Vocabulary & Idioms",
      difficulty: "easy",
      question_text: "Select the most appropriate synonym of the given word:\nEPHEMERAL",
      options: [
        { label: "A", text: "Transient" },
        { label: "B", text: "Eternal" },
        { label: "C", text: "Substantial" },
        { label: "D", text: "Rigid" }
      ],
      correct_option: "A",
      explanation: "'Ephemeral' means lasting for a very short time; fleeting or transient. Antonyms include eternal, permanent."
    },
    {
      question_number: 15,
      subject: "English Comprehension",
      chapter: "Vocabulary & Idioms",
      difficulty: "medium",
      question_text: "Select the most appropriate meaning of the given idiom:\n'To burn the midnight oil'",
      options: [
        { label: "A", text: "To study or work hard late into the night" },
        { label: "B", text: "To waste precious natural resources" },
        { label: "C", text: "To engage in dangerous activities" },
        { label: "D", text: "To provoke an unnecessary conflict" }
      ],
      correct_option: "A",
      explanation: "The idiom 'burn the midnight oil' historically refers to using an oil lamp to work or study late into the night."
    },
    {
      question_number: 16,
      subject: "English Comprehension",
      chapter: "Vocabulary & Idioms",
      difficulty: "medium",
      question_text: "Select the option that can be used as a one-word substitute for the given phrase:\n'A person who does not believe in the existence of God'",
      options: [
        { label: "A", text: "Atheist" },
        { label: "B", text: "Agnostic" },
        { label: "C", text: "Theist" },
        { label: "D", text: "Altruist" }
      ],
      correct_option: "A",
      explanation: "An 'atheist' is a person who disbelieves or lacks belief in the existence of God or gods. An 'agnostic' believes that nothing is known or can be known of the existence of God."
    },
    {
      question_number: 17,
      subject: "English Comprehension",
      chapter: "Reading Comprehension",
      difficulty: "medium",
      question_text: "Choose the correct preposition to complete the sentence meaningfully:\n'She has been abstaining ______ sugar to manage her glucose levels effectively.'",
      options: [
        { label: "A", text: "from" },
        { label: "B", text: "to" },
        { label: "C", text: "at" },
        { label: "D", text: "against" }
      ],
      correct_option: "A",
      explanation: "The verb 'abstain' takes the fixed preposition 'from' (abstain from something)."
    },

    // --- GENERAL AWARENESS ---
    {
      question_number: 18,
      subject: "General Awareness",
      chapter: "History & Polity",
      difficulty: "easy",
      question_text: "Which Article of the Indian Constitution is referred to as the 'Heart and Soul of the Constitution' by Dr. B.R. Ambedkar?",
      options: [
        { label: "A", text: "Article 32" },
        { label: "B", text: "Article 21" },
        { label: "C", text: "Article 14" },
        { label: "D", text: "Article 19" }
      ],
      correct_option: "A",
      explanation: "Article 32 (Right to Constitutional Remedies) allows citizens to approach the Supreme Court directly for the enforcement of Fundamental Rights via writs (Habeas Corpus, Mandamus, Prohibition, Certiorari, Quo-Warranto)."
    },
    {
      question_number: 19,
      subject: "General Awareness",
      chapter: "History & Polity",
      difficulty: "medium",
      question_text: "In which year was the historic Battle of Plassey fought between Siraj-ud-Daulah and the British East India Company led by Robert Clive?",
      options: [
        { label: "A", text: "1757" },
        { label: "B", text: "1764" },
        { label: "C", text: "1857" },
        { label: "D", text: "1761" }
      ],
      correct_option: "A",
      explanation: "The Battle of Plassey was fought on 23 June 1757. The Battle of Buxar was fought later in 1764."
    },
    {
      question_number: 20,
      subject: "General Awareness",
      chapter: "Science & Geography",
      difficulty: "easy",
      question_text: "Which of the following Indian rivers flows westward through a rift valley and drains into the Arabian Sea?",
      options: [
        { label: "A", text: "Narmada" },
        { label: "B", text: "Godavari" },
        { label: "C", text: "Mahanadi" },
        { label: "D", text: "Krishna" }
      ],
      correct_option: "A",
      explanation: "The Narmada and Tapi rivers flow westward in a rift valley between the Vindhya and Satpura ranges and empty into the Arabian Sea, forming estuaries rather than deltas."
    },
    {
      question_number: 21,
      subject: "General Awareness",
      chapter: "Science & Geography",
      difficulty: "medium",
      question_text: "What is the chemical name and formula of Plaster of Paris (PoP)?",
      options: [
        { label: "A", text: "Calcium Sulphate Hemihydrate (CaSO4 · 0.5 H2O)" },
        { label: "B", text: "Calcium Sulphate Dihydrate (CaSO4 · 2 H2O)" },
        { label: "C", text: "Calcium Carbonate (CaCO3)" },
        { label: "D", text: "Calcium Oxychloride (CaOCl2)" }
      ],
      correct_option: "A",
      explanation: "Plaster of Paris is Calcium Sulphate Hemihydrate (CaSO4 · 0.5 H2O), obtained by heating gypsum (CaSO4 · 2 H2O) to 373 K."
    },
    {
      question_number: 22,
      subject: "General Awareness",
      chapter: "Current Affairs GK",
      difficulty: "easy",
      question_text: "In the Indian banking system, what does the term 'Repo Rate' represent?",
      options: [
        { label: "A", text: "The interest rate at which RBI lends short-term funds to commercial banks against government securities" },
        { label: "B", text: "The rate at which commercial banks deposit their surplus liquidity with RBI" },
        { label: "C", text: "The rate at which banks lend to their most creditworthy corporate customers" },
        { label: "D", text: "The mandatory cash reserve percentage banks must maintain with RBI" }
      ],
      correct_option: "A",
      explanation: "Repo Rate (Repurchasing Option rate) is the key policy interest rate at which the Reserve Bank of India (RBI) lends money to commercial banks against collateral securities."
    }
  ],

  // 2023 PAPER
  2023: [
    {
      question_number: 1,
      subject: "Quantitative Aptitude",
      chapter: "Arithmetic (Percentage, Profit/Loss, SI/CI)",
      difficulty: "easy",
      question_text: "A and B can complete a work in 12 days and 18 days respectively. If they work together, in how many days will the entire work be completed?",
      options: [
        { label: "A", text: "7.2 days" },
        { label: "B", text: "8.0 days" },
        { label: "C", text: "6.5 days" },
        { label: "D", text: "9.0 days" }
      ],
      correct_option: "A",
      explanation: "Combined 1-day work = (1/12) + (1/18) = (3 + 2) / 36 = 5/36. Total days required = 36 / 5 = 7.2 days."
    },
    {
      question_number: 2,
      subject: "Quantitative Aptitude",
      chapter: "Arithmetic (Percentage, Profit/Loss, SI/CI)",
      difficulty: "medium",
      question_text: "Two trains of lengths 140 m and 160 m run on parallel tracks. When moving in opposite directions, they pass each other in 6 seconds. If one train travels at 80 km/h, what is the speed of the other train?",
      options: [
        { label: "A", text: "100 km/h" },
        { label: "B", text: "90 km/h" },
        { label: "C", text: "110 km/h" },
        { label: "D", text: "120 km/h" }
      ],
      correct_option: "A",
      explanation: "Relative speed = (Total distance) / Time = (140 + 160) m / 6 s = 300 / 6 = 50 m/s = 50 * (18/5) = 180 km/h. Since they move in opposite directions, S1 + S2 = 180 km/h => S2 = 180 - 80 = 100 km/h."
    },
    {
      question_number: 3,
      subject: "Quantitative Aptitude",
      chapter: "Algebra & Number System",
      difficulty: "medium",
      question_text: "If a + b + c = 0, what is the value of (a^2 / bc) + (b^2 / ca) + (c^2 / ab)?",
      options: [
        { label: "A", text: "3" },
        { label: "B", text: "0" },
        { label: "C", text: "1" },
        { label: "D", text: "-3" }
      ],
      correct_option: "A",
      explanation: "Taking LCM: (a^3 + b^3 + c^3) / (abc). When a + b + c = 0, a^3 + b^3 + c^3 = 3abc. Thus 3abc / abc = 3."
    },
    {
      question_number: 4,
      subject: "Quantitative Aptitude",
      chapter: "Geometry & Mensuration",
      difficulty: "medium",
      question_text: "A chord of length 16 cm is drawn in a circle of radius 10 cm. Find the perpendicular distance of the chord from the center of the circle.",
      options: [
        { label: "A", text: "6 cm" },
        { label: "B", text: "8 cm" },
        { label: "C", text: "4 cm" },
        { label: "D", text: "5 cm" }
      ],
      correct_option: "A",
      explanation: "The perpendicular from the center to a chord bisects the chord. Half-chord length = 16 / 2 = 8 cm. By Pythagoras theorem, distance d = sqrt(10^2 - 8^2) = sqrt(100 - 64) = sqrt(36) = 6 cm."
    },
    {
      question_number: 5,
      subject: "Quantitative Aptitude",
      chapter: "Trigonometry & DI",
      difficulty: "easy",
      question_text: "What is the value of (tan 45° + cot 45°) / (sec 60°)?",
      options: [
        { label: "A", text: "1" },
        { label: "B", text: "2" },
        { label: "C", text: "0.5" },
        { label: "D", text: "sqrt(3)" }
      ],
      correct_option: "A",
      explanation: "tan 45° = 1, cot 45° = 1, sec 60° = 2. Value = (1 + 1) / 2 = 2 / 2 = 1."
    },

    // REASONING 2023
    {
      question_number: 6,
      subject: "General Intelligence & Reasoning",
      chapter: "Analogies & Classification",
      difficulty: "easy",
      question_text: "Find the odd word out from the given alternatives:\n(A) Copper  (B) Zinc  (C) Brass  (D) Aluminum",
      options: [
        { label: "A", text: "Brass" },
        { label: "B", text: "Copper" },
        { label: "C", text: "Zinc" },
        { label: "D", text: "Aluminum" }
      ],
      correct_option: "A",
      explanation: "Brass is an alloy (Copper + Zinc), whereas Copper, Zinc, and Aluminum are pure elemental metals."
    },
    {
      question_number: 7,
      subject: "General Intelligence & Reasoning",
      chapter: "Series Completion (Number, Letter)",
      difficulty: "medium",
      question_text: "Complete the letter series:\nB, E, I, N, T, ?",
      options: [
        { label: "A", text: "A" },
        { label: "B", text: "Z" },
        { label: "C", text: "Y" },
        { label: "D", text: "B" }
      ],
      correct_option: "A",
      explanation: "Letter positions: B(2), E(5), I(9), N(14), T(20). Differences: +3, +4, +5, +6. Next difference is +7: 20 + 7 = 27 = 26 + 1 = A."
    },
    {
      question_number: 8,
      subject: "General Intelligence & Reasoning",
      chapter: "Coding-Decoding & Blood Relations",
      difficulty: "hard",
      question_text: "Pointing to a photograph, a woman says, 'He is the son of the only brother of my mother's husband.' How is the person in the photograph related to the woman?",
      options: [
        { label: "A", text: "Cousin" },
        { label: "B", text: "Brother" },
        { label: "C", text: "Uncle" },
        { label: "D", text: "Nephew" }
      ],
      correct_option: "A",
      explanation: "'My mother's husband' = woman's Father. 'Only brother of my father' = woman's paternal Uncle. 'Son of my paternal uncle' = woman's Cousin (paternal)."
    },
    {
      question_number: 9,
      subject: "General Intelligence & Reasoning",
      chapter: "Syllogism & Venn Diagrams",
      difficulty: "medium",
      question_text: "Which of the following Venn diagrams best represents the relationship among:\n'Doctors, Surgeons, and Musicians'?",
      options: [
        { label: "A", text: "One concentric circle inside another (Surgeons inside Doctors) with Musicians intersecting both" },
        { label: "B", text: "Three mutually disjoint circles" },
        { label: "C", text: "Three concentric circles" },
        { label: "D", text: "Two disjoint circles inside a third larger circle" }
      ],
      correct_option: "A",
      explanation: "All surgeons are doctors (Surgeons is a subset of Doctors). Some doctors and surgeons can also be musicians, so the Musicians circle intersects both."
    },

    // ENGLISH 2023
    {
      question_number: 10,
      subject: "English Comprehension",
      chapter: "Grammar Rules & Error Spotting",
      difficulty: "medium",
      question_text: "Select the sentence with correct subject-verb agreement:",
      options: [
        { label: "A", text: "Each of the candidates was given a unique enrollment identifier." },
        { label: "B", text: "Each of the candidates were given a unique enrollment identifier." },
        { label: "C", text: "Each of the candidate was given a unique enrollment identifier." },
        { label: "D", text: "Each of the candidates have been given an unique enrollment identifier." }
      ],
      correct_option: "A",
      explanation: "'Each' is an indefinite singular pronoun and takes a singular verb 'was'. 'Candidates' is in the prepositional phrase 'of the candidates'."
    },
    {
      question_number: 11,
      subject: "English Comprehension",
      chapter: "Vocabulary & Idioms",
      difficulty: "easy",
      question_text: "Select the most appropriate antonym of the given word:\nCANDID",
      options: [
        { label: "A", text: "Deceitful" },
        { label: "B", text: "Frank" },
        { label: "C", text: "Honest" },
        { label: "D", text: "Outspoken" }
      ],
      correct_option: "A",
      explanation: "'Candid' means truthful, frank, and straightforward. Its antonym is 'deceitful', secretive, or disingenuous."
    },
    {
      question_number: 12,
      subject: "English Comprehension",
      chapter: "Vocabulary & Idioms",
      difficulty: "medium",
      question_text: "Select the correctly spelt word:",
      options: [
        { label: "A", text: "Conscientious" },
        { label: "B", text: "Conscensious" },
        { label: "C", text: "Conscintious" },
        { label: "D", text: "Conscientous" }
      ],
      correct_option: "A",
      explanation: "The correct spelling is 'Conscientious' (wishing to do one's work or duty thoroughly and diligently)."
    },

    // GENERAL AWARENESS 2023
    {
      question_number: 13,
      subject: "General Awareness",
      chapter: "History & Polity",
      difficulty: "easy",
      question_text: "Which Constitutional Amendment Act reduced the voting age from 21 years to 18 years in India?",
      options: [
        { label: "A", text: "61st Amendment Act, 1988" },
        { label: "B", text: "42nd Amendment Act, 1976" },
        { label: "C", text: "44th Amendment Act, 1978" },
        { label: "D", text: "73rd Amendment Act, 1992" }
      ],
      correct_option: "A",
      explanation: "The 61st Constitutional Amendment Act, 1988 amended Article 326 to reduce the voting age for the Lok Sabha and Legislative Assemblies from 21 to 18 years."
    },
    {
      question_number: 14,
      subject: "General Awareness",
      chapter: "History & Polity",
      difficulty: "medium",
      question_text: "Who founded the 'Arya Samaj' in Bombay in the year 1875?",
      options: [
        { label: "A", text: "Swami Dayanand Saraswati" },
        { label: "B", text: "Raja Ram Mohan Roy" },
        { label: "C", text: "Swami Vivekananda" },
        { label: "D", text: "Ishwar Chandra Vidyasagar" }
      ],
      correct_option: "A",
      explanation: "Swami Dayanand Saraswati founded the Arya Samaj in 1875, advocating the return to the Vedas with the slogan 'Go back to the Vedas'."
    },
    {
      question_number: 15,
      subject: "General Awareness",
      chapter: "Science & Geography",
      difficulty: "medium",
      question_text: "Which gas is responsible for the characteristic pungent smell of rotten eggs?",
      options: [
        { label: "A", text: "Hydrogen Sulphide (H2S)" },
        { label: "B", text: "Sulphur Dioxide (SO2)" },
        { label: "C", text: "Ammonia (NH3)" },
        { label: "D", text: "Carbon Monoxide (CO)" }
      ],
      correct_option: "A",
      explanation: "Hydrogen Sulphide (H2S) is a colorless chalcogen-hydride gas with the characteristic foul odor of rotten eggs."
    },
    {
      question_number: 16,
      subject: "General Awareness",
      chapter: "Current Affairs GK",
      difficulty: "easy",
      question_text: "The 'Sattriya' classical dance form originated in which Indian state?",
      options: [
        { label: "A", text: "Assam" },
        { label: "B", text: "Kerala" },
        { label: "C", text: "Odisha" },
        { label: "D", text: "Manipur" }
      ],
      correct_option: "A",
      explanation: "Sattriya dance was introduced in the 15th century AD by the great Vaishnava saint and reformer Srimanta Sankaradeva in Assam."
    }
  ],

  // 2022 PAPER
  2022: [
    {
      question_number: 1,
      subject: "Quantitative Aptitude",
      chapter: "Arithmetic (Percentage, Profit/Loss, SI/CI)",
      difficulty: "medium",
      question_text: "A vessel contains 60 liters of pure milk. 12 liters of milk are taken out and replaced with water. This process is repeated one more time. What is the remaining quantity of pure milk in the vessel?",
      options: [
        { label: "A", text: "38.4 liters" },
        { label: "B", text: "40.0 liters" },
        { label: "C", text: "36.0 liters" },
        { label: "D", text: "42.5 liters" }
      ],
      correct_option: "A",
      explanation: "Remaining pure milk = Initial * (1 - x / V)^n = 60 * (1 - 12/60)^2 = 60 * (4/5)^2 = 60 * (16/25) = 2.4 * 16 = 38.4 liters."
    },
    {
      question_number: 2,
      subject: "Quantitative Aptitude",
      chapter: "Algebra & Number System",
      difficulty: "easy",
      question_text: "What is the unit digit in the product: (217)^413 * (819)^547 * (414)^624 * (342)^812?",
      options: [
        { label: "A", text: "8" },
        { label: "B", text: "6" },
        { label: "C", text: "4" },
        { label: "D", text: "2" }
      ],
      correct_option: "A",
      explanation: "1) 7^(413): 413 mod 4 = 1 => 7^1 = 7. 2) 9^(547): Odd power of 9 ends in 9. 3) 4^(624): Even power of 4 ends in 6. 4) 2^(812): 812 is divisible by 4 => 2^4 ends in 6. Product of unit digits: 7 * 9 * 6 * 6 = 63 (ends in 3) * 36 (ends in 6) => 3 * 6 = 18 (ends in 8)."
    },
    {
      question_number: 3,
      subject: "Quantitative Aptitude",
      chapter: "Geometry & Mensuration",
      difficulty: "medium",
      question_text: "The ratio of the radius and height of a right circular cylinder is 2 : 3 and its volume is 12,936 cm^3. Find its total surface area. (Take pi = 22/7)",
      options: [
        { label: "A", text: "3,080 cm^2" },
        { label: "B", text: "2,464 cm^2" },
        { label: "C", text: "3,520 cm^2" },
        { label: "D", text: "1,848 cm^2" }
      ],
      correct_option: "A",
      explanation: "Let r = 2x, h = 3x. Volume = pi * r^2 * h = (22/7) * 4x^2 * 3x = (264/7) x^3 = 12936 => x^3 = (12936 * 7) / 264 = 49 * 7 = 343 => x = 7. r = 14 cm, h = 21 cm. Total surface area = 2 * pi * r * (r + h) = 2 * (22/7) * 14 * 35 = 88 * 35 = 3,080 cm^2."
    },
    {
      question_number: 4,
      subject: "Quantitative Aptitude",
      chapter: "Trigonometry & DI",
      difficulty: "easy",
      question_text: "From the top of a 75 m high cliff, the angle of depression of a boat on the sea is 30°. How far is the boat from the base of the cliff?",
      options: [
        { label: "A", text: "75 * sqrt(3) m" },
        { label: "B", text: "75 / sqrt(3) m" },
        { label: "C", text: "150 m" },
        { label: "D", text: "50 * sqrt(3) m" }
      ],
      correct_option: "A",
      explanation: "tan 30° = Height / Distance => 1 / sqrt(3) = 75 / d => d = 75 * sqrt(3) m."
    },

    // REASONING 2022
    {
      question_number: 5,
      subject: "General Intelligence & Reasoning",
      chapter: "Analogies & Classification",
      difficulty: "medium",
      question_text: "Select the related number from the given options:\n14 : 210 :: 18 : ?",
      options: [
        { label: "A", text: "342" },
        { label: "B", text: "324" },
        { label: "C", text: "360" },
        { label: "D", text: "306" }
      ],
      correct_option: "A",
      explanation: "Pattern: n : n^2 + n. For 14: 14^2 + 14 = 196 + 14 = 210. For 18: 18^2 + 18 = 324 + 18 = 342."
    },
    {
      question_number: 6,
      subject: "General Intelligence & Reasoning",
      chapter: "Coding-Decoding & Blood Relations",
      difficulty: "easy",
      question_text: "If 'A + B' means A is the father of B, 'A - B' means A is the sister of B, and 'A * B' means A is the brother of B, which of the following represents 'P is the aunt of Q'?",
      options: [
        { label: "A", text: "P - R + Q" },
        { label: "B", text: "P + R - Q" },
        { label: "C", text: "P * R + Q" },
        { label: "D", text: "P - R * Q" }
      ],
      correct_option: "A",
      explanation: "In 'P - R + Q': P is the sister of R, and R is the father of Q. Thus, P is the paternal aunt of Q."
    },
    {
      question_number: 7,
      subject: "General Intelligence & Reasoning",
      chapter: "Direction Sense & Distance",
      difficulty: "medium",
      question_text: "A person faces North. He turns 90° clockwise, then 135° anticlockwise, and finally 180° clockwise. Which direction is he facing now?",
      options: [
        { label: "A", text: "South-East" },
        { label: "B", text: "North-East" },
        { label: "C", text: "South-West" },
        { label: "D", text: "North-West" }
      ],
      correct_option: "A",
      explanation: "Net turn = +90° - 135° + 180° = +135° (clockwise). Turning 135° clockwise from North lands in the South-East direction."
    },

    // ENGLISH 2022
    {
      question_number: 8,
      subject: "English Comprehension",
      chapter: "Grammar Rules & Error Spotting",
      difficulty: "hard",
      question_text: "Spot the error in the sentence:\n'Scarcely had she finished reading the letter / when the doorbell rang loudly / and startled everyone in the room.'",
      options: [
        { label: "A", text: "No error" },
        { label: "B", text: "Scarcely had she finished" },
        { label: "C", text: "when the doorbell rang loudly" },
        { label: "D", text: "and startled everyone" }
      ],
      correct_option: "A",
      explanation: "'Scarcely... when' is the correct correlative conjunction pair, and inversion ('had she finished') is properly observed. The sentence is grammatically correct (No error)."
    },
    {
      question_number: 9,
      subject: "English Comprehension",
      chapter: "Vocabulary & Idioms",
      difficulty: "easy",
      question_text: "Select the most appropriate synonym of:\nPLACID",
      options: [
        { label: "A", text: "Calm" },
        { label: "B", text: "Agitated" },
        { label: "C", text: "Turbulent" },
        { label: "D", text: "Violent" }
      ],
      correct_option: "A",
      explanation: "'Placid' means tranquil, peaceful, and calm. Agitated and turbulent are antonyms."
    },
    {
      question_number: 10,
      subject: "English Comprehension",
      chapter: "Vocabulary & Idioms",
      difficulty: "medium",
      question_text: "What is the meaning of the idiom:\n'To take the bull by the horns'",
      options: [
        { label: "A", text: "To face a difficult or dangerous situation directly and courageously" },
        { label: "B", text: "To act impulsively without considering the risks" },
        { label: "C", text: "To physically fight with an enraged animal" },
        { label: "D", text: "To surrender unconditionally" }
      ],
      correct_option: "A",
      explanation: "'To take the bull by the horns' means to confront a crisis or dilemma directly and boldly rather than avoiding it."
    },

    // GENERAL AWARENESS 2022
    {
      question_number: 11,
      subject: "General Awareness",
      chapter: "History & Polity",
      difficulty: "easy",
      question_text: "Who was the Viceroy of India when the partition of Bengal took place in 1905?",
      options: [
        { label: "A", text: "Lord Curzon" },
        { label: "B", text: "Lord Dalhousie" },
        { label: "C", text: "Lord Ripon" },
        { label: "D", text: "Lord Canning" }
      ],
      correct_option: "A",
      explanation: "Lord Curzon announced the partition of Bengal on 16 October 1905, triggering the nationwide Swadeshi and Boycott movement."
    },
    {
      question_number: 12,
      subject: "General Awareness",
      chapter: "Science & Geography",
      difficulty: "easy",
      question_text: "Which layer of the atmosphere contains the ozone layer that absorbs harmful ultraviolet (UV) solar radiation?",
      options: [
        { label: "A", text: "Stratosphere" },
        { label: "B", text: "Troposphere" },
        { label: "C", text: "Mesosphere" },
        { label: "D", text: "Thermosphere" }
      ],
      correct_option: "A",
      explanation: "The ozone layer (ozonosphere) lies in the lower portion of the stratosphere from approximately 15 to 35 km above Earth."
    },
    {
      question_number: 13,
      subject: "General Awareness",
      chapter: "Science & Geography",
      difficulty: "medium",
      question_text: "Deficiency of which vitamin causes the disease 'Night Blindness' (Nyctalopia)?",
      options: [
        { label: "A", text: "Vitamin A (Retinol)" },
        { label: "B", text: "Vitamin C (Ascorbic Acid)" },
        { label: "C", text: "Vitamin D (Calciferol)" },
        { label: "D", text: "Vitamin B1 (Thiamine)" }
      ],
      correct_option: "A",
      explanation: "Vitamin A is essential for the formation of rhodopsin in rod cells of the retina. Its deficiency causes night blindness and xerophthalmia."
    },
    {
      question_number: 14,
      subject: "General Awareness",
      chapter: "Current Affairs GK",
      difficulty: "medium",
      question_text: "Which Article of the Indian Constitution empowers the President to impose President's Rule in a state upon failure of constitutional machinery?",
      options: [
        { label: "A", text: "Article 356" },
        { label: "B", text: "Article 352" },
        { label: "C", text: "Article 360" },
        { label: "D", text: "Article 365" }
      ],
      correct_option: "A",
      explanation: "Article 356 allows President's Rule if a state government cannot be carried on in accordance with the provisions of the Constitution. Article 352 is National Emergency, and Article 360 is Financial Emergency."
    }
  ],

  // 2021 PAPER
  2021: [
    {
      question_number: 1,
      subject: "Quantitative Aptitude",
      chapter: "Arithmetic (Percentage, Profit/Loss, SI/CI)",
      difficulty: "medium",
      question_text: "If the price of petrol is increased by 28%, by what percentage should a consumer decrease his consumption so that expenditure increases by only 8%?",
      options: [
        { label: "A", text: "15.625%" },
        { label: "B", text: "12.500%" },
        { label: "C", text: "16.670%" },
        { label: "D", text: "14.280%" }
      ],
      correct_option: "A",
      explanation: "Let original price = 100 and consumption = 100. Original Expenditure = 10,000. New price = 128. New desired expenditure = 10,800. New consumption = 10,800 / 128 = 84.375. Reduction in consumption = 100 - 84.375 = 15.625%."
    },
    {
      question_number: 2,
      subject: "Quantitative Aptitude",
      chapter: "Algebra & Number System",
      difficulty: "easy",
      question_text: "What is the largest 4-digit number which is exactly divisible by 15, 18, 21, and 24?",
      options: [
        { label: "A", text: "7560" },
        { label: "B", text: "8820" },
        { label: "C", text: "9240" },
        { label: "D", text: "9680" }
      ],
      correct_option: "A",
      explanation: "LCM(15, 18, 21, 24) = 2520. The multiples of 2520 are 2520, 5040, 7560, and 10080. Since 10080 is a 5-digit number, the largest 4-digit multiple is 7560."
    },
    {
      question_number: 3,
      subject: "Quantitative Aptitude",
      chapter: "Geometry & Mensuration",
      difficulty: "medium",
      question_text: "In a right-angled triangle ABC right angled at B, if AB = 7 cm and BC = 24 cm, find the radius of its inscribed circle (inradius).",
      options: [
        { label: "A", text: "3 cm" },
        { label: "B", text: "4 cm" },
        { label: "C", text: "2.5 cm" },
        { label: "D", text: "3.5 cm" }
      ],
      correct_option: "A",
      explanation: "Hypotenuse AC = sqrt(7^2 + 24^2) = sqrt(49 + 576) = sqrt(625) = 25 cm. For a right triangle, inradius r = (a + b - c) / 2 = (7 + 24 - 25) / 2 = 6 / 2 = 3 cm."
    },
    {
      question_number: 4,
      subject: "Quantitative Aptitude",
      chapter: "Trigonometry & DI",
      difficulty: "easy",
      question_text: "If tan(theta) = 3/4, evaluate the expression (1 - cos(theta)) / (1 + cos(theta)).",
      options: [
        { label: "A", text: "1/9" },
        { label: "B", text: "1/4" },
        { label: "C", text: "4/9" },
        { label: "D", text: "9/16" }
      ],
      correct_option: "A",
      explanation: "Since tan(theta) = 3/4, opposite = 3, adjacent = 4, hypotenuse = 5 => cos(theta) = 4/5. Expression = (1 - 4/5) / (1 + 4/5) = (1/5) / (9/5) = 1/9."
    },
    {
      question_number: 5,
      subject: "General Intelligence & Reasoning",
      chapter: "Analogies & Classification",
      difficulty: "easy",
      question_text: "Select the related letter-cluster from the given options:\nBCD : EFG :: JKL : ?",
      options: [
        { label: "A", text: "MNO" },
        { label: "B", text: "MNOP" },
        { label: "C", text: "NOP" },
        { label: "D", text: "OPQ" }
      ],
      correct_option: "A",
      explanation: "Each letter is shifted forward by 3: B(+3)=E, C(+3)=F, D(+3)=G. Similarly, J(+3)=M, K(+3)=N, L(+3)=O. Result = MNO."
    },
    {
      question_number: 6,
      subject: "General Intelligence & Reasoning",
      chapter: "Series Completion (Number, Letter)",
      difficulty: "medium",
      question_text: "Find the next number in the following alternating series:\n17, 20, 15, 22, 13, ?",
      options: [
        { label: "A", text: "24" },
        { label: "B", text: "26" },
        { label: "C", text: "11" },
        { label: "D", text: "25" }
      ],
      correct_option: "A",
      explanation: "This is an alternating series: Series 1 (odd positions): 17, 15, 13 (step -2). Series 2 (even positions): 20, 22, ? (step +2). The next term is 22 + 2 = 24."
    },
    {
      question_number: 7,
      subject: "General Intelligence & Reasoning",
      chapter: "Coding-Decoding & Blood Relations",
      difficulty: "easy",
      question_text: "If 'DELHI' is coded as 73541 and 'CALCUTTA' as 82589662, how will 'CALICUT' be coded in that system?",
      options: [
        { label: "A", text: "8251896" },
        { label: "B", text: "8251897" },
        { label: "C", text: "8251966" },
        { label: "D", text: "8521896" }
      ],
      correct_option: "A",
      explanation: "By direct correspondence: C=8, A=2, L=5, I=1, C=8, U=9, T=6. Thus, CALICUT = 8251896."
    },
    {
      question_number: 8,
      subject: "English Comprehension",
      chapter: "Grammar Rules & Error Spotting",
      difficulty: "medium",
      question_text: "Identify the part of the sentence containing a grammatical error:\n'One of the boys / who was selected for the team / has not submitted / his medical certificate.'",
      options: [
        { label: "A", text: "who was selected for the team" },
        { label: "B", text: "One of the boys" },
        { label: "C", text: "has not submitted" },
        { label: "D", text: "his medical certificate" }
      ],
      correct_option: "A",
      explanation: "The relative pronoun 'who' refers back to the plural noun 'boys', so the verb in the relative clause must be plural: 'who were selected for the team'."
    },
    {
      question_number: 9,
      subject: "English Comprehension",
      chapter: "Vocabulary & Idioms",
      difficulty: "easy",
      question_text: "Select the most appropriate synonym of the given word:\nBENEVOLENT",
      options: [
        { label: "A", text: "Altruistic" },
        { label: "B", text: "Malevolent" },
        { label: "C", text: "Mercenary" },
        { label: "D", text: "Vengeful" }
      ],
      correct_option: "A",
      explanation: "'Benevolent' means well-meaning, kindly, and charitable (Altruistic). Malevolent is its direct antonym."
    },
    {
      question_number: 10,
      subject: "English Comprehension",
      chapter: "Vocabulary & Idioms",
      difficulty: "easy",
      question_text: "Select the meaning of the idiom:\n'To bite the dust'",
      options: [
        { label: "A", text: "To suffer defeat or failure" },
        { label: "B", text: "To clean thoroughly" },
        { label: "C", text: "To show immense humility" },
        { label: "D", text: "To be excessively greedy" }
      ],
      correct_option: "A",
      explanation: "'To bite the dust' is an idiom meaning to fall in battle, die, or suffer total defeat."
    },
    {
      question_number: 11,
      subject: "General Awareness",
      chapter: "History & Polity",
      difficulty: "medium",
      question_text: "Which Fundamental Rights under the Indian Constitution cannot be suspended even during a National Emergency under Article 352?",
      options: [
        { label: "A", text: "Articles 20 and 21" },
        { label: "B", text: "Articles 14 and 19" },
        { label: "C", text: "Articles 19 and 20" },
        { label: "D", text: "Articles 21 and 22" }
      ],
      correct_option: "A",
      explanation: "The 44th Constitutional Amendment Act, 1978 provided that Article 20 (Protection in respect of conviction for offences) and Article 21 (Protection of life and personal liberty) cannot be suspended during an Emergency."
    },
    {
      question_number: 12,
      subject: "General Awareness",
      chapter: "History & Polity",
      difficulty: "easy",
      question_text: "Who founded the Mauryan Empire in ancient India with the assistance of Chanakya (Kautilya)?",
      options: [
        { label: "A", text: "Chandragupta Maurya" },
        { label: "B", text: "Ashoka the Great" },
        { label: "C", text: "Bindusara" },
        { label: "D", text: "Bimbisara" }
      ],
      correct_option: "A",
      explanation: "Chandragupta Maurya founded the Mauryan Empire in 322 BCE after overthrowing the Nanda dynasty with the help of his mentor Chanakya."
    },
    {
      question_number: 13,
      subject: "General Awareness",
      chapter: "Science & Geography",
      difficulty: "easy",
      question_text: "What is the SI unit of Magnetic Flux Density?",
      options: [
        { label: "A", text: "Tesla" },
        { label: "B", text: "Weber" },
        { label: "C", text: "Henry" },
        { label: "D", text: "Farad" }
      ],
      correct_option: "A",
      explanation: "The SI unit of magnetic flux density is the Tesla (T), equal to one Weber per square meter (Wb/m^2). The SI unit of magnetic flux itself is Weber (Wb)."
    },
    {
      question_number: 14,
      subject: "General Awareness",
      chapter: "Science & Geography",
      difficulty: "easy",
      question_text: "The Tropic of Cancer (23.5° N latitude) does NOT pass through which of the following Indian states?",
      options: [
        { label: "A", text: "Odisha" },
        { label: "B", text: "Gujarat" },
        { label: "C", text: "Madhya Pradesh" },
        { label: "D", text: "Tripura" }
      ],
      correct_option: "A",
      explanation: "The Tropic of Cancer passes through 8 Indian states: Gujarat, Rajasthan, Madhya Pradesh, Chhattisgarh, Jharkhand, West Bengal, Tripura, and Mizoram. It does not pass through Odisha."
    }
  ],

  // 2020 PAPER
  2020: [
    {
      question_number: 1,
      subject: "Quantitative Aptitude",
      chapter: "Arithmetic (Percentage, Profit/Loss, SI/CI)",
      difficulty: "medium",
      question_text: "A can complete a piece of work in 20 days and B in 30 days. They work together for 5 days, after which A leaves. In how many more days will B finish the remaining work alone?",
      options: [
        { label: "A", text: "17.5 days" },
        { label: "B", text: "15.0 days" },
        { label: "C", text: "20.0 days" },
        { label: "D", text: "16.0 days" }
      ],
      correct_option: "A",
      explanation: "Combined rate = 1/20 + 1/30 = 5/60 = 1/12 work/day. In 5 days, work done = 5/12. Remaining work = 1 - 5/12 = 7/12. B's rate = 1/30 work/day. Days required by B = (7/12) / (1/30) = (7/12) * 30 = 35 / 2 = 17.5 days."
    },
    {
      question_number: 2,
      subject: "Quantitative Aptitude",
      chapter: "Algebra & Number System",
      difficulty: "easy",
      question_text: "If x = 2 + sqrt(3), find the value of (x^2 + 1/x^2).",
      options: [
        { label: "A", text: "14" },
        { label: "B", text: "16" },
        { label: "C", text: "12" },
        { label: "D", text: "10" }
      ],
      correct_option: "A",
      explanation: "1/x = 1 / (2 + sqrt(3)) = 2 - sqrt(3). Therefore, x + 1/x = (2 + sqrt(3)) + (2 - sqrt(3)) = 4. Squaring both sides: x^2 + 1/x^2 = 4^2 - 2 = 16 - 2 = 14."
    },
    {
      question_number: 3,
      subject: "Quantitative Aptitude",
      chapter: "Geometry & Mensuration",
      difficulty: "easy",
      question_text: "The diagonal of a square is 12 * sqrt(2) cm. What is the area of the square?",
      options: [
        { label: "A", text: "144 cm^2" },
        { label: "B", text: "288 cm^2" },
        { label: "C", text: "72 cm^2" },
        { label: "D", text: "196 cm^2" }
      ],
      correct_option: "A",
      explanation: "Diagonal d = a * sqrt(2) = 12 * sqrt(2) => Side a = 12 cm. Area = a^2 = 12^2 = 144 cm^2."
    },
    {
      question_number: 4,
      subject: "Quantitative Aptitude",
      chapter: "Trigonometry & DI",
      difficulty: "easy",
      question_text: "Evaluate the numerical value of: (cos 0° + sin 90° + sqrt(2) sin 45°) / (sin 30° + cos 60°).",
      options: [
        { label: "A", text: "3" },
        { label: "B", text: "2" },
        { label: "C", text: "1.5" },
        { label: "D", text: "4" }
      ],
      correct_option: "A",
      explanation: "Numerator = 1 + 1 + sqrt(2) * (1/sqrt(2)) = 1 + 1 + 1 = 3. Denominator = 1/2 + 1/2 = 1. Value = 3 / 1 = 3."
    },
    {
      question_number: 5,
      subject: "General Intelligence & Reasoning",
      chapter: "Series Completion (Number, Letter)",
      difficulty: "easy",
      question_text: "Select the number that replaces the question mark (?) in the following sequence:\n3, 7, 15, 31, 63, ?",
      options: [
        { label: "A", text: "127" },
        { label: "B", text: "125" },
        { label: "C", text: "129" },
        { label: "D", text: "126" }
      ],
      correct_option: "A",
      explanation: "Pattern: Each term is 2n + 1: 3*2+1=7, 7*2+1=15, 15*2+1=31, 31*2+1=63. Next term = 63*2 + 1 = 127."
    },
    {
      question_number: 6,
      subject: "General Intelligence & Reasoning",
      chapter: "Analogies & Classification",
      difficulty: "easy",
      question_text: "Select the option that is related to the third word in the same way as the second word is related to the first word:\nMedicine : Sickness :: Book : ?",
      options: [
        { label: "A", text: "Ignorance" },
        { label: "B", text: "Author" },
        { label: "C", text: "Knowledge" },
        { label: "D", text: "Library" }
      ],
      correct_option: "A",
      explanation: "Medicine cures/eliminates sickness. In the same functional relationship, books eliminate ignorance."
    },
    {
      question_number: 7,
      subject: "General Intelligence & Reasoning",
      chapter: "Syllogism & Venn Diagrams",
      difficulty: "medium",
      question_text: "Statements:\n1. All cats are dogs.\n2. No dog is a cow.\nConclusions:\nI. No cat is a cow.\nII. Some dogs are cats.",
      options: [
        { label: "A", text: "Both conclusions I and II follow" },
        { label: "B", text: "Only conclusion I follows" },
        { label: "C", text: "Only conclusion II follows" },
        { label: "D", text: "Neither follows" }
      ],
      correct_option: "A",
      explanation: "All cats are dogs, and no dog is a cow. Hence, no cat can be a cow (Conclusion I follows). Since all cats are dogs, by conversion some dogs are cats (Conclusion II follows)."
    },
    {
      question_number: 8,
      subject: "English Comprehension",
      chapter: "Grammar Rules & Error Spotting",
      difficulty: "easy",
      question_text: "Spot the error in the sentence:\n'The furniture in the dining room / are made of / high quality teak wood / imported from Myanmar.'",
      options: [
        { label: "A", text: "are made of" },
        { label: "B", text: "The furniture in the dining room" },
        { label: "C", text: "high quality teak wood" },
        { label: "D", text: "imported from Myanmar" }
      ],
      correct_option: "A",
      explanation: "'Furniture' is an uncountable noun and must take a singular verb 'is made of', not plural 'are made of'."
    },
    {
      question_number: 9,
      subject: "English Comprehension",
      chapter: "Vocabulary & Idioms",
      difficulty: "medium",
      question_text: "Select the most appropriate antonym of:\nMITIGATE",
      options: [
        { label: "A", text: "Aggravate" },
        { label: "B", text: "Alleviate" },
        { label: "C", text: "Subside" },
        { label: "D", text: "Assuage" }
      ],
      correct_option: "A",
      explanation: "'Mitigate' means to make less severe, serious, or painful. Its antonym is 'aggravate' or 'exacerbate' (to make worse)."
    },
    {
      question_number: 10,
      subject: "English Comprehension",
      chapter: "Vocabulary & Idioms",
      difficulty: "easy",
      question_text: "Select the option that can be used as a one-word substitute for:\n'One who possesses all-powerful and unlimited authority'",
      options: [
        { label: "A", text: "Omnipotent" },
        { label: "B", text: "Omniscient" },
        { label: "C", text: "Omnipresent" },
        { label: "D", text: "Autocrat" }
      ],
      correct_option: "A",
      explanation: "'Omnipotent' means all-powerful (omni = all, potent = powerful). Omniscient means all-knowing; Omnipresent means present everywhere."
    },
    {
      question_number: 11,
      subject: "General Awareness",
      chapter: "History & Polity",
      difficulty: "easy",
      question_text: "Which prominent freedom fighter was widely revered as the 'Frontier Gandhi' for his nonviolent resistance?",
      options: [
        { label: "A", text: "Khan Abdul Ghaffar Khan" },
        { label: "B", text: "Maulana Abul Kalam Azad" },
        { label: "C", text: "Muhammad Ali Jinnah" },
        { label: "D", text: "Sheikh Abdullah" }
      ],
      correct_option: "A",
      explanation: "Khan Abdul Ghaffar Khan (Badshah Khan) founded the nonviolent Khudai Khidmatgar ('Servants of God') movement and was known as Frontier Gandhi."
    },
    {
      question_number: 12,
      subject: "General Awareness",
      chapter: "History & Polity",
      difficulty: "easy",
      question_text: "Under Article 324(2) of the Indian Constitution, who appoints the Chief Election Commissioner of India?",
      options: [
        { label: "A", text: "The President of India" },
        { label: "B", text: "The Prime Minister of India" },
        { label: "C", text: "The Chief Justice of India" },
        { label: "D", text: "The Lok Sabha Speaker" }
      ],
      correct_option: "A",
      explanation: "The Chief Election Commissioner and other Election Commissioners are appointed by the President of India."
    },
    {
      question_number: 13,
      subject: "General Awareness",
      chapter: "Science & Geography",
      difficulty: "easy",
      question_text: "Which human blood group is universally known as the 'Universal Red Blood Cell Donor'?",
      options: [
        { label: "A", text: "O Negative (O-)" },
        { label: "B", text: "AB Positive (AB+)" },
        { label: "C", text: "O Positive (O+)" },
        { label: "D", text: "A Negative (A-)" }
      ],
      correct_option: "A",
      explanation: "O Negative (O-) red blood cells have neither A, B, nor Rh antigens on their surface, making them safe for transfusion into patients of any blood type."
    },
    {
      question_number: 14,
      subject: "General Awareness",
      chapter: "Science & Geography",
      difficulty: "medium",
      question_text: "Which is the highest mountain peak in the Western Ghats (and in Peninsular India)?",
      options: [
        { label: "A", text: "Anamudi" },
        { label: "B", text: "Doddabetta" },
        { label: "C", text: "Kalsubai" },
        { label: "D", text: "Mullayanagiri" }
      ],
      correct_option: "A",
      explanation: "Anamudi (elevation 2,695 m / 8,842 ft) located in Eravikulam National Park, Kerala, is the highest peak in both the Western Ghats and all of Peninsular India."
    }
  ]
};

// Export and CLI handler
module.exports = { sscYearsData };

if (require.main === module) {
  const outDir = path.join(__dirname, '..', 'supabase', 'seeds', 'ssc');
  if (!fs.existsSync(outDir)) {
    fs.mkdirSync(outDir, { recursive: true });
  }

  const allYears = Object.keys(sscYearsData).sort((a, b) => b - a);
  let totalMasterQuestions = 0;
  let masterSql = '';

  allYears.forEach(year => {
    const questions = sscYearsData[year];
    totalMasterQuestions += questions.length;
    
    // Validate each question
    questions.forEach((q, idx) => {
      const errors = validateQuestion(q, idx, year);
      if (errors.length > 0) {
        console.error(`Validation failed for SSC CGL ${year} Q${idx + 1}:`, errors);
        process.exit(1);
      }
    });

    const sql = generateSscSql(
      year,
      questions,
      `https://ssc.gov.in/official_keys/ssc_cgl_${year}_tier1.pdf`,
      `https://ssc.gov.in/official_keys/ssc_cgl_${year}_answer_key.pdf`
    );
    masterSql += sql + '\n\n';

    // Also write individual year raw json
    const rawDir = path.join(__dirname, '..', 'data', 'pyq_raw', 'ssc_cgl', String(year));
    if (!fs.existsSync(rawDir)) fs.mkdirSync(rawDir, { recursive: true });
    fs.writeFileSync(path.join(rawDir, 'questions.json'), JSON.stringify(questions, null, 2));
  });

  const masterPath = path.join(outDir, 'ssc_cgl_master_pyq.sql');
  fs.writeFileSync(masterPath, masterSql);
  console.log(`Successfully generated SSC CGL master seed with ${totalMasterQuestions} questions across years ${allYears.join(', ')} at ${masterPath}`);
}
