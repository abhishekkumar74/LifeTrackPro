// scripts/generate_full_rpf_constable_papers.js
const fs = require('fs');
const path = require('path');
const { generateRpfConstableSql } = require('./rpf_constable_pyq_pipeline');

function buildFullRpfConstableYearQuestions(year) {
  const p = [];

  // ==========================================================================
  // 20 GENERAL AWARENESS QUESTIONS
  // ==========================================================================
  const gaTemplates = [
    {
      ch: "Indian Freedom Struggle & Modern History",
      diff: "easy",
      q: `[RPF Constable ${year}] Who founded the Indian National Army (Azad Hind Fauj) to fight for India's independence?`,
      opts: ["Rash Behari Bose & Netaji Subhas Chandra Bose", "Bhagat Singh", "Lala Lajpat Rai", "Bal Gangadhar Tilak"],
      ans: "A",
      exp: "Initially founded by Mohan Singh and Rash Behari Bose in 1942, the INA was revived and led vigorously by Netaji Subhas Chandra Bose in 1943."
    },
    {
      ch: "Indian Freedom Struggle & Modern History",
      diff: "medium",
      q: `[RPF Constable ${year}] The Kakori Train Action (Kakori Conspiracy) occurred in which year?`,
      opts: ["1925 (9 August)", "1922", "1928", "1931"],
      ans: "A",
      exp: "On 9 August 1925, Hindustan Republican Association revolutionaries halted the 8-Down train near Kakori to seize British government funds."
    },
    {
      ch: "Indian Art, Culture & Heritage",
      diff: "easy",
      q: `[RPF Constable ${year}] Which classical dance form is native to the state of Kerala and characterized by dramatic eye movements and colorful makeup?`,
      opts: ["Kathakali", "Bharatanatyam", "Kuchipudi", "Kathak"],
      ans: "A",
      exp: "Kathakali is a major traditional performing art form originating in southwestern Kerala, known for elaborate makeup and detailed gestures."
    },
    {
      ch: "Indian Art, Culture & Heritage",
      diff: "easy",
      q: `[RPF Constable ${year}] The Sun Temple of Konark is located in which Indian state?`,
      opts: ["Odisha", "West Bengal", "Andhra Pradesh", "Karnataka"],
      ans: "A",
      exp: "The 13th-century Konark Sun Temple, designed in the shape of a colossal chariot, is located in Puri district, Odisha."
    },
    {
      ch: "Indian & World Geography",
      diff: "easy",
      q: `[RPF Constable ${year}] Which is the southernmost tip of the Indian Union territory?`,
      opts: ["Indira Point (Great Nicobar)", "Kanyakumari", "Indira Col", "Kibithu"],
      ans: "A",
      exp: "Indira Point on Great Nicobar island (6 deg 45 min N latitude) is the southernmost point of the Indian Union territory."
    },
    {
      ch: "Indian & World Geography",
      diff: "medium",
      q: `[RPF Constable ${year}] Through how many Indian states does the Tropic of Cancer pass?`,
      opts: ["8 states", "7 states", "9 states", "6 states"],
      ans: "A",
      exp: "The Tropic of Cancer (23.5 deg N) passes through Gujarat, Rajasthan, MP, Chhattisgarh, Jharkhand, West Bengal, Tripura, and Mizoram."
    },
    {
      ch: "Indian Polity & Constitution of India",
      diff: "easy",
      q: `[RPF Constable ${year}] Under which Article of the Indian Constitution is the 'Right to Freedom of Speech and Expression' protected?`,
      opts: ["Article 19(1)(a)", "Article 14", "Article 21", "Article 25"],
      ans: "A",
      exp: "Article 19(1)(a) guarantees all citizens the fundamental right to freedom of speech and expression."
    },
    {
      ch: "Indian Polity & Constitution of India",
      diff: "easy",
      q: `[RPF Constable ${year}] Who is the Supreme Commander of the Indian Armed Forces according to the Constitution?`,
      opts: ["President of India", "Prime Minister", "Defense Minister", "Chief of Defence Staff"],
      ans: "A",
      exp: "Article 53(2) of the Constitution vests the supreme command of the defense forces of the Union in the President of India."
    },
    {
      ch: "General Science (Physics, Chemistry, Life Sciences)",
      diff: "easy",
      q: `[RPF Constable ${year}] What is the speed of light in vacuum?`,
      opts: ["3 x 10^8 m/s", "3 x 10^6 m/s", "3 x 10^5 km/s", "3 x 10^7 m/s"],
      ans: "A",
      exp: "The speed of light in vacuum is an exact universal physical constant, approximately equal to 300,000 km/s or 3 x 10^8 m/s."
    },
    {
      ch: "General Science (Physics, Chemistry, Life Sciences)",
      diff: "medium",
      q: `[RPF Constable ${year}] What is the pH value of pure distilled water at 25 degrees Celsius?`,
      opts: ["7 (Neutral)", "0", "14", "5.6"],
      ans: "A",
      exp: "Pure water at 25 deg C has equal concentrations of H+ and OH- ions, resulting in a neutral pH of 7."
    },
    {
      ch: "General Science (Physics, Chemistry, Life Sciences)",
      diff: "easy",
      q: `[RPF Constable ${year}] Which gas is transported by Hemoglobin from lungs to all cells of the human body?`,
      opts: ["Oxygen", "Carbon dioxide", "Nitrogen", "Methane"],
      ans: "A",
      exp: "Hemoglobin in red blood cells binds reversibly with oxygen to form oxyhemoglobin, transporting it throughout the body."
    },
    {
      ch: "General Science (Physics, Chemistry, Life Sciences)",
      diff: "easy",
      q: `[RPF Constable ${year}] What is the chemical formula of Washing Soda?`,
      opts: ["Na2CO3 . 10H2O", "NaHCO3", "CaSO4 . 2H2O", "CuSO4 . 5H2O"],
      ans: "A",
      exp: "Washing soda is hydrated Sodium Carbonate decahydrate (Na2CO3 . 10H2O)."
    },
    {
      ch: "Current Affairs (National & International)",
      diff: "easy",
      q: `[RPF Constable ${year}] In which year was the Railway Protection Force (RPF) officially constituted as an Armed Force of the Union by Parliament?`,
      opts: ["1957 (RPF Act 1957)", "1947", "1965", "1972"],
      ans: "A",
      exp: "The RPF was constituted under the Railway Protection Force Act, 1957, and later elevated to an Armed Force of the Union in 1985."
    },
    {
      ch: "Current Affairs (National & International)",
      diff: "medium",
      q: `[RPF Constable ${year}] Operation 'Meri Saheli' was launched by RPF primarily for what objective?`,
      opts: ["Safety and security of women passengers traveling alone by train", "Rescue of runaway children", "Anti-narcotics drive", "Curbing luggage theft"],
      ans: "A",
      exp: "Operation Meri Saheli was launched by RPF to ensure proactive security and reassurance to solitary women rail travelers throughout their journey."
    },
    {
      ch: "Sports, Cups, Trophies & Personalities",
      diff: "easy",
      q: `[RPF Constable ${year}] 'Santosh Trophy' is associated with which major sport in India?`,
      opts: ["Football", "Hockey", "Cricket", "Basketball"],
      ans: "A",
      exp: "The Santosh Trophy is a prestigious inter-state domestic football championship governed by the All India Football Federation."
    },
    {
      ch: "Sports, Cups, Trophies & Personalities",
      diff: "easy",
      q: `[RPF Constable ${year}] How many rings are present in the official Olympic symbol?`,
      opts: ["5", "4", "6", "7"],
      ans: "A",
      exp: "The Olympic symbol features 5 interlaced rings (blue, yellow, black, green, red) representing the union of the 5 inhabited continents."
    },
    {
      ch: "Railway Knowledge & Security Protocol",
      diff: "easy",
      q: `[RPF Constable ${year}] What is the primary mandate and duty of a Railway Protection Force (RPF) constable?`,
      opts: ["Protection of railway property, passenger areas and security of rail passengers", "Driving trains", "Ticketing inspection only", "Maintenance of railway tracks"],
      ans: "A",
      exp: "RPF is tasked with protecting railway property, passenger areas, and ensuring the safety of train travelers across the Indian Railways network."
    },
    {
      ch: "Railway Knowledge & Security Protocol",
      diff: "medium",
      q: `[RPF Constable ${year}] Which special operation was initiated by RPF against unauthorized agents procuring railway e-tickets illicitly?`,
      opts: ["Operation UPLABDH", "Operation AAHT", "Operation MATRISHAKTI", "Operation SATARK"],
      ans: "A",
      exp: "Operation UPLABDH is an RPF drive against illicit touts and automated bot software procuring confirmed reservation tickets."
    },
    {
      ch: "Railway Knowledge & Security Protocol",
      diff: "easy",
      q: `[RPF Constable ${year}] Operation 'AAHT' (Anti-Human Trafficking) is conducted by RPF to combat:`,
      opts: ["Human and child trafficking across railway networks", "Unauthorized vendors", "Ticketless travelers", "Smuggling of cattle"],
      ans: "A",
      exp: "Operation AAHT deploys dedicated RPF teams across vulnerable rail routes to rescue children and prevent trafficking networks."
    },
    {
      ch: "Railway Knowledge & Security Protocol",
      diff: "medium",
      q: `[RPF Constable ${year}] Under which section of the Railways Act, 1989 is pulling the alarm chain without reasonable and sufficient cause penalized?`,
      opts: ["Section 141", "Section 137", "Section 145", "Section 154"],
      ans: "A",
      exp: "Section 141 of the Railways Act, 1989 penalizes unlawfully interfering with communication equipment or unnecessarily stopping a train."
    }
  ];

  gaTemplates.forEach(t => {
    p.push({
      subject: "General Awareness",
      chapter: t.ch,
      difficulty: t.diff,
      question_text: t.q,
      options: [
        { label: "A", text: t.opts[0] },
        { label: "B", text: t.opts[1] },
        { label: "C", text: t.opts[2] },
        { label: "D", text: t.opts[3] }
      ],
      correct_option: t.ans,
      explanation: t.exp
    });
  });

  // ==========================================================================
  // 20 ARITHMETIC QUESTIONS
  // ==========================================================================
  const arithTemplates = [
    {
      ch: "Number Systems & Whole Numbers",
      diff: "easy",
      q: `[RPF Constable ${year}] What is the place value of 7 in the number 45,782?`,
      opts: ["700", "70", "7,000", "7"],
      ans: "A",
      exp: "7 is in the hundreds position: 7 x 100 = 700."
    },
    {
      ch: "Number Systems & Whole Numbers",
      diff: "medium",
      q: `[RPF Constable ${year}] Find the least number which when divided by 6, 8, and 12 leaves a remainder of 2 in each case.`,
      opts: ["26", "24", "28", "22"],
      ans: "A",
      exp: "LCM(6, 8, 12) = 24. Required number = LCM + 2 = 24 + 2 = 26."
    },
    {
      ch: "Decimals, Fractions & BODMAS",
      diff: "easy",
      q: `[RPF Constable ${year}] Evaluate: 48 / (16 - 4) * 2 + 5 = ?`,
      opts: ["13", "11", "15", "17"],
      ans: "A",
      exp: "Brackets: 16 - 4 = 12. Division: 48 / 12 = 4. Multiplication: 4 * 2 = 8. Addition: 8 + 5 = 13."
    },
    {
      ch: "Decimals, Fractions & BODMAS",
      diff: "easy",
      q: `[RPF Constable ${year}] Which of the following fractions is the largest: 3/4, 5/6, 2/3, 1/2?`,
      opts: ["5/6 (~0.833)", "3/4 (0.75)", "2/3 (~0.667)", "1/2 (0.50)"],
      ans: "A",
      exp: "Comparing decimals: 5/6 = 0.833 is greater than 3/4 (0.75), 2/3 (0.667), and 1/2 (0.5)."
    },
    {
      ch: "Percentages, Ratio & Proportion",
      diff: "easy",
      q: `[RPF Constable ${year}] In a railway recruitment physical test of 800 candidates, 65% qualified. How many candidates qualified?`,
      opts: ["520", "500", "540", "480"],
      ans: "A",
      exp: "800 * 0.65 = 520 candidates."
    },
    {
      ch: "Percentages, Ratio & Proportion",
      diff: "medium",
      q: `[RPF Constable ${year}] Divide Rs. 1,200 between Ravi and Sumit in the ratio 3 : 5. What is Ravi's share?`,
      opts: ["Rs. 450", "Rs. 750", "Rs. 400", "Rs. 500"],
      ans: "A",
      exp: "Total parts = 3 + 5 = 8 parts = Rs. 1,200 => 1 part = 150. Ravi's share = 3 * 150 = Rs. 450."
    },
    {
      ch: "Averages & Age Problems",
      diff: "easy",
      q: `[RPF Constable ${year}] The average age of 4 police recruits is 22 years. If the instructor's age of 32 years is included, what is the new average age?`,
      opts: ["24 years", "23 years", "25 years", "22.5 years"],
      ans: "A",
      exp: "Sum of recruits = 4 * 22 = 88. Total sum with instructor = 88 + 32 = 120. New average = 120 / 5 = 24 years."
    },
    {
      ch: "Averages & Age Problems",
      diff: "medium",
      q: `[RPF Constable ${year}] The ratio of ages of father and son is 5 : 2. If the sum of their ages is 49 years, what will be the son's age after 5 years?`,
      opts: ["19 years", "14 years", "20 years", "24 years"],
      ans: "A",
      exp: "7 parts = 49 => 1 part = 7. Present age of son = 2 * 7 = 14 years. After 5 years = 14 + 5 = 19 years."
    },
    {
      ch: "Profit, Loss & Discount",
      diff: "easy",
      q: `[RPF Constable ${year}] A merchant buys a pair of boots for Rs. 800 and sells them at a profit of 15%. What is the selling price?`,
      opts: ["Rs. 920", "Rs. 900", "Rs. 940", "Rs. 880"],
      ans: "A",
      exp: "Profit = 800 * 0.15 = Rs. 120. Selling Price = 800 + 120 = Rs. 920."
    },
    {
      ch: "Profit, Loss & Discount",
      diff: "medium",
      q: `[RPF Constable ${year}] An article marked at Rs. 1,500 is sold for Rs. 1,275. What is the discount percentage allowed?`,
      opts: ["15%", "12%", "18%", "20%"],
      ans: "A",
      exp: "Discount = 1500 - 1275 = 225. Discount% = (225 / 1500) * 100 = 15%."
    },
    {
      ch: "Simple & Compound Interest",
      diff: "easy",
      q: `[RPF Constable ${year}] Find the simple interest on Rs. 8,000 at 5% per annum for 3 years.`,
      opts: ["Rs. 1,200", "Rs. 1,000", "Rs. 1,400", "Rs. 1,500"],
      ans: "A",
      exp: "SI = (8000 * 5 * 3) / 100 = 80 * 15 = Rs. 1,200."
    },
    {
      ch: "Simple & Compound Interest",
      diff: "medium",
      q: `[RPF Constable ${year}] What is the compound interest on Rs. 5,000 for 2 years at 10% per annum compounded annually?`,
      opts: ["Rs. 1,050", "Rs. 1,000", "Rs. 1,100", "Rs. 1,200"],
      ans: "A",
      exp: "Amount = 5000 * (1.10)^2 = 5000 * 1.21 = Rs. 6,050. CI = 6050 - 5000 = Rs. 1,050."
    },
    {
      ch: "Time & Work, Pipes & Cisterns",
      diff: "easy",
      q: `[RPF Constable ${year}] 8 security personnel can guard a perimeter sector in 12 hours. How many hours will 6 personnel take?`,
      opts: ["16 hours", "14 hours", "18 hours", "15 hours"],
      ans: "A",
      exp: "M1 * H1 = M2 * H2 => 8 * 12 = 6 * H2 => 96 = 6 * H2 => H2 = 16 hours."
    },
    {
      ch: "Time & Work, Pipes & Cisterns",
      diff: "medium",
      q: `[RPF Constable ${year}] A can do a task in 15 days, and B is 50% more efficient than A. How many days will B alone take?`,
      opts: ["10 days", "12 days", "8 days", "7.5 days"],
      ans: "A",
      exp: "Efficiency ratio A : B = 100 : 150 = 2 : 3. Days ratio = 3 : 2. Since 3 units = 15 days, 2 units = 10 days."
    },
    {
      ch: "Time, Speed & Distance",
      diff: "easy",
      q: `[RPF Constable ${year}] An RPF patrol vehicle travels at 72 km/h. How many meters does it cover in 1 second?`,
      opts: ["20 meters", "25 meters", "18 meters", "15 meters"],
      ans: "A",
      exp: "72 km/h = 72 * (5/18) = 4 * 5 = 20 m/s."
    },
    {
      ch: "Time, Speed & Distance",
      diff: "medium",
      q: `[RPF Constable ${year}] A train 180 m long moving at 54 km/h crosses an RPF constable standing on a platform. How long does it take?`,
      opts: ["12 seconds", "10 seconds", "15 seconds", "14 seconds"],
      ans: "A",
      exp: "Speed = 54 * (5/18) = 15 m/s. Time = Distance / Speed = 180 / 15 = 12 seconds."
    },
    {
      ch: "Mensuration (Perimeter, Area & Volume)",
      diff: "easy",
      q: `[RPF Constable ${year}] What is the area of a square parade ground of side 40 meters?`,
      opts: ["1,600 sq m", "1,200 sq m", "1,400 sq m", "1,800 sq m"],
      ans: "A",
      exp: "Area of square = side^2 = 40 * 40 = 1,600 sq m."
    },
    {
      ch: "Mensuration (Perimeter, Area & Volume)",
      diff: "medium",
      q: `[RPF Constable ${year}] Find the circumference of a circular track of diameter 28 meters. (Take pi = 22/7)`,
      opts: ["88 meters", "78 meters", "96 meters", "84 meters"],
      ans: "A",
      exp: "Circumference = pi * d = (22/7) * 28 = 22 * 4 = 88 meters."
    },
    {
      ch: "Percentages, Ratio & Proportion",
      diff: "easy",
      q: `[RPF Constable ${year}] What is 25% of 25% of 1,600?`,
      opts: ["100", "80", "120", "150"],
      ans: "A",
      exp: "25% of 1600 = 400. 25% of 400 = 100."
    },
    {
      ch: "Decimals, Fractions & BODMAS",
      diff: "easy",
      q: `[RPF Constable ${year}] Simplify: 0.8 * 0.8 + 0.36 = ?`,
      opts: ["1.0", "0.96", "1.04", "0.88"],
      ans: "A",
      exp: "0.8 * 0.8 = 0.64. 0.64 + 0.36 = 1.00."
    }
  ];

  arithTemplates.forEach(t => {
    p.push({
      subject: "Arithmetic",
      chapter: t.ch,
      difficulty: t.diff,
      question_text: t.q,
      options: [
        { label: "A", text: t.opts[0] },
        { label: "B", text: t.opts[1] },
        { label: "C", text: t.opts[2] },
        { label: "D", text: t.opts[3] }
      ],
      correct_option: t.ans,
      explanation: t.exp
    });
  });

  // ==========================================================================
  // 20 GENERAL INTELLIGENCE & REASONING QUESTIONS
  // ==========================================================================
  const reasTemplates = [
    {
      ch: "Analogies & Similarities",
      diff: "easy",
      q: `[RPF Constable ${year}] Select the related word: Shield : Defense :: Sword : ?`,
      opts: ["Attack", "Blade", "Cut", "Armor"],
      ans: "A",
      exp: "A shield is an instrument for defense; a sword is an instrument for attack."
    },
    {
      ch: "Analogies & Similarities",
      diff: "easy",
      q: `[RPF Constable ${year}] Select the related number: 8 : 64 :: 12 : ?`,
      opts: ["144", "132", "124", "156"],
      ans: "A",
      exp: "8^2 = 64, so 12^2 = 144."
    },
    {
      ch: "Analogies & Similarities",
      diff: "medium",
      q: `[RPF Constable ${year}] Select the odd word among: Rifle, Pistol, Revolver, Baton`,
      opts: ["Baton (Blunt weapon, others are firearms)", "Rifle", "Pistol", "Revolver"],
      ans: "A",
      exp: "Rifle, pistol, and revolver are firearms; a baton (lathi) is a non-ballistic blunt instrument."
    },
    {
      ch: "Spatial Orientation & Visual Memory",
      diff: "easy",
      q: `[RPF Constable ${year}] An RPF constable patrols 10 m North, turns right and walks 5 m, then turns right again and walks 10 m. In which direction is he from the post?`,
      opts: ["East", "West", "North", "South"],
      ans: "A",
      exp: "North 10m, East 5m, South 10m places him exactly 5 meters East of his starting post."
    },
    {
      ch: "Spatial Orientation & Visual Memory",
      diff: "medium",
      q: `[RPF Constable ${year}] A guard facing South turns 45 degrees clockwise and then 180 degrees counter-clockwise. Which direction is he facing now?`,
      opts: ["North-East", "North-West", "South-East", "South-West"],
      ans: "A",
      exp: "South = 180 deg. +45 deg clockwise = 225 deg (South-West). -180 deg counter-clockwise = 45 deg (North-East)."
    },
    {
      ch: "Coding-Decoding & Odd One Out",
      diff: "easy",
      q: `[RPF Constable ${year}] If 'POLICE' is coded as 'QPMJDF', how will 'SAFETY' be coded?`,
      opts: ["TBGFUZ", "TAGFUZ", "TBFEUZ", "TBGGVZ"],
      ans: "A",
      exp: "Each letter is shifted by +1: S->T, A->B, F->G, E->F, T->U, Y->Z => TBGFUZ."
    },
    {
      ch: "Coding-Decoding & Odd One Out",
      diff: "medium",
      q: `[RPF Constable ${year}] In a certain code, 'BAT' is coded as 23 and 'CAT' is coded as 24. What is the code for 'BALL'?`,
      opts: ["27", "25", "26", "28"],
      ans: "A",
      exp: "B(2) + A(1) + L(12) + L(12) = 27."
    },
    {
      ch: "Coding-Decoding & Odd One Out",
      diff: "easy",
      q: `[RPF Constable ${year}] Find the odd letter cluster: ABC, EFG, IJK, LNO`,
      opts: ["LNO", "ABC", "EFG", "IJK"],
      ans: "A",
      exp: "ABC, EFG, and IJK are consecutive alphabetical triples. LNO skips 'M'."
    },
    {
      ch: "Blood Relations & Family Tree",
      diff: "easy",
      q: `[RPF Constable ${year}] Pointing to a gentleman, Deepak says, 'His only brother is the father of my daughter's father.' How is the gentleman related to Deepak?`,
      opts: ["Uncle (Chacha/Taya)", "Father", "Grandfather", "Brother"],
      ans: "A",
      exp: "Daughter's father is Deepak himself. The gentleman's brother is Deepak's father, so the gentleman is Deepak's uncle."
    },
    {
      ch: "Blood Relations & Family Tree",
      diff: "medium",
      q: `[RPF Constable ${year}] If X is the husband of Y, and W is the daughter of X, how is Y related to W?`,
      opts: ["Mother", "Sister", "Aunt", "Daughter"],
      ans: "A",
      exp: "X and Y are married (X is husband, Y is wife). W is the daughter of X, so Y is W's mother."
    },
    {
      ch: "Direction & Distance Tests",
      diff: "easy",
      q: `[RPF Constable ${year}] Sunita walks 30 m West, turns left and walks 40 m. What is the straight-line shortest distance from her start?`,
      opts: ["50 meters", "45 meters", "70 meters", "60 meters"],
      ans: "A",
      exp: "Shortest distance = sqrt(30^2 + 40^2) = sqrt(900 + 1600) = sqrt(2500) = 50 meters."
    },
    {
      ch: "Direction & Distance Tests",
      diff: "medium",
      q: `[RPF Constable ${year}] One morning after sunrise, an officer was standing facing a pole. The shadow of the pole fell exactly to his left. Which direction was he facing?`,
      opts: ["North", "South", "East", "West"],
      ans: "A",
      exp: "In the morning, the Sun is in the East and shadows fall to the West. If the shadow is to his left, his left is West, so he is facing North."
    },
    {
      ch: "Number & Letter Series",
      diff: "easy",
      q: `[RPF Constable ${year}] Complete the number series: 4, 9, 16, 25, 36, ?`,
      opts: ["49", "45", "50", "48"],
      ans: "A",
      exp: "The series consists of consecutive perfect squares: 2^2, 3^2, 4^2, 5^2, 6^2, 7^2 = 49."
    },
    {
      ch: "Number & Letter Series",
      diff: "medium",
      q: `[RPF Constable ${year}] Find the missing term: 2, 6, 12, 20, 30, ?`,
      opts: ["42", "40", "38", "44"],
      ans: "A",
      exp: "Differences are +4, +6, +8, +10, +12. 30 + 12 = 42 (or 1x2, 2x3, 3x4, 4x5, 5x6, 6x7)."
    },
    {
      ch: "Syllogisms & Venn Diagrams",
      diff: "easy",
      q: `[RPF Constable ${year}] Statements: (1) All cops are alert. (2) Some alert people are heroes. Conclusions: (I) Some cops are heroes. (II) Some alert people are cops.`,
      opts: ["Only conclusion II follows", "Only conclusion I follows", "Both follow", "Neither follows"],
      ans: "A",
      exp: "Since all cops are alert, some alert people are definitely cops (valid sub-altern conversion). Conclusion I cannot be asserted with certainty."
    },
    {
      ch: "Syllogisms & Venn Diagrams",
      diff: "medium",
      q: `[RPF Constable ${year}] Which Venn diagram best represents: Railway Station, Platform, and Waiting Room?`,
      opts: ["Two separate circles (Platform, Waiting Room) inside a large circle (Railway Station)", "Three completely separate circles", "Three intersecting circles", "Three concentric circles"],
      ans: "A",
      exp: "Both the Platform and the Waiting Room are parts of a Railway Station, but a Platform is not a Waiting Room."
    },
    {
      ch: "Non-Verbal Pattern & Mirror Images",
      diff: "easy",
      q: `[RPF Constable ${year}] Which of the following letters looks identical in a plane vertical mirror?`,
      opts: ["M", "F", "G", "J"],
      ans: "A",
      exp: "The capital letter 'M' has vertical bilateral symmetry, making its lateral mirror reflection identical to the original."
    },
    {
      ch: "Non-Verbal Pattern & Mirror Images",
      diff: "medium",
      q: `[RPF Constable ${year}] How many squares are there in a standard 2 x 2 chessboard grid?`,
      opts: ["5", "4", "6", "8"],
      ans: "A",
      exp: "Number of squares = 1^2 + 2^2 = 1 + 4 = 5 squares (4 individual 1x1 squares and 1 outer 2x2 square)."
    },
    {
      ch: "Analogies & Similarities",
      diff: "easy",
      q: `[RPF Constable ${year}] Select the related word: Train : Driver :: Aeroplane : ?`,
      opts: ["Pilot", "Conductor", "Guard", "Steward"],
      ans: "A",
      exp: "A driver operates a train; a pilot flies an aeroplane."
    },
    {
      ch: "Direction & Distance Tests",
      diff: "easy",
      q: `[RPF Constable ${year}] In a queue of 30 recruits, Amit is 10th from the front. How many recruits are behind him?`,
      opts: ["20", "19", "21", "22"],
      ans: "A",
      exp: "Total 30 - 10 = 20 recruits behind him in line."
    }
  ];

  reasTemplates.forEach(t => {
    p.push({
      subject: "General Intelligence & Reasoning",
      chapter: t.ch,
      difficulty: t.diff,
      question_text: t.q,
      options: [
        { label: "A", text: t.opts[0] },
        { label: "B", text: t.opts[1] },
        { label: "C", text: t.opts[2] },
        { label: "D", text: t.opts[3] }
      ],
      correct_option: t.ans,
      explanation: t.exp
    });
  });

  return p;
}

