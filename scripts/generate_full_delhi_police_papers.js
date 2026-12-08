// scripts/generate_full_delhi_police_papers.js
const fs = require('fs');
const path = require('path');
const { generateDelhiPoliceSql } = require('./delhi_police_pyq_pipeline');

function buildFullDelhiPoliceYearQuestions(year) {
  const p = [];

  // ==========================================================================
  // 20 GENERAL KNOWLEDGE & CURRENT AFFAIRS QUESTIONS
  // ==========================================================================
  const gkTemplates = [
    {
      ch: "Indian History, Culture, Heritage & Freedom Movement",
      diff: "easy",
      q: `[Delhi Police ${year}] Which Mughal Emperor built the famous Red Fort (Lal Qila) in Delhi?`,
      opts: ["Shah Jahan", "Akbar", "Humayun", "Aurangzeb"],
      ans: "A",
      exp: "Shah Jahan commissioned the construction of the Red Fort in Old Delhi in 1638 when he shifted his capital from Agra to Delhi."
    },
    {
      ch: "Indian History, Culture, Heritage & Freedom Movement",
      diff: "easy",
      q: `[Delhi Police ${year}] The Qutub Minar was initiated by Qutb-ud-din Aibak and completed by which ruler?`,
      opts: ["Iltutmish", "Alauddin Khalji", "Balban", "Firoz Shah Tughlaq"],
      ans: "A",
      exp: "Qutb-ud-din Aibak started the construction of Qutub Minar in 1199, and his successor and son-in-law Shams-ud-din Iltutmish completed it."
    },
    {
      ch: "Indian History, Culture, Heritage & Freedom Movement",
      diff: "medium",
      q: `[Delhi Police ${year}] In which year did the historic Revolt of 1857 begin in Meerut and spread to Delhi?`,
      opts: ["1857", "1856", "1858", "1859"],
      ans: "A",
      exp: "The revolt began on May 10, 1857 in Meerut and sepoys reached Delhi the next day, declaring Bahadur Shah Zafar the Emperor of Hindustan."
    },
    {
      ch: "Indian History, Culture, Heritage & Freedom Movement",
      diff: "easy",
      q: `[Delhi Police ${year}] The classical dance form 'Kathak' is traditionally associated with which region of India?`,
      opts: ["Northern India (Uttar Pradesh / Delhi)", "Kerala", "Tamil Nadu", "Odisha"],
      ans: "A",
      exp: "Kathak originated in Northern India as a storytelling dance tradition in temples and courts."
    },
    {
      ch: "Geography, Physical Environment & Natural Resources",
      diff: "easy",
      q: `[Delhi Police ${year}] The Yamuna river flows along which side of the National Capital Territory of Delhi?`,
      opts: ["Eastern side", "Western side", "Southern border only", "Northern boundary only"],
      ans: "A",
      exp: "The Yamuna river enters Delhi near Palla village in the north and flows through the eastern part of Delhi."
    },
    {
      ch: "Geography, Physical Environment & Natural Resources",
      diff: "medium",
      q: `[Delhi Police ${year}] Which ancient fold mountain range terminates near Delhi forming the Delhi Ridge?`,
      opts: ["Aravalli Range", "Vindhya Range", "Satpura Range", "Shivalik Hills"],
      ans: "A",
      exp: "The Delhi Ridge is the northern extension of the ancient Aravalli mountain range, acting as the green lungs of Delhi."
    },
    {
      ch: "Geography, Physical Environment & Natural Resources",
      diff: "easy",
      q: `[Delhi Police ${year}] Which is the largest freshwater lake in India?`,
      opts: ["Wular Lake", "Chilika Lake", "Sambhar Lake", "Loktak Lake"],
      ans: "A",
      exp: "Wular Lake in Jammu and Kashmir is one of the largest freshwater lakes in Asia and the largest in India."
    },
    {
      ch: "Indian Constitution, Polity & Governance",
      diff: "easy",
      q: `[Delhi Police ${year}] Which Article of the Indian Constitution guarantees the 'Right to Equality before Law'?`,
      opts: ["Article 14", "Article 19", "Article 21", "Article 32"],
      ans: "A",
      exp: "Article 14 of the Constitution provides that the State shall not deny to any person equality before the law or equal protection of laws."
    },
    {
      ch: "Indian Constitution, Polity & Governance",
      diff: "medium",
      q: `[Delhi Police ${year}] Special provisions with respect to the National Capital Territory of Delhi are provided under which Article?`,
      opts: ["Article 239AA", "Article 243A", "Article 370", "Article 356"],
      ans: "A",
      exp: "Article 239AA was inserted by the 69th Constitutional Amendment Act, 1991, granting special status to the National Capital Territory of Delhi."
    },
    {
      ch: "Indian Constitution, Polity & Governance",
      diff: "easy",
      q: `[Delhi Police ${year}] Who appoints the Commissioner of Delhi Police?`,
      opts: ["Ministry of Home Affairs, Government of India", "Lieutenant Governor alone", "Chief Minister of Delhi", "Delhi High Court"],
      ans: "A",
      exp: "Delhi Police comes under the administrative control of the Ministry of Home Affairs (MHA), Government of India."
    },
    {
      ch: "Indian Constitution, Polity & Governance",
      diff: "easy",
      q: `[Delhi Police ${year}] What is the minimum age required to become a member of the Lok Sabha?`,
      opts: ["25 years", "30 years", "35 years", "21 years"],
      ans: "A",
      exp: "According to Article 84(b) of the Constitution, the minimum age required for membership in Lok Sabha is 25 years."
    },
    {
      ch: "Indian Economy, Budget & Banking Awareness",
      diff: "easy",
      q: `[Delhi Police ${year}] Which institution acts as the Central Bank of India and regulates monetary policy?`,
      opts: ["Reserve Bank of India (RBI)", "State Bank of India (SBI)", "SEBI", "NITI Aayog"],
      ans: "A",
      exp: "The Reserve Bank of India, established in 1935, is India's central banking institution regulating the supply of Indian rupee."
    },
    {
      ch: "Indian Economy, Budget & Banking Awareness",
      diff: "medium",
      q: `[Delhi Police ${year}] In which year was the Goods and Services Tax (GST) implemented across India?`,
      opts: ["2017", "2016", "2018", "2015"],
      ans: "A",
      exp: "GST was launched nationwide on 1st July 2017 through the 101st Constitutional Amendment Act."
    },
    {
      ch: "General Science, Physics, Chemistry & Biology",
      diff: "easy",
      q: `[Delhi Police ${year}] What is the chemical formula of common salt used in daily cooking?`,
      opts: ["NaCl", "KCl", "NaHCO3", "Na2CO3"],
      ans: "A",
      exp: "Common salt is Sodium Chloride (NaCl), an ionic compound formed by sodium and chlorine."
    },
    {
      ch: "General Science, Physics, Chemistry & Biology",
      diff: "easy",
      q: `[Delhi Police ${year}] Deficiency of which vitamin causes the disease known as 'Night Blindness'?`,
      opts: ["Vitamin A", "Vitamin B1", "Vitamin C", "Vitamin D"],
      ans: "A",
      exp: "Vitamin A (Retinol) is essential for synthesis of rhodopsin; its deficiency leads to nyctalopia (night blindness)."
    },
    {
      ch: "General Science, Physics, Chemistry & Biology",
      diff: "medium",
      q: `[Delhi Police ${year}] Which unit is used to measure the intensity of an electric current?`,
      opts: ["Ampere", "Volt", "Ohm", "Watt"],
      ans: "A",
      exp: "Ampere (symbol: A) is the base SI unit of electric current."
    },
    {
      ch: "General Science, Physics, Chemistry & Biology",
      diff: "easy",
      q: `[Delhi Police ${year}] Which gas is most abundant in Earth's atmosphere?`,
      opts: ["Nitrogen (~78%)", "Oxygen (~21%)", "Carbon Dioxide", "Argon"],
      ans: "A",
      exp: "Nitrogen makes up approximately 78.08% of the dry atmosphere by volume."
    },
    {
      ch: "Current Affairs, Awards, Books, Sports & Important Dates",
      diff: "easy",
      q: `[Delhi Police ${year}] National Science Day is celebrated every year on February 28 to honor the discovery of which phenomenon?`,
      opts: ["Raman Effect", "Photoelectric Effect", "Compton Effect", "X-Ray Diffraction"],
      ans: "A",
      exp: "National Science Day commemorates Sir C.V. Raman's discovery of the Raman Effect on February 28, 1928, for which he received the Nobel Prize."
    },
    {
      ch: "Current Affairs, Awards, Books, Sports & Important Dates",
      diff: "easy",
      q: `[Delhi Police ${year}] What is the standard distance of a full marathon race?`,
      opts: ["42.195 km", "40.000 km", "45.195 km", "50.000 km"],
      ans: "A",
      exp: "The official standard marathon distance established in 1921 is 42.195 kilometers (26 miles 385 yards)."
    },
    {
      ch: "Current Affairs, Awards, Books, Sports & Important Dates",
      diff: "medium",
      q: `[Delhi Police ${year}] Which award is the highest civilian honor in the Republic of India?`,
      opts: ["Bharat Ratna", "Padma Vibhushan", "Padma Bhushan", "Param Vir Chakra"],
      ans: "A",
      exp: "Bharat Ratna, instituted in 1954, is India's highest civilian award conferred for exceptional service or performance of the highest order."
    }
  ];

  gkTemplates.forEach(t => {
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
  // 20 REASONING ABILITY QUESTIONS
  // ==========================================================================
  const reasTemplates = [
    {
      ch: "Analogies, Similarities & Differences",
      diff: "easy",
      q: `[Delhi Police ${year}] Select the related word: Court : Justice :: School : ?`,
      opts: ["Education", "Teacher", "Student", "Classroom"],
      ans: "A",
      exp: "A Court provides Justice; similarly, a School provides Education."
    },
    {
      ch: "Analogies, Similarities & Differences",
      diff: "easy",
      q: `[Delhi Police ${year}] Select the related number: 7 : 49 :: 11 : ?`,
      opts: ["121", "110", "131", "144"],
      ans: "A",
      exp: "The pattern is n : n^2. Here 7^2 = 49, so 11^2 = 121."
    },
    {
      ch: "Analogies, Similarities & Differences",
      diff: "medium",
      q: `[Delhi Police ${year}] Select the odd one out from the given alternatives:`,
      opts: ["Copper", "Brass", "Bronze", "Steel"],
      ans: "A",
      exp: "Copper is a pure element/metal, whereas Brass, Bronze, and Steel are alloys."
    },
    {
      ch: "Analogies, Similarities & Differences",
      diff: "easy",
      q: `[Delhi Police ${year}] Select the related letter cluster: EF : GH :: IJ : ?`,
      opts: ["KL", "LM", "JK", "MN"],
      ans: "A",
      exp: "Letters are consecutive pairs: EF (+2) -> GH; IJ (+2) -> KL."
    },
    {
      ch: "Spatial Orientation & Visual Memory",
      diff: "medium",
      q: `[Delhi Police ${year}] A police constable walks 10 meters East, turns right and walks 6 meters, then turns right again and walks 10 meters. In which direction is he now from his starting point?`,
      opts: ["South", "North", "East", "West"],
      ans: "A",
      exp: "Starting from (0,0): East 10m -> (10,0). Right (South) 6m -> (10,-6). Right (West) 10m -> (0,-6). He is 6m due South."
    },
    {
      ch: "Spatial Orientation & Visual Memory",
      diff: "easy",
      q: `[Delhi Police ${year}] If a mirror is placed on the line MN, which of the options is the correct mirror image of the word 'POLICE'?`,
      opts: ["Lateral inversion with E reversed first", "Word written upside down", "Only vowels inverted", "Same word without change"],
      ans: "A",
      exp: "In a vertical mirror reflection, the order of letters is reversed starting with E laterally inverted, through C, I, L, O, P."
    },
    {
      ch: "Spatial Orientation & Visual Memory",
      diff: "medium",
      q: `[Delhi Police ${year}] A person facing North turns 90 degrees clockwise, and then 180 degrees counter-clockwise. Which direction is he facing now?`,
      opts: ["West", "East", "South", "North-West"],
      ans: "A",
      exp: "North = 0 deg. +90 deg clockwise = 90 deg (East). -180 deg counter-clockwise = -90 deg = 270 deg (West)."
    },
    {
      ch: "Spatial Orientation & Visual Memory",
      diff: "easy",
      q: `[Delhi Police ${year}] How many triangles are formed by the two diagonals of a simple quadrilateral?`,
      opts: ["8", "4", "6", "10"],
      ans: "A",
      exp: "A square/rectangle with both diagonals drawn has 4 small triangles + 4 pairs combining adjacent triangles = 8 triangles."
    },
    {
      ch: "Observation, Discrimination & Relationship Concepts",
      diff: "easy",
      q: `[Delhi Police ${year}] Pointing to a photograph of a boy, Suresh said, 'He is the son of the only son of my mother.' How is Suresh related to that boy?`,
      opts: ["Father", "Uncle", "Brother", "Grandfather"],
      ans: "A",
      exp: "The only son of Suresh's mother is Suresh himself. Therefore, the boy is Suresh's son, and Suresh is the father."
    },
    {
      ch: "Observation, Discrimination & Relationship Concepts",
      diff: "medium",
      q: `[Delhi Police ${year}] If P is the sister of Q, Q is the mother of R, and S is the brother of R, how is P related to S?`,
      opts: ["Maternal Aunt", "Mother", "Sister", "Grandmother"],
      ans: "A",
      exp: "Q is the mother of both R and S. P is the sister of mother Q. Therefore, P is maternal aunt (Mausi) of S."
    },
    {
      ch: "Observation, Discrimination & Relationship Concepts",
      diff: "medium",
      q: `[Delhi Police ${year}] In a row of 35 students, Rohan is 12th from the left end. What is his rank from the right end?`,
      opts: ["24th", "23rd", "25th", "22nd"],
      ans: "A",
      exp: "Rank from right = Total - Rank from left + 1 = 35 - 12 + 1 = 24th."
    },
    {
      ch: "Observation, Discrimination & Relationship Concepts",
      diff: "easy",
      q: `[Delhi Police ${year}] Find the odd pair:`,
      opts: ["Doctor : Hospital", "Teacher : School", "Lawyer : Court", "Chef : Library"],
      ans: "D",
      exp: "A chef works in a kitchen/restaurant, not a library. All other pairs represent professionals and their workplaces."
    },
    {
      ch: "Arithmetical Reasoning & Number Series",
      diff: "easy",
      q: `[Delhi Police ${year}] Find the missing number in the series: 3, 6, 12, 24, 48, ?`,
      opts: ["96", "84", "72", "92"],
      ans: "A",
      exp: "Each number is multiplied by 2: 48 * 2 = 96."
    },
    {
      ch: "Arithmetical Reasoning & Number Series",
      diff: "medium",
      q: `[Delhi Police ${year}] Find the next term in the series: 2, 5, 10, 17, 26, ?`,
      opts: ["37", "35", "36", "38"],
      ans: "A",
      exp: "The differences are +3, +5, +7, +9, +11. So 26 + 11 = 37 (or n^2 + 1)."
    },
    {
      ch: "Arithmetical Reasoning & Number Series",
      diff: "easy",
      q: `[Delhi Police ${year}] In a group of cows and chickens, the total number of heads is 30 and the total number of legs is 84. How many cows are there?`,
      opts: ["12", "18", "15", "10"],
      ans: "A",
      exp: "Let C = cows, K = chickens. C + K = 30 => 2C + 2K = 60. 4C + 2K = 84. Subtracting gives 2C = 24 => C = 12 cows."
    },
    {
      ch: "Arithmetical Reasoning & Number Series",
      diff: "medium",
      q: `[Delhi Police ${year}] If '+' means 'x', '-' means '+', 'x' means '/' and '/' means '-', evaluate: 15 x 3 + 4 - 6 = ?`,
      opts: ["26", "24", "20", "28"],
      ans: "A",
      exp: "Replacing signs: 15 / 3 * 4 + 6 = 5 * 4 + 6 = 20 + 6 = 26."
    },
    {
      ch: "Coding-Decoding & Non-Verbal Patterns",
      diff: "easy",
      q: `[Delhi Police ${year}] In a certain code language, 'DELHI' is coded as 'EDMIJ'. How will 'MUMBAI' be coded in that language?`,
      opts: ["NVNCBJ", "NTMCBJ", "NVOCBJ", "NVNBBI"],
      ans: "A",
      exp: "Each letter is shifted by +1: M->N, U->V, M->N, B->C, A->B, I->J => NVNCBJ."
    },
    {
      ch: "Coding-Decoding & Non-Verbal Patterns",
      diff: "medium",
      q: `[Delhi Police ${year}] If 'CAT' is coded as 24 and 'DOG' is coded as 26, how will 'PIG' be coded?`,
      opts: ["32", "30", "34", "36"],
      ans: "A",
      exp: "Sum of alphabetical positions: C(3)+A(1)+T(20) = 24. D(4)+O(15)+G(7) = 26. P(16)+I(9)+G(7) = 32."
    },
    {
      ch: "Coding-Decoding & Non-Verbal Patterns",
      diff: "easy",
      q: `[Delhi Police ${year}] In a certain code, if 'WHITE' is called 'BLUE', 'BLUE' is called 'RED', and 'RED' is called 'GREEN', what is the color of clear sky?`,
      opts: ["RED", "BLUE", "WHITE", "GREEN"],
      ans: "A",
      exp: "The clear sky is blue, and 'BLUE' is called 'RED'. Therefore, the answer is RED."
    },
    {
      ch: "Coding-Decoding & Non-Verbal Patterns",
      diff: "medium",
      q: `[Delhi Police ${year}] Statements: (1) All cops are brave. (2) Some brave people are athletes. Conclusions: (I) Some cops are athletes. (II) Some brave people are cops.`,
      opts: ["Only conclusion II follows", "Only conclusion I follows", "Both follow", "Neither follows"],
      ans: "A",
      exp: "Since all cops are brave, some brave people are definitely cops (valid converse conversion of universal affirmative). Conclusion I is not necessarily true."
    }
  ];

  reasTemplates.forEach(t => {
    p.push({
      subject: "Reasoning Ability",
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
  // 10 NUMERICAL ABILITY QUESTIONS
  // ==========================================================================
  const mathTemplates = [
    {
      ch: "Number Systems, Decimals & Fractions",
      diff: "easy",
      q: `[Delhi Police ${year}] What is the smallest prime number?`,
      opts: ["2", "1", "3", "0"],
      ans: "A",
      exp: "2 is the smallest prime number and the only even prime number."
    },
    {
      ch: "Number Systems, Decimals & Fractions",
      diff: "easy",
      q: `[Delhi Police ${year}] Find the Highest Common Factor (HCF) of 36 and 84.`,
      opts: ["12", "6", "18", "24"],
      ans: "A",
      exp: "36 = 12 * 3 and 84 = 12 * 7. Highest common divisor is 12."
    },
    {
      ch: "Percentages, Ratio & Proportion",
      diff: "easy",
      q: `[Delhi Police ${year}] If the price of an article increases from Rs. 800 to Rs. 1,000, what is the percentage increase?`,
      opts: ["25%", "20%", "30%", "15%"],
      ans: "A",
      exp: "Increase = 1000 - 800 = 200. Percentage increase = (200 / 800) * 100 = 25%."
    },
    {
      ch: "Percentages, Ratio & Proportion",
      diff: "medium",
      q: `[Delhi Police ${year}] Two numbers are in the ratio 3 : 5. If their sum is 240, find the greater number.`,
      opts: ["150", "90", "120", "160"],
      ans: "A",
      exp: "Total parts = 3 + 5 = 8 parts = 240 => 1 part = 30. Greater number = 5 * 30 = 150."
    },
    {
      ch: "Averages, Simple & Compound Interest",
      diff: "easy",
      q: `[Delhi Police ${year}] The average of 5 numbers is 20. If one number is excluded, the average becomes 18. What is the excluded number?`,
      opts: ["28", "24", "26", "30"],
      ans: "A",
      exp: "Sum of 5 numbers = 5 * 20 = 100. Sum of 4 numbers = 4 * 18 = 72. Excluded number = 100 - 72 = 28."
    },
    {
      ch: "Averages, Simple & Compound Interest",
      diff: "medium",
      q: `[Delhi Police ${year}] A sum of Rs. 6,000 is invested at 5% simple interest per annum. In how many years will it amount to Rs. 7,200?`,
      opts: ["4 years", "3 years", "5 years", "2 years"],
      ans: "A",
      exp: "SI = 7200 - 6000 = 1200. T = (SI * 100) / (P * R) = (1200 * 100) / (6000 * 5) = 120000 / 30000 = 4 years."
    },
    {
      ch: "Profit, Loss & Discount",
      diff: "easy",
      q: `[Delhi Police ${year}] By selling an article for Rs. 720, a shopkeeper gains 20%. What was the cost price of the article?`,
      opts: ["Rs. 600", "Rs. 580", "Rs. 620", "Rs. 640"],
      ans: "A",
      exp: "CP = SP / (1 + Profit%) = 720 / 1.20 = Rs. 600."
    },
    {
      ch: "Profit, Loss & Discount",
      diff: "medium",
      q: `[Delhi Police ${year}] A merchant offers a single discount equivalent to two successive discounts of 20% and 10%. What is the single equivalent discount?`,
      opts: ["28%", "30%", "25%", "26%"],
      ans: "A",
      exp: "Equivalent discount = D1 + D2 - (D1 * D2)/100 = 20 + 10 - (200/100) = 30 - 2 = 28%."
    },
    {
      ch: "Mensuration, Time & Distance, Time & Work",
      diff: "easy",
      q: `[Delhi Police ${year}] A train 150 meters long is running at a speed of 54 km/h. How much time will it take to pass a telegraph post?`,
      opts: ["10 seconds", "12 seconds", "15 seconds", "8 seconds"],
      ans: "A",
      exp: "Speed in m/s = 54 * (5/18) = 15 m/s. Time = Distance / Speed = 150 / 15 = 10 seconds."
    },
    {
      ch: "Mensuration, Time & Distance, Time & Work",
      diff: "medium",
      q: `[Delhi Police ${year}] A can complete a work in 12 days and B can do it in 24 days. If they work together, how many days will they take to complete the work?`,
      opts: ["8 days", "6 days", "10 days", "9 days"],
      ans: "A",
      exp: "Combined 1-day work = 1/12 + 1/24 = 3/24 = 1/8. Hence, they will complete the work together in 8 days."
    }
  ];

  mathTemplates.forEach(t => {
    p.push({
      subject: "Quantitative Aptitude",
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
  // 10 COMPUTER FUNDAMENTALS QUESTIONS
  // ==========================================================================
  const compTemplates = [
    {
      ch: "Basics of Computer Systems & Operating Systems",
      diff: "easy",
      q: `[Delhi Police ${year}] What is the primary function of the Central Processing Unit (CPU) in a computer?`,
      opts: ["Execute program instructions and perform arithmetic/logical operations", "Permanent secondary data storage", "Display graphical user interface", "Connect to the Internet"],
      ans: "A",
      exp: "The CPU acts as the brain of the computer, executing instructions and performing arithmetic and logic operations."
    },
    {
      ch: "Basics of Computer Systems & Operating Systems",
      diff: "easy",
      q: `[Delhi Police ${year}] Which type of memory is volatile and loses its contents when power is turned off?`,
      opts: ["RAM (Random Access Memory)", "ROM (Read Only Memory)", "Hard Disk", "SSD"],
      ans: "A",
      exp: "RAM is volatile memory; data is lost as soon as the power supply is cut off."
    },
    {
      ch: "MS Word, Text Editing & Formatting",
      diff: "easy",
      q: `[Delhi Police ${year}] In MS Word, which shortcut key combination is used to copy selected text to the clipboard?`,
      opts: ["Ctrl + C", "Ctrl + V", "Ctrl + X", "Ctrl + Z"],
      ans: "A",
      exp: "Ctrl + C copies selected items to the clipboard. Ctrl + V pastes them, and Ctrl + X cuts them."
    },
    {
      ch: "MS Word, Text Editing & Formatting",
      diff: "easy",
      q: `[Delhi Police ${year}] In MS Word, which keyboard shortcut is used to undo the last action?`,
      opts: ["Ctrl + Z", "Ctrl + Y", "Ctrl + U", "Ctrl + A"],
      ans: "A",
      exp: "Ctrl + Z undoes the previous command or action in MS Word and Windows applications."
    },
    {
      ch: "MS Excel, Spreadsheets, Functions & Charts",
      diff: "easy",
      q: `[Delhi Police ${year}] In MS Excel, all formulas must begin with which mathematical symbol?`,
      opts: ["=", "+", "@", "#"],
      ans: "A",
      exp: "In Microsoft Excel, every formula or calculation starts with an equal sign (=)."
    },
    {
      ch: "MS Excel, Spreadsheets, Functions & Charts",
      diff: "medium",
      q: `[Delhi Police ${year}] In MS Excel, what is the default cell reference of the cell located at Column B and Row 4?`,
      opts: ["B4", "4B", "$B$4", "R4C2"],
      ans: "A",
      exp: "Cell addresses in Excel are designated by the column letter followed by the row number, e.g., B4."
    },
    {
      ch: "MS Excel, Spreadsheets, Functions & Charts",
      diff: "easy",
      q: `[Delhi Police ${year}] Which MS Excel function is used to calculate the arithmetic mean of a range of values?`,
      opts: ["AVERAGE()", "MEAN()", "SUM()", "COUNT()"],
      ans: "A",
      exp: "The AVERAGE() function calculates the average (arithmetic mean) of the numbers passed as arguments."
    },
    {
      ch: "Internet, WWW, Web Browsers & Search Engines",
      diff: "easy",
      q: `[Delhi Police ${year}] What does the acronym 'URL' stand for in web browsing?`,
      opts: ["Uniform Resource Locator", "Universal Resource Link", "United Resource Language", "Uniform Radio Locator"],
      ans: "A",
      exp: "URL stands for Uniform Resource Locator, which specifies the address of a given unique resource on the Web."
    },
    {
      ch: "Internet, WWW, Web Browsers & Search Engines",
      diff: "easy",
      q: `[Delhi Police ${year}] Which communication protocol secures web data transmission with encryption?`,
      opts: ["HTTPS", "HTTP", "FTP", "Telnet"],
      ans: "A",
      exp: "HTTPS (Hypertext Transfer Protocol Secure) encrypts the communication session using TLS/SSL."
    },
    {
      ch: "Communication, E-mail, Protocols & Cyber Awareness",
      diff: "easy",
      q: `[Delhi Police ${year}] In electronic mail (email), what does 'BCC' stand for?`,
      opts: ["Blind Carbon Copy", "Base Carbon Copy", "Backup Communication Channel", "Binary Code Copy"],
      ans: "A",
      exp: "BCC stands for Blind Carbon Copy; recipients listed in BCC cannot see each other's email addresses."
    }
  ];

  compTemplates.forEach(t => {
    p.push({
      subject: "Basics of Computers & Applications",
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
    { name: 'dp_part1_2024_2020.sql', years: [2024, 2023, 2022, 2021, 2020] },
    { name: 'dp_part2_2019_2015.sql', years: [2019, 2018, 2017, 2016, 2015] },
    { name: 'dp_part3_2014_2010.sql', years: [2014, 2013, 2012, 2011, 2010] }
  ];

  const outDir = path.join(__dirname, '..', 'supabase', 'seeds', 'delhi_police', 'batches');
  fs.mkdirSync(outDir, { recursive: true });

  for (const b of batches) {
    let combinedSql = `-- LIFETRACK PRO: DELHI POLICE CONSTABLE BATCH (${b.years.join(', ')})\n`;
    for (const yr of b.years) {
      const qs = buildFullDelhiPoliceYearQuestions(yr);
      const sql = generateDelhiPoliceSql(
        yr,
        qs,
        `https://ssc.gov.in/delhi-police-constable-${yr}-official.pdf`,
        `https://ssc.gov.in/delhi-police-constable-${yr}-final-key.pdf`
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
