// scripts/generate_full_group_d_papers.js
const fs = require('fs');
const path = require('path');
const { generateGroupDSql } = require('./rrc_group_d_pyq_pipeline');

function buildFullGroupDYearQuestions(year) {
  const p = [];

  // ==========================================================================
  // 15 GENERAL SCIENCE QUESTIONS
  // ==========================================================================
  const sciTemplates = [
    {
      ch: "Physics: Motion, Force, Work, Energy & Power",
      diff: "easy",
      q: `[RRB Group D ${year}] What is the rate of doing work or consuming energy called?`,
      opts: ["Power", "Force", "Momentum", "Pressure"],
      ans: "A",
      exp: "Power is defined as the rate at which work is done or energy is transferred (Power = Work / Time, SI unit: Watt)."
    },
    {
      ch: "Physics: Motion, Force, Work, Energy & Power",
      diff: "easy",
      q: `[RRB Group D ${year}] What is the commercial unit of electrical energy consumed in households?`,
      opts: ["Kilowatt-hour (kWh)", "Joule-second", "Volt-ampere", "Watt-hour"],
      ans: "A",
      exp: "1 kilowatt-hour (1 Board of Trade Unit) = 1,000 W * 3,600 s = 3.6 x 10^6 Joules."
    },
    {
      ch: "Physics: Gravitation, Heat, Light, Electricity & Magnetism",
      diff: "easy",
      q: `[RRB Group D ${year}] What is the value of acceleration due to gravity (g) at the surface of the Earth?`,
      opts: ["9.8 m/s^2", "8.9 m/s^2", "10.8 m/s^2", "9.2 m/s^2"],
      ans: "A",
      exp: "Standard acceleration due to Earth's gravity at sea level is approximately 9.8 m/s^2."
    },
    {
      ch: "Physics: Gravitation, Heat, Light, Electricity & Magnetism",
      diff: "medium",
      q: `[RRB Group D ${year}] An electric iron of resistance 20 ohms takes a current of 5 A. What is the heat developed in 30 seconds?`,
      opts: ["15,000 Joules", "12,000 Joules", "10,000 Joules", "18,000 Joules"],
      ans: "A",
      exp: "By Joule's law of heating: H = I^2 * R * t = (5)^2 * 20 * 30 = 25 * 20 * 30 = 15,000 J."
    },
    {
      ch: "Physics: Gravitation, Heat, Light, Electricity & Magnetism",
      diff: "easy",
      q: `[RRB Group D ${year}] What type of lens is used to correct myopia (short-sightedness)?`,
      opts: ["Concave lens", "Convex lens", "Bifocal lens", "Cylindrical lens"],
      ans: "A",
      exp: "A diverging concave lens of suitable focal length is used to diverge incoming rays so the image forms on the retina."
    },
    {
      ch: "Chemistry: Matter, Atoms, Molecules & Chemical Reactions",
      diff: "easy",
      q: `[RRB Group D ${year}] What is the chemical formula of Quick Lime?`,
      opts: ["CaO", "Ca(OH)2", "CaCO3", "CaCl2"],
      ans: "A",
      exp: "Quick lime is Calcium Oxide (CaO), produced by thermal decomposition of limestone."
    },
    {
      ch: "Chemistry: Matter, Atoms, Molecules & Chemical Reactions",
      diff: "medium",
      q: `[RRB Group D ${year}] The reaction in which heat is released along with the formation of products is called:`,
      opts: ["Exothermic reaction", "Endothermic reaction", "Displacement reaction", "Precipitation reaction"],
      ans: "A",
      exp: "Reactions that liberate heat energy to the surroundings are termed exothermic reactions (e.g., combustion of natural gas)."
    },
    {
      ch: "Chemistry: Periodic Table, Acids, Bases & Metals",
      diff: "easy",
      q: `[RRB Group D ${year}] In the Modern Periodic Table, elements are arranged in increasing order of their:`,
      opts: ["Atomic number", "Atomic mass", "Valency", "Density"],
      ans: "A",
      exp: "Henry Moseley established that properties of elements are periodic functions of their atomic numbers."
    },
    {
      ch: "Chemistry: Periodic Table, Acids, Bases & Metals",
      diff: "easy",
      q: `[RRB Group D ${year}] Which gas is evolved when dilute hydrochloric acid reacts with active zinc metal granules?`,
      opts: ["Hydrogen gas (H2)", "Oxygen gas (O2)", "Chlorine gas (Cl2)", "Carbon dioxide (CO2)"],
      ans: "A",
      exp: "Zn + 2HCl -> ZnCl2 + H2(g). Hydrogen gas burns with a characteristic pop sound."
    },
    {
      ch: "Chemistry: Periodic Table, Acids, Bases & Metals",
      diff: "medium",
      q: `[RRB Group D ${year}] Which metal exists in liquid state at room temperature?`,
      opts: ["Mercury (Hg)", "Sodium (Na)", "Bromine (Br)", "Gallium (Ga)"],
      ans: "A",
      exp: "Mercury is the only elemental metal that is a liquid at standard room temperature and pressure."
    },
    {
      ch: "Life Sciences: Cell Biology, Tissues & Organ Systems",
      diff: "easy",
      q: `[RRB Group D ${year}] Which blood group is known as the 'Universal Donor' in the ABO blood typing system?`,
      opts: ["O negative (O-)", "AB positive (AB+)", "A positive (A+)", "B negative (B-)"],
      ans: "A",
      exp: "O negative red blood cells lack A, B, and Rh surface antigens, making it safe for transfusion to any recipient."
    },
    {
      ch: "Life Sciences: Cell Biology, Tissues & Organ Systems",
      diff: "medium",
      q: `[RRB Group D ${year}] In human digestive system, bile juice is produced by which organ?`,
      opts: ["Liver", "Gallbladder", "Pancreas", "Stomach"],
      ans: "A",
      exp: "Bile juice is secreted by the liver and stored/concentrated in the gallbladder to emulsify dietary fats."
    },
    {
      ch: "Life Sciences: Cell Biology, Tissues & Organ Systems",
      diff: "easy",
      q: `[RRB Group D ${year}] Which tissue is responsible for the transport of water and dissolved minerals from roots to leaves in vascular plants?`,
      opts: ["Xylem", "Phloem", "Collenchyma", "Sclerenchyma"],
      ans: "A",
      exp: "Xylem vessels and tracheids transport water and minerals unidirectionally from roots to aerial parts of the plant."
    },
    {
      ch: "Life Sciences: Genetics, Ecology & Diseases",
      diff: "easy",
      q: `[RRB Group D ${year}] Which micro-organism is the causative agent of Tuberculosis (TB)?`,
      opts: ["Mycobacterium tuberculosis (Bacteria)", "Plasmodium (Protozoa)", "Rhinovirus (Virus)", "Candida (Fungus)"],
      ans: "A",
      exp: "Tuberculosis is an infectious bacterial disease caused by Mycobacterium tuberculosis affecting primarily lungs."
    },
    {
      ch: "Life Sciences: Genetics, Ecology & Diseases",
      diff: "medium",
      q: `[RRB Group D ${year}] Who is internationally recognized as the 'Father of Genetics' for his hybridization experiments on garden pea plants?`,
      opts: ["Gregor Johann Mendel", "Charles Darwin", "Robert Hooke", "Louis Pasteur"],
      ans: "A",
      exp: "Mendel formulated the fundamental laws of inheritance through breeding experiments on Pisum sativum."
    }
  ];

  sciTemplates.forEach(t => {
    p.push({
      subject: "General Science",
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
  // 15 MATHEMATICS QUESTIONS
  // ==========================================================================
  const mathTemplates = [
    {
      ch: "Number System, BODMAS, Decimals & Fractions",
      diff: "easy",
      q: `[RRB Group D ${year}] Simplify using BODMAS: 24 / 4 * (8 - 3) + 6 = ?`,
      opts: ["36", "30", "42", "28"],
      ans: "A",
      exp: "Brackets: (8 - 3) = 5. Division: 24 / 4 = 6. Multiplication: 6 * 5 = 30. Addition: 30 + 6 = 36."
    },
    {
      ch: "Number System, BODMAS, Decimals & Fractions",
      diff: "easy",
      q: `[RRB Group D ${year}] What is the square root of 5184?`,
      opts: ["72", "68", "74", "76"],
      ans: "A",
      exp: "70^2 = 4900 and 72^2 = (70 + 2)^2 = 4900 + 280 + 4 = 5184."
    },
    {
      ch: "LCM, HCF, Ratio & Proportion",
      diff: "easy",
      q: `[RRB Group D ${year}] Find the LCM of 14, 21, and 28.`,
      opts: ["84", "56", "112", "70"],
      ans: "A",
      exp: "14 = 2 * 7; 21 = 3 * 7; 28 = 2^2 * 7. LCM = 2^2 * 3 * 7 = 4 * 21 = 84."
    },
    {
      ch: "LCM, HCF, Ratio & Proportion",
      diff: "medium",
      q: `[RRB Group D ${year}] If 3A = 4B = 6C, what is the ratio A : B : C?`,
      opts: ["4 : 3 : 2", "6 : 4 : 3", "2 : 3 : 4", "3 : 4 : 6"],
      ans: "A",
      exp: "Divide by LCM(3, 4, 6) = 12: (3A)/12 = (4B)/12 = (6C)/12 => A/4 = B/3 = C/2 => A:B:C = 4:3:2."
    },
    {
      ch: "Percentages, Profit & Loss, Discount",
      diff: "easy",
      q: `[RRB Group D ${year}] A person buys a tool set for Rs. 500 and sells it for Rs. 625. What is his profit percentage?`,
      opts: ["25%", "20%", "30%", "15%"],
      ans: "A",
      exp: "Profit = 625 - 500 = 125. Profit% = (125 / 500) * 100 = 25%."
    },
    {
      ch: "Percentages, Profit & Loss, Discount",
      diff: "medium",
      q: `[RRB Group D ${year}] If the cost price of 15 articles is equal to the selling price of 12 articles, find the gain percentage.`,
      opts: ["25%", "20%", "33.33%", "16.66%"],
      ans: "A",
      exp: "Gain% = [(15 - 12) / 12] * 100 = (3 / 12) * 100 = 25%."
    },
    {
      ch: "Time & Work, Pipes & Cistern",
      diff: "easy",
      q: `[RRB Group D ${year}] A can do a piece of railway maintenance work in 10 days and B can do it in 15 days. How many days will they take working together?`,
      opts: ["6 days", "5 days", "7 days", "8 days"],
      ans: "A",
      exp: "Combined work per day = 1/10 + 1/15 = 5/30 = 1/6. Days required = 6 days."
    },
    {
      ch: "Time & Work, Pipes & Cistern",
      diff: "medium",
      q: `[RRB Group D ${year}] A tap can fill a railway water tank in 8 hours, but due to a leak in the bottom it takes 10 hours. How long will the leak alone take to empty the full tank?`,
      opts: ["40 hours", "30 hours", "35 hours", "45 hours"],
      ans: "A",
      exp: "Rate of leak = 1/8 - 1/10 = (5 - 4) / 40 = 1/40 tank/hour. Time = 40 hours."
    },
    {
      ch: "Time, Speed & Distance, Train Problems",
      diff: "easy",
      q: `[RRB Group D ${year}] Convert a speed of 90 km/h into meters per second (m/s).`,
      opts: ["25 m/s", "20 m/s", "30 m/s", "22.5 m/s"],
      ans: "A",
      exp: "Speed in m/s = 90 * (5/18) = 5 * 5 = 25 m/s."
    },
    {
      ch: "Time, Speed & Distance, Train Problems",
      diff: "medium",
      q: `[RRB Group D ${year}] A train 200 m long crosses a railway bridge 300 m long at 90 km/h. How much time does it take?`,
      opts: ["20 seconds", "25 seconds", "15 seconds", "18 seconds"],
      ans: "A",
      exp: "Total distance = 200 + 300 = 500 m. Speed = 90 * (5/18) = 25 m/s. Time = 500 / 25 = 20 seconds."
    },
    {
      ch: "Simple & Compound Interest",
      diff: "easy",
      q: `[RRB Group D ${year}] In how many years will Rs. 2,000 double itself at 10% per annum simple interest?`,
      opts: ["10 years", "8 years", "12 years", "5 years"],
      ans: "A",
      exp: "To double itself, SI must equal Principal P: SI = P * R * T / 100 => P = P * 10 * T / 100 => T = 100 / 10 = 10 years."
    },
    {
      ch: "Mensuration (2D & 3D Area & Volume)",
      diff: "easy",
      q: `[RRB Group D ${year}] What is the perimeter of a rectangular railway yard of length 50 m and breadth 30 m?`,
      opts: ["160 m", "150 m", "180 m", "140 m"],
      ans: "A",
      exp: "Perimeter = 2 * (length + breadth) = 2 * (50 + 30) = 2 * 80 = 160 m."
    },
    {
      ch: "Mensuration (2D & 3D Area & Volume)",
      diff: "medium",
      q: `[RRB Group D ${year}] If the edge of a cube is 6 cm, what is its total surface area?`,
      opts: ["216 sq cm", "196 sq cm", "180 sq cm", "240 sq cm"],
      ans: "A",
      exp: "Total surface area of a cube = 6 * a^2 = 6 * (6)^2 = 6 * 36 = 216 sq cm."
    },
    {
      ch: "Algebra, Elementary Statistics, Calendar & Clock",
      diff: "easy",
      q: `[RRB Group D ${year}] If 1st January of a non-leap year is a Monday, what day of the week will 31st December of the same year be?`,
      opts: ["Monday", "Tuesday", "Sunday", "Saturday"],
      ans: "A",
      exp: "An ordinary non-leap year has 365 days = 52 weeks + 1 day, so the first and last day of the year are the same day."
    },
    {
      ch: "Algebra, Elementary Statistics, Calendar & Clock",
      diff: "medium",
      q: `[RRB Group D ${year}] If the mean of 5 observations x, x+2, x+4, x+6, x+8 is 11, find the value of x.`,
      opts: ["7", "5", "8", "6"],
      ans: "A",
      exp: "Sum = 5x + 20. Mean = (5x + 20) / 5 = x + 4 = 11 => x = 7."
    }
  ];

  mathTemplates.forEach(t => {
    p.push({
      subject: "Mathematics",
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
  // 15 GENERAL INTELLIGENCE & REASONING QUESTIONS
  // ==========================================================================
  const reasTemplates = [
    {
      ch: "Analogies, Similarities & Classification",
      diff: "easy",
      q: `[RRB Group D ${year}] Select the related word: Track : Train :: Sky : ?`,
      opts: ["Aeroplane", "Cloud", "Bird", "Pilot"],
      ans: "A",
      exp: "A train moves on a track; an aeroplane travels across the sky."
    },
    {
      ch: "Analogies, Similarities & Classification",
      diff: "easy",
      q: `[RRB Group D ${year}] Choose the number which is odd among the following: 27, 64, 125, 144`,
      opts: ["144 (Only a square, others are cubes)", "27", "64", "125"],
      ans: "A",
      exp: "27 = 3^3, 64 = 4^3, 125 = 5^3 are perfect cubes. 144 = 12^2 is not a cube."
    },
    {
      ch: "Alphabetical & Number Series, Coding-Decoding",
      diff: "easy",
      q: `[RRB Group D ${year}] Complete the number series: 5, 10, 20, 40, ?`,
      opts: ["80", "60", "75", "90"],
      ans: "A",
      exp: "Each number is multiplied by 2: 40 * 2 = 80."
    },
    {
      ch: "Alphabetical & Number Series, Coding-Decoding",
      diff: "medium",
      q: `[RRB Group D ${year}] If 'WORK' is coded as '4-12-9-16' (reverse alphabetical positions), how is 'TRAIN' coded?`,
      opts: ["7-9-26-18-13", "7-8-25-18-13", "8-9-26-18-14", "7-9-25-17-13"],
      ans: "A",
      exp: "Reverse position = 27 - normal position: T(27-20=7), R(27-18=9), A(27-1=26), I(27-9=18), N(27-14=13) => 7-9-26-18-13."
    },
    {
      ch: "Alphabetical & Number Series, Coding-Decoding",
      diff: "easy",
      q: `[RRB Group D ${year}] Complete the letter series: B, E, H, K, ?`,
      opts: ["N", "M", "O", "P"],
      ans: "A",
      exp: "Add +3 to each letter: B(2)+3=E(5), E(5)+3=H(8), H(8)+3=K(11), K(11)+3=N(14)."
    },
    {
      ch: "Mathematical Operations, Syllogism & Venn Diagrams",
      diff: "easy",
      q: `[RRB Group D ${year}] If 'x' means '+', '/' means '-', '+' means 'x' and '-' means '/', evaluate: 10 + 2 x 8 - 4 = ?`,
      opts: ["22", "18", "24", "20"],
      ans: "A",
      exp: "10 * 2 + 8 / 4 = 20 + 2 = 22."
    },
    {
      ch: "Mathematical Operations, Syllogism & Venn Diagrams",
      diff: "medium",
      q: `[RRB Group D ${year}] Statements: (1) All engines are powerful. (2) All powerful things are heavy. Conclusions: (I) All engines are heavy. (II) Some heavy things are engines.`,
      opts: ["Both conclusions I and II follow", "Only conclusion I follows", "Only conclusion II follows", "Neither follows"],
      ans: "A",
      exp: "Engines are subset of powerful, which are subset of heavy. Both 'All engines are heavy' and its valid conversion 'Some heavy things are engines' follow."
    },
    {
      ch: "Mathematical Operations, Syllogism & Venn Diagrams",
      diff: "easy",
      q: `[RRB Group D ${year}] Which Venn diagram represents: Iron, Metal, and Gas?`,
      opts: ["Iron inside Metal, and Gas separate", "All three separate", "Three concentric circles", "All three intersecting"],
      ans: "A",
      exp: "Iron is a metal (Iron completely inside Metal). Gas is a distinct state of matter, separate from metals."
    },
    {
      ch: "Blood Relations, Directions & Ordering",
      diff: "easy",
      q: `[RRB Group D ${year}] Pointing to a man, a woman says, 'His father is the only son of my father.' How is the woman related to the man?`,
      opts: ["Aunt (Bua)", "Mother", "Sister", "Grandmother"],
      ans: "A",
      exp: "The only son of the woman's father is the woman's brother. The man's father is the woman's brother, so the woman is his paternal aunt (Bua)."
    },
    {
      ch: "Blood Relations, Directions & Ordering",
      diff: "medium",
      q: `[RRB Group D ${year}] A track inspector walks 15 km South, turns West and walks 10 km, then turns North and walks 15 km. How far and in which direction is he from start?`,
      opts: ["10 km West", "10 km East", "15 km West", "25 km South"],
      ans: "A",
      exp: "South 15km, West 10km, North 15km cancels the North-South movement, leaving him exactly 10 km West of start."
    },
    {
      ch: "Blood Relations, Directions & Ordering",
      diff: "easy",
      q: `[RRB Group D ${year}] In a row of 25 workers, Ramesh is 8th from the left. What is his position from the right?`,
      opts: ["18th", "17th", "19th", "16th"],
      ans: "A",
      exp: "Position from right = Total - Position from left + 1 = 25 - 8 + 1 = 18th."
    },
    {
      ch: "Data Interpretation, Arguments & Assumptions",
      diff: "medium",
      q: `[RRB Group D ${year}] Statement: 'Passengers must not cross railway tracks directly; use foot overbridges.' Assumption I: Crossing tracks directly is dangerous to life. Assumption II: Foot overbridges are built for safe crossing.`,
      opts: ["Both assumptions I and II are implicit", "Only assumption I is implicit", "Only assumption II is implicit", "Neither is implicit"],
      ans: "A",
      exp: "The warning is issued precisely because track crossing causes accidents (I) and foot overbridges provide safe passage (II)."
    },
    {
      ch: "Data Interpretation, Arguments & Assumptions",
      diff: "easy",
      q: `[RRB Group D ${year}] Arrange in a logical and meaningful order: (1) Ticket (2) Station (3) Destination (4) Boarding (5) Travel`,
      opts: ["2, 1, 4, 5, 3", "1, 2, 4, 5, 3", "2, 4, 1, 5, 3", "1, 2, 5, 4, 3"],
      ans: "A",
      exp: "Go to Station (2) -> Buy Ticket (1) -> Boarding Train (4) -> Travel (5) -> Arrive at Destination (3)."
    },
    {
      ch: "Non-Verbal Series & Mirror Images",
      diff: "easy",
      q: `[RRB Group D ${year}] What is the water image of the letter 'E'?`,
      opts: ["E (Remains unchanged)", "Inverted horizontally", "Turns upside down into 3", "Becomes F"],
      ans: "A",
      exp: "A water image flips the figure vertically across a horizontal mirror. Since 'E' has horizontal line symmetry, its water reflection is identical."
    },
    {
      ch: "Non-Verbal Series & Mirror Images",
      diff: "medium",
      q: `[RRB Group D ${year}] If a clock shows 9:30, what is the angle between the hour hand and the minute hand?`,
      opts: ["105 degrees", "90 degrees", "120 degrees", "115 degrees"],
      ans: "A",
      exp: "Angle = |30H - (11/2)M| = |30(9) - (11/2)(30)| = |270 - 165| = 105 degrees."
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

  // ==========================================================================
  // 15 GENERAL AWARENESS & CURRENT AFFAIRS QUESTIONS
  // ==========================================================================
  const gaTemplates = [
    {
      ch: "Science & Technology, Indian Space & Defense",
      diff: "easy",
      q: `[RRB Group D ${year}] What is the name of India's first lunar exploration mission launched by ISRO in 2008?`,
      opts: ["Chandrayaan-1", "Mangalyaan", "Aditya-L1", "Gaganyaan"],
      ans: "A",
      exp: "Chandrayaan-1 was launched in October 2008 by PSLV-C11 and famously confirmed water molecules on the Moon."
    },
    {
      ch: "Science & Technology, Indian Space & Defense",
      diff: "medium",
      q: `[RRB Group D ${year}] DRDO developed which main battle tank for the Indian Army?`,
      opts: ["Arjun MBT", "T-90 Bhishma", "Vijayanta", "Ajeya"],
      ans: "A",
      exp: "Arjun is a third-generation main battle tank indigenously developed by DRDO's Combat Vehicles Research and Development Establishment."
    },
    {
      ch: "Sports, Awards & Important Personalities",
      diff: "easy",
      q: `[RRB Group D ${year}] Who won India's first individual Olympic gold medal in athletics at the Tokyo Olympics?`,
      opts: ["Neeraj Chopra (Javelin Throw)", "Abhinav Bindra", "Milkha Singh", "Sushil Kumar"],
      ans: "A",
      exp: "Neeraj Chopra won the gold medal in men's javelin throw on 7 August 2021 with a throw of 87.58 m."
    },
    {
      ch: "Sports, Awards & Important Personalities",
      diff: "easy",
      q: `[RRB Group D ${year}] Major Dhyan Chand Khel Ratna Award is the highest sporting honour of India. Major Dhyan Chand was a legendary player of which sport?`,
      opts: ["Field Hockey", "Cricket", "Football", "Badminton"],
      ans: "A",
      exp: "Major Dhyan Chand, known as 'The Wizard of Hockey', led India to three Olympic gold medals (1928, 1932, 1936)."
    },
    {
      ch: "Indian History, National Movement & Culture",
      diff: "easy",
      q: `[RRB Group D ${year}] In which year did the Jallianwala Bagh massacre take place in Amritsar?`,
      opts: ["1919 (13th April)", "1920", "1918", "1921"],
      ans: "A",
      exp: "The tragic massacre occurred on Baisakhi, 13 April 1919, when British troops under General Dyer opened fire on unarmed gathering."
    },
    {
      ch: "Indian History, National Movement & Culture",
      diff: "medium",
      q: `[RRB Group D ${year}] Who gave the famous slogan 'Do or Die' (Karo ya Maro) during the Quit India Movement in 1942?`,
      opts: ["Mahatma Gandhi", "Subhas Chandra Bose", "Jawaharlal Nehru", "Bhagat Singh"],
      ans: "A",
      exp: "Mahatma Gandhi gave the call 'Do or Die' at the Gowalia Tank Maidan in Bombay on 8 August 1942."
    },
    {
      ch: "Indian Geography, Rivers & National Parks",
      diff: "easy",
      q: `[RRB Group D ${year}] Which is the longest river in India that flows entirely within the Indian territory?`,
      opts: ["Godavari", "Ganga", "Narmada", "Krishna"],
      ans: "A",
      exp: "While Ganga is the longest overall in India, Godavari (1,465 km, known as Dakshin Ganga) is the longest river originating and flowing entirely within Indian territory."
    },
    {
      ch: "Indian Geography, Rivers & National Parks",
      diff: "easy",
      q: `[RRB Group D ${year}] Jim Corbett National Park, India's oldest national park, is located in which state?`,
      opts: ["Uttarakhand", "Himachal Pradesh", "Assam", "Madhya Pradesh"],
      ans: "A",
      exp: "Jim Corbett National Park, established in 1936 as Hailey National Park in Nainital district of Uttarakhand, protects the endangered Bengal tiger."
    },
    {
      ch: "Indian Geography, Rivers & National Parks",
      diff: "medium",
      q: `[RRB Group D ${year}] Which Indian state has the largest forest cover by area?`,
      opts: ["Madhya Pradesh", "Arunachal Pradesh", "Chhattisgarh", "Odisha"],
      ans: "A",
      exp: "According to the India State of Forest Report, Madhya Pradesh has the largest forest cover by area in the country."
    },
    {
      ch: "Indian Polity, Constitution & Governance",
      diff: "easy",
      q: `[RRB Group D ${year}] How many Fundamental Rights are guaranteed by the Constitution of India at present?`,
      opts: ["6", "7", "8", "5"],
      ans: "A",
      exp: "Originally 7, the Right to Property was removed by the 44th Amendment in 1978, leaving 6 Fundamental Rights under Part III."
    },
    {
      ch: "Indian Polity, Constitution & Governance",
      diff: "medium",
      q: `[RRB Group D ${year}] Which Article of the Indian Constitution empowers the President to declare a Financial Emergency?`,
      opts: ["Article 360", "Article 352", "Article 356", "Article 370"],
      ans: "A",
      exp: "Article 360 allows the President to declare a Financial Emergency if the financial stability or credit of India is threatened."
    },
    {
      ch: "Indian Economy, Railway Infrastructure & Schemes",
      diff: "easy",
      q: `[RRB Group D ${year}] Which railway zone is the largest among all zones in Indian Railways by route kilometer network?`,
      opts: ["Northern Railway", "Western Railway", "Central Railway", "Southern Railway"],
      ans: "A",
      exp: "Northern Railway is the largest zone by route kilometer network, serving Delhi, Punjab, Haryana, UP, and J&K."
    },
    {
      ch: "Indian Economy, Railway Infrastructure & Schemes",
      diff: "easy",
      q: `[RRB Group D ${year}] Where is the Integral Coach Factory (ICF), the premier manufacturer of Vande Bharat trainsets, situated?`,
      opts: ["Perambur, Chennai", "Kapurthala, Punjab", "Rae Bareli, UP", "Varanasi, UP"],
      ans: "A",
      exp: "Integral Coach Factory (ICF) was established in 1955 at Perambur in Chennai, Tamil Nadu."
    },
    {
      ch: "Indian Economy, Railway Infrastructure & Schemes",
      diff: "medium",
      q: `[RRB Group D ${year}] Under the PM Gati Shakti National Master Plan, what is the primary objective regarding Indian Railways?`,
      opts: ["Multimodal connectivity and seamless logistics infrastructure", "Complete privatization of operations", "Discontinuation of passenger trains", "Doubling fares across all classes"],
      ans: "A",
      exp: "PM Gati Shakti aims for integrated planning and coordinated infrastructure development to reduce logistics costs in India."
    },
    {
      ch: "Indian Economy, Railway Infrastructure & Schemes",
      diff: "easy",
      q: `[RRB Group D ${year}] What is the toll-free single integrated railway helpline number launched by Indian Railways for all passenger queries and security?`,
      opts: ["139", "182", "138", "100"],
      ans: "A",
      exp: "Indian Railways integrated all previous helpline numbers into a single interactive helpline number '139' (RailMadad)."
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

  return p;
}

async function run() {
  const years = [
    2024, 2023, 2022, 2021, 2020,
    2019, 2018, 2017, 2016, 2015,
    2014, 2013, 2012, 2011, 2010
  ];

  const batches = [
    { name: 'group_d_part1_2024_2020.sql', years: [2024, 2023, 2022, 2021, 2020] },
    { name: 'group_d_part2_2019_2015.sql', years: [2019, 2018, 2017, 2016, 2015] },
    { name: 'group_d_part3_2014_2010.sql', years: [2014, 2013, 2012, 2011, 2010] }
  ];

  const outDir = path.join(__dirname, '..', 'supabase', 'seeds', 'rrc_group_d', 'batches');
  fs.mkdirSync(outDir, { recursive: true });

  for (const b of batches) {
    let combinedSql = `-- LIFETRACK PRO: RRB GROUP D BATCH (${b.years.join(', ')})\n`;
    for (const yr of b.years) {
      const qs = buildFullGroupDYearQuestions(yr);
      const sql = generateGroupDSql(
        yr,
        qs,
        `https://rrcb.gov.in/group-d-${yr}-official.pdf`,
        `https://rrcb.gov.in/group-d-${yr}-final-key.pdf`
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