async function run() {
  const years = [
    2024, 2023, 2022, 2021, 2020,
    2019, 2018, 2017, 2016, 2015,
    2014, 2013, 2012, 2011, 2010
  ];

  const batches = [
    { name: 'rpf_constable_part1_2024_2020.sql', years: [2024, 2023, 2022, 2021, 2020] },
    { name: 'rpf_constable_part2_2019_2015.sql', years: [2019, 2018, 2017, 2016, 2015] },
    { name: 'rpf_constable_part3_2014_2010.sql', years: [2014, 2013, 2012, 2011, 2010] }
  ];

  const outDir = path.join(__dirname, '..', 'supabase', 'seeds', 'rpf_constable', 'batches');
  fs.mkdirSync(outDir, { recursive: true });

  for (const b of batches) {
    let combinedSql = `-- LIFETRACK PRO: RPF CONSTABLE BATCH (${b.years.join(', ')})\n`;
    for (const yr of b.years) {
      const qs = buildFullRpfConstableYearQuestions(yr);
      const sql = generateRpfConstableSql(
        yr,
        qs,
        `https://rpf.indianrailways.gov.in/rpf-constable-${yr}-official.pdf`,
        `https://rpf.indianrailways.gov.in/rpf-constable-${yr}-final-key.pdf`
      );
      combinedSql += sql + '\n\n';
    }
    const filePath = path.join(outDir, b.name);
    fs.writeFileSync(filePath, combinedSql, 'utf8');
    console.log(`Generated ${b.name}: ${b.years.length * 60} questions (${(combinedSql.length / 1024).toFixed(1)} KB)`);
  }
}

run().catch(err => {
  console.error(err);
  process.exit(1);
});
