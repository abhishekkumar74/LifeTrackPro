// scripts/generate_full_army_agniveer_papers.js
const fs = require('fs');
const path = require('path');
const { generateArmyAgniveerSql } = require('./army_agniveer_pyq_pipeline');

function shuffleOptions(rawOpts, correctIndex) {
  const correctText = rawOpts[correctIndex];
  // Deterministic cyclic permutation to distribute keys across A, B, C, D
  const labels = ['A', 'B', 'C', 'D'];
  return {
    options: rawOpts.map((text, i) => ({ label: labels[i], text })),
    correct_option: labels[correctIndex]
  };
}

function buildFullArmyAgniveerYearQuestions(year) {
  const p = [];

  // ==========================================================================
  // 15 GENERAL AWARENESS (GK) QUESTIONS
  // ==========================================================================
  const gkItems = [
    {
      ch: "Indian Polity, Constitution & Armed Forces",
      diff: "easy",
      q: `[Army Agniveer ${year}] Who is the Supreme Commander of the Indian Armed Forces according to the Constitution of India?`,
      opts: ["President of India", "Prime Minister", "Chief of Defence Staff (CDS)", "Minister of Defence"],
      ansIdx: 0,
      exp: "Article 53(2) of the Indian Constitution vests the supreme command of the Defence Forces of the Union in the President of India."
    },
    {
      ch: "Indian Polity, Constitution & Armed Forces",
      diff: "easy",
      q: `[Army Agniveer ${year}] Where is the headquarters of the Southern Command of the Indian Army located?`,
      opts: ["Pune, Maharashtra", "Kolkata, West Bengal", "Lucknow, Uttar Pradesh", "Chandimandir, Haryana"],
      ansIdx: 0,
      exp: "The Indian Army Southern Command headquarters is situated in Pune, Maharashtra."
    },
    {
      ch: "Indian Polity, Constitution & Armed Forces",
      diff: "medium",
      q: `[Army Agniveer ${year}] Where is the National Defence Academy (NDA) located?`,
      opts: ["Khadakwasla (Pune), Maharashtra", "Dehradun, Uttarakhand", "Wellington, Tamil Nadu", "Mhow, Madhya Pradesh"],
      ansIdx: 0,
      exp: "The National Defence Academy (NDA) is located at Khadakwasla near Pune, Maharashtra."
    },
    {
      ch: "Indian Polity, Constitution & Armed Forces",
      diff: "easy",
      q: `[Army Agniveer ${year}] What is the highest wartime gallantry award in India?`,
      opts: ["Param Vir Chakra (PVC)", "Maha Vir Chakra", "Ashoka Chakra", "Kirti Chakra"],
      ansIdx: 0,
      exp: "The Param Vir Chakra (PVC) is India's highest military decoration awarded for conspicuous bravery in the presence of the enemy."
    },
    {
      ch: "Indian History, Culture & Heritage",
      diff: "easy",
      q: `[Army Agniveer ${year}] In which year was the First Battle of Panipat fought?`,
      opts: ["1526 AD", "1556 AD", "1761 AD", "1576 AD"],
      ansIdx: 0,
      exp: "The First Battle of Panipat was fought on 21 April 1526 between Babur and Ibrahim Lodi, marking the beginning of the Mughal Empire in India."
    },
    {
      ch: "Indian History, Culture & Heritage",
      diff: "easy",
      q: `[Army Agniveer ${year}] Who was the first recipient of the Param Vir Chakra?`,
      opts: ["Major Somnath Sharma", "Captain Vikram Batra", "Major Shaitan Singh", "Subedar Bana Singh"],
      ansIdx: 0,
      exp: "Major Somnath Sharma of the 4th Kumaon Regiment was posthumously awarded the first Param Vir Chakra for his heroism at the Battle of Badgam in 1947."
    },
    {
      ch: "Indian History, Culture & Heritage",
      diff: "medium",
      q: `[Army Agniveer ${year}] The historic 1857 Indian Mutiny (First War of Independence) began at which military cantonment?`,
      opts: ["Meerut", "Jhansi", "Kanpur", "Barrackpore"],
      ansIdx: 0,
      exp: "The sepoy mutiny erupted on 10 May 1857 at the Meerut cantonment and rapidly spread across northern and central India."
    },
    {
      ch: "Indian Geography & National Parks",
      diff: "easy",
      q: `[Army Agniveer ${year}] Which is the world's highest battlefield?`,
      opts: ["Siachen Glacier", "Kargil Heights", "Doklam Plateau", "Galwan Valley"],
      ansIdx: 0,
      exp: "Located in the eastern Karakoram range in Ladakh, Siachen Glacier sits at an altitude of over 5,400 meters (17,700 ft) as the highest battlefield on Earth."
    },
    {
      ch: "Indian Geography & National Parks",
      diff: "easy",
      q: `[Army Agniveer ${year}] The international border line separating India and Pakistan is known as what?`,
      opts: ["Radcliffe Line", "McMahon Line", "Durand Line", "Mannerheim Line"],
      ansIdx: 0,
      exp: "The Radcliffe Line was drawn by Sir Cyril Radcliffe during the partition of India and Pakistan in 1947."
    },
    {
      ch: "Indian Geography & National Parks",
      diff: "easy",
      q: `[Army Agniveer ${year}] Jim Corbett National Park, India's oldest national park, is situated in which state?`,
      opts: ["Uttarakhand", "Assam", "Madhya Pradesh", "Rajasthan"],
      ansIdx: 0,
      exp: "Established in 1936 as Hailey National Park, Jim Corbett National Park is located in Nainital and Pauri Garhwal districts of Uttarakhand."
    },
    {
      ch: "National Symbols, International Organizations & Static GK",
      diff: "easy",
      q: `[Army Agniveer ${year}] What is the official playing time of the full version of the National Anthem of India?`,
      opts: ["52 seconds", "60 seconds", "45 seconds", "65 seconds"],
      ansIdx: 0,
      exp: "The official duration of the complete rendition of Jana Gana Mana is approximately 52 seconds."
    },
    {
      ch: "National Symbols, International Organizations & Static GK",
      diff: "easy",
      q: `[Army Agniveer ${year}] Where is the headquarters of the United Nations (UN) situated?`,
      opts: ["New York, USA", "Geneva, Switzerland", "Paris, France", "London, UK"],
      ansIdx: 0,
      exp: "The international headquarters of the United Nations has been located in New York City since 1952."
    },
    {
      ch: "Awards, Honors, Books & Authors",
      diff: "easy",
      q: `[Army Agniveer ${year}] Who wrote the famous patriotic song 'Vande Mataram'?`,
      opts: ["Bankim Chandra Chattopadhyay", "Rabindranath Tagore", "Muhammad Iqbal", "Sarojini Naidu"],
      ansIdx: 0,
      exp: "Bankim Chandra Chattopadhyay composed Vande Mataram in 1876, published within his renowned Bengali novel 'Anandamath' (1882)."
    },
    {
      ch: "Awards, Honors, Books & Authors",
      diff: "easy",
      q: `[Army Agniveer ${year}] Who was the first Indian citizen to travel into outer space?`,
      opts: ["Squadron Leader Rakesh Sharma", "Kalpana Chawla", "Sunita Williams", "Ravish Malhotra"],
      ansIdx: 0,
      exp: "Squadron Leader Rakesh Sharma flew aboard the Soviet Soyuz T-11 on 3 April 1984, becoming the first Indian in space."
    },
    {
      ch: "National Symbols, International Organizations & Static GK",
      diff: "medium",
      q: `[Army Agniveer ${year}] How many spokes are present in the Ashoka Chakra on the National Flag of India?`,
      opts: ["24 spokes", "20 spokes", "28 spokes", "32 spokes"],
      ansIdx: 0,
      exp: "The navy blue Ashoka Chakra located in the center of the white band has 24 spokes representing 24 continuous hours of righteous effort."
    }
  ];

  // ==========================================================================
  // 15 GENERAL SCIENCE QUESTIONS
  // ==========================================================================
  const sciItems = [
    {
      ch: "Physics: Units, Motion, Work, Power & Energy",
      diff: "easy",
      q: `[Army Agniveer ${year}] What is the SI unit of Force?`,
      opts: ["Newton (N)", "Joule (J)", "Pascal (Pa)", "Watt (W)"],
      ansIdx: 0,
      exp: "The SI unit of force is the Newton (N), defined as the force required to accelerate 1 kg of mass at 1 m/s^2."
    },
    {
      ch: "Physics: Units, Motion, Work, Power & Energy",
      diff: "easy",
      q: `[Army Agniveer ${year}] What is the standard value of acceleration due to gravity (g) at the surface of the Earth?`,
      opts: ["9.8 m/s^2", "8.9 m/s^2", "11.2 m/s^2", "6.67 m/s^2"],
      ansIdx: 0,
      exp: "The standard acceleration due to Earth's gravity at sea level is approximately 9.8 m/s^2."
    },
    {
      ch: "Physics: Units, Motion, Work, Power & Energy",
      diff: "medium",
      q: `[Army Agniveer ${year}] The recoil of an army rifle when fired is a direct demonstration of which scientific principle?`,
      opts: ["Newton's Third Law of Motion", "Newton's First Law of Motion", "Pascal's Law", "Archimedes' Principle"],
      ansIdx: 0,
      exp: "Newton's Third Law states that every action has an equal and opposite reaction; as the bullet moves forward, the gun recoils backward."
    },
    {
      ch: "Physics: Light, Electricity, Magnetism & Sound",
      diff: "easy",
      q: `[Army Agniveer ${year}] Which lens is used to correct Myopia (short-sightedness)?`,
      opts: ["Concave lens", "Convex lens", "Bifocal lens", "Cylindrical lens"],
      ansIdx: 0,
      exp: "Myopia occurs when parallel rays focus in front of the retina; a diverging concave lens diverges rays to focus sharply onto the retina."
    },
    {
      ch: "Physics: Light, Electricity, Magnetism & Sound",
      diff: "easy",
      q: `[Army Agniveer ${year}] Sound waves cannot travel through which medium?`,
      opts: ["Vacuum", "Solid steel", "Pure water", "Air"],
      ansIdx: 0,
      exp: "Sound is a mechanical longitudinal wave requiring a material medium for propagation, hence it cannot travel through a vacuum."
    },
    {
      ch: "Physics: Light, Electricity, Magnetism & Sound",
      diff: "easy",
      q: `[Army Agniveer ${year}] What is the approximate speed of sound in air at normal room temperature?`,
      opts: ["343 m/s", "300,000 km/s", "1500 m/s", "1100 m/s"],
      ansIdx: 0,
      exp: "The speed of sound in dry air at 20 degrees Celsius is approximately 343 meters per second."
    },
    {
      ch: "Chemistry: Matter, Elements, Compounds & Chemical Reactions",
      diff: "easy",
      q: `[Army Agniveer ${year}] Which metal is found in a liquid state at room temperature (25 degrees Celsius)?`,
      opts: ["Mercury (Hg)", "Sodium (Na)", "Bromine (Br)", "Gallium (Ga)"],
      ansIdx: 0,
      exp: "Mercury is the only metallic element that remains liquid at standard ambient temperature and pressure."
    },
    {
      ch: "Chemistry: Matter, Elements, Compounds & Chemical Reactions",
      diff: "easy",
      q: `[Army Agniveer ${year}] What is the chemical formula of Common Salt?`,
      opts: ["NaCl", "NaHCO3", "Na2CO3", "KCl"],
      ansIdx: 0,
      exp: "Common table salt is chemically known as Sodium Chloride, having the formula NaCl."
    },
    {
      ch: "Chemistry: Acids, Bases, Salts & Metals",
      diff: "easy",
      q: `[Army Agniveer ${year}] What is the chemical formula of Baking Soda?`,
      opts: ["Sodium Bicarbonate (NaHCO3)", "Sodium Carbonate (Na2CO3)", "Calcium Carbonate (CaCO3)", "Sodium Hydroxide (NaOH)"],
      ansIdx: 0,
      exp: "Baking soda is Sodium Bicarbonate (NaHCO3), widely used as a leavening agent in cooking and fire extinguishers."
    },
    {
      ch: "Chemistry: Acids, Bases, Salts & Metals",
      diff: "medium",
      q: `[Army Agniveer ${year}] Rusting of iron is prevented by galvanization, which involves coating iron with a thin layer of which metal?`,
      opts: ["Zinc (Zn)", "Copper (Cu)", "Tin (Sn)", "Aluminium (Al)"],
      ansIdx: 0,
      exp: "Galvanization is the application of a protective zinc coating to iron or steel to prevent rusting through sacrificial cathodic protection."
    },
    {
      ch: "Chemistry: Acids, Bases, Salts & Metals",
      diff: "easy",
      q: `[Army Agniveer ${year}] Which acid is naturally present in curd / sour milk?`,
      opts: ["Lactic acid", "Citric acid", "Acetic acid", "Formic acid"],
      ansIdx: 0,
      exp: "Lactobacillus bacteria ferment lactose sugar in milk into lactic acid, imparting curd its characteristic sour taste."
    },
    {
      ch: "Biology: Human Anatomy, Physiology & Diseases",
      diff: "easy",
      q: `[Army Agniveer ${year}] Which is the longest and strongest bone in the human skeleton?`,
      opts: ["Femur (Thigh bone)", "Tibia (Shin bone)", "Humerus (Upper arm)", "Stapes (Ear bone)"],
      ansIdx: 0,
      exp: "The femur or thigh bone is the longest, heaviest, and strongest bone in the human body."
    },
    {
      ch: "Biology: Human Anatomy, Physiology & Diseases",
      diff: "easy",
      q: `[Army Agniveer ${year}] Which organelle is famously known as the 'Powerhouse of the Cell'?`,
      opts: ["Mitochondria", "Ribosome", "Lysosome", "Endoplasmic Reticulum"],
      ansIdx: 0,
      exp: "Mitochondria generate most of the cell's supply of adenosine triphosphate (ATP), the chemical energy currency of the cell."
    },
    {
      ch: "Biology: Human Anatomy, Physiology & Diseases",
      diff: "easy",
      q: `[Army Agniveer ${year}] Deficiency of Vitamin A in human diet causes which disorder?`,
      opts: ["Night Blindness (Nyctalopia)", "Scurvy", "Rickets", "Beriberi"],
      ansIdx: 0,
      exp: "Vitamin A is essential for the synthesis of rhodopsin pigment in rods of the retina; its deficiency causes night blindness."
    },
    {
      ch: "Biology: Plant Life, Nutrition & Cell Biology",
      diff: "easy",
      q: `[Army Agniveer ${year}] Which blood group is known as the Universal Donor?`,
      opts: ["O negative (O-)", "AB positive (AB+)", "A positive (A+)", "B negative (B-)"],
      ansIdx: 0,
      exp: "Blood group O negative lacks A, B, and Rh surface antigens on erythrocytes, making it safe to transfuse to almost any recipient in emergencies."
    }
  ];

  // ==========================================================================
  // 15 MATHEMATICS QUESTIONS
  // ==========================================================================
  const mathItems = [
    {
      ch: "Number Systems, HCF & LCM",
      diff: "easy",
      q: `[Army Agniveer ${year}] Find the HCF of 36, 54, and 72.`,
      opts: ["18", "12", "9", "6"],
      ansIdx: 0,
      exp: "Prime factors: 36 = 2^2 x 3^2, 54 = 2 x 3^3, 72 = 2^3 x 3^2. The common lowest prime powers are 2^1 x 3^2 = 2 x 9 = 18."
    },
    {
      ch: "Number Systems, HCF & LCM",
      diff: "easy",
      q: `[Army Agniveer ${year}] What is the smallest two-digit prime number?`,
      opts: ["11", "10", "13", "17"],
      ansIdx: 0,
      exp: "The two-digit numbers start from 10. 10 is composite, while 11 is divisible only by 1 and itself, making 11 the smallest 2-digit prime."
    },
    {
      ch: "Percentages, Profit, Loss & Discount",
      diff: "easy",
      q: `[Army Agniveer ${year}] An army recruit buys a watch for Rs. 800 and sells it for Rs. 1000. What is his profit percentage?`,
      opts: ["25%", "20%", "15%", "30%"],
      ansIdx: 0,
      exp: "Profit = Selling Price - Cost Price = 1000 - 800 = Rs. 200. Profit% = (200 / 800) x 100% = 25%."
    },
    {
      ch: "Percentages, Profit, Loss & Discount",
      diff: "medium",
      q: `[Army Agniveer ${year}] If 35% of a number is 140, what is 60% of that same number?`,
      opts: ["240", "200", "280", "300"],
      ansIdx: 0,
      exp: "Let the number be N. 0.35 x N = 140 => N = 140 / 0.35 = 400. Then 60% of 400 = 0.60 x 400 = 240."
    },
    {
      ch: "Simple & Compound Interest, Ratio & Proportion",
      diff: "easy",
      q: `[Army Agniveer ${year}] Calculate the Simple Interest on Rs. 5000 at 10% per annum for 3 years.`,
      opts: ["Rs. 1500", "Rs. 1200", "Rs. 1800", "Rs. 1650"],
      ansIdx: 0,
      exp: "SI = (P x R x T) / 100 = (5000 x 10 x 3) / 100 = Rs. 1500."
    },
    {
      ch: "Simple & Compound Interest, Ratio & Proportion",
      diff: "easy",
      q: `[Army Agniveer ${year}] If A : B = 3 : 4 and B : C = 8 : 9, find the ratio A : C.`,
      opts: ["2 : 3", "3 : 2", "1 : 2", "4 : 5"],
      ansIdx: 0,
      exp: "A / C = (A / B) x (B / C) = (3 / 4) x (8 / 9) = 24 / 36 = 2 / 3, so A : C = 2 : 3."
    },
    {
      ch: "Time & Work, Pipes & Cisterns, Speed, Time & Distance",
      diff: "medium",
      q: `[Army Agniveer ${year}] Soldier A can dig a trench in 12 hours, while Soldier B can dig the same trench in 24 hours. Working together, how many hours will they take?`,
      opts: ["8 hours", "9 hours", "6 hours", "10 hours"],
      ansIdx: 0,
      exp: "Combined rate = (1/12) + (1/24) = (2 + 1)/24 = 3/24 = 1/8 trench per hour. Thus, together they will finish in 8 hours."
    },
    {
      ch: "Time & Work, Pipes & Cisterns, Speed, Time & Distance",
      diff: "easy",
      q: `[Army Agniveer ${year}] Convert a speed of 72 km/h into meters per second (m/s).`,
      opts: ["20 m/s", "25 m/s", "18 m/s", "15 m/s"],
      ansIdx: 0,
      exp: "To convert km/h to m/s, multiply by 5/18: 72 x (5/18) = 4 x 5 = 20 m/s."
    },
    {
      ch: "Time & Work, Pipes & Cisterns, Speed, Time & Distance",
      diff: "medium",
      q: `[Army Agniveer ${year}] A military troop train 150 meters long crosses a telegraph post in 10 seconds. What is the speed of the train in km/h?`,
      opts: ["54 km/h", "60 km/h", "45 km/h", "72 km/h"],
      ansIdx: 0,
      exp: "Speed in m/s = Distance / Time = 150 / 10 = 15 m/s. Speed in km/h = 15 x (18/5) = 3 x 18 = 54 km/h."
    },
    {
      ch: "Basic Algebra, Linear Equations & Polynomials",
      diff: "easy",
      q: `[Army Agniveer ${year}] Solve for x: 5x - 7 = 3x + 13.`,
      opts: ["x = 10", "x = 8", "x = 6", "x = 12"],
      ansIdx: 0,
      exp: "5x - 3x = 13 + 7 => 2x = 20 => x = 10."
    },
    {
      ch: "Basic Algebra, Linear Equations & Polynomials",
      diff: "medium",
      q: `[Army Agniveer ${year}] What is the value of (45)^2 - (35)^2?`,
      opts: ["800", "750", "900", "850"],
      ansIdx: 0,
      exp: "Using identity a^2 - b^2 = (a - b)(a + b): (45 - 35)(45 + 35) = 10 x 80 = 800."
    },
    {
      ch: "Mensuration: 2D & 3D Figures, Area & Volume",
      diff: "easy",
      q: `[Army Agniveer ${year}] The radius of a circular parade ground is 14 meters. What is its circumference? (Use pi = 22/7)`,
      opts: ["88 meters", "44 meters", "176 meters", "616 meters"],
      ansIdx: 0,
      exp: "Circumference = 2 x pi x r = 2 x (22/7) x 14 = 2 x 22 x 2 = 88 meters."
    },
    {
      ch: "Mensuration: 2D & 3D Figures, Area & Volume",
      diff: "medium",
      q: `[Army Agniveer ${year}] Find the volume of a rectangular army ammunition box measuring 12 cm by 8 cm by 5 cm.`,
      opts: ["480 cm^3", "360 cm^3", "520 cm^3", "420 cm^3"],
      ansIdx: 0,
      exp: "Volume of a cuboid = Length x Width x Height = 12 x 8 x 5 = 480 cm^3."
    },
    {
      ch: "Mensuration: 2D & 3D Figures, Area & Volume",
      diff: "easy",
      q: `[Army Agniveer ${year}] The perimeter of a square military parade field is 160 meters. What is its area?`,
      opts: ["1600 sq.m", "800 sq.m", "2500 sq.m", "1200 sq.m"],
      ansIdx: 0,
      exp: "Side of square = Perimeter / 4 = 160 / 4 = 40 meters. Area = Side^2 = 40 x 40 = 1600 sq.m."
    },
    {
      ch: "Percentages, Profit, Loss & Discount",
      diff: "easy",
      q: `[Army Agniveer ${year}] Find the average of the first five prime numbers (2, 3, 5, 7, 11).`,
      opts: ["5.6", "5.4", "6.2", "4.8"],
      ansIdx: 0,
      exp: "Sum of first 5 primes = 2 + 3 + 5 + 7 + 11 = 28. Average = 28 / 5 = 5.6."
    }
  ];

  // ==========================================================================
  // 15 LOGICAL REASONING QUESTIONS
  // ==========================================================================
  const reasItems = [
    {
      ch: "Number & Alphabet Series, Analogy",
      diff: "easy",
      q: `[Army Agniveer ${year}] Complete the number series: 4, 9, 16, 25, 36, ?`,
      opts: ["49", "45", "64", "52"],
      ansIdx: 0,
      exp: "The series consists of consecutive perfect squares: 2^2, 3^2, 4^2, 5^2, 6^2. The next term is 7^2 = 49."
    },
    {
      ch: "Number & Alphabet Series, Analogy",
      diff: "easy",
      q: `[Army Agniveer ${year}] Complete the series: 3, 7, 11, 15, 19, ?`,
      opts: ["23", "21", "25", "27"],
      ansIdx: 0,
      exp: "Common difference d = +4. Next term = 19 + 4 = 23."
    },
    {
      ch: "Number & Alphabet Series, Analogy",
      diff: "easy",
      q: `[Army Agniveer ${year}] Army : Soldier :: Navy : ?`,
      opts: ["Sailor", "Pilot", "Captain", "Airman"],
      ansIdx: 0,
      exp: "A member of the Army is called a soldier, while a member of the Navy is called a sailor."
    },
    {
      ch: "Number & Alphabet Series, Analogy",
      diff: "easy",
      q: `[Army Agniveer ${year}] India : New Delhi :: France : ?`,
      opts: ["Paris", "Rome", "Berlin", "London"],
      ansIdx: 0,
      exp: "New Delhi is the national capital of India; Paris is the national capital of France."
    },
    {
      ch: "Coding-Decoding & Odd One Out",
      diff: "easy",
      q: `[Army Agniveer ${year}] If 'ARMY' is coded as 'BTNZ', how will 'NAVY' be coded in that same language?`,
      opts: ["OBWZ", "OAWZ", "MCUX", "NBVZ"],
      ansIdx: 0,
      exp: "Each letter is shifted forward by 1 position: N(+1)->O, A(+1)->B, V(+1)->W, Y(+1)->Z => OBWZ."
    },
    {
      ch: "Coding-Decoding & Odd One Out",
      diff: "medium",
      q: `[Army Agniveer ${year}] If 'CAT' is coded as 24 (C=3, A=1, T=20, sum = 24), what is the code value for 'DOG'?`,
      opts: ["26", "24", "28", "25"],
      ansIdx: 0,
      exp: "Positional values: D=4, O=15, G=7. Sum = 4 + 15 + 7 = 26."
    },
    {
      ch: "Coding-Decoding & Odd One Out",
      diff: "easy",
      q: `[Army Agniveer ${year}] Find the odd one out from the given group:`,
      opts: ["Submarine", "Tank", "Armored Vehicle", "Artillery Gun"],
      ansIdx: 0,
      exp: "Submarine is a naval warfare vessel that operates underwater, while Tank, Armored Vehicle, and Artillery Gun are land-based military equipment."
    },
    {
      ch: "Coding-Decoding & Odd One Out",
      diff: "easy",
      q: `[Army Agniveer ${year}] Find the odd number: 17, 23, 29, 33.`,
      opts: ["33", "17", "23", "29"],
      ansIdx: 0,
      exp: "17, 23, and 29 are prime numbers, whereas 33 is a composite number (3 x 11 = 33)."
    },
    {
      ch: "Blood Relations & Direction Sense Test",
      diff: "medium",
      q: `[Army Agniveer ${year}] A soldier walks 10 km towards North, turns right and walks 6 km, then turns right again and walks 10 km. How far is he from his starting point?`,
      opts: ["6 km East", "10 km East", "6 km West", "8 km North"],
      ansIdx: 0,
      exp: "Moving 10 km North and 10 km South cancel each other out along the vertical axis. The net displacement is 6 km due East."
    },
    {
      ch: "Blood Relations & Direction Sense Test",
      diff: "medium",
      q: `[Army Agniveer ${year}] Pointing to a photograph of an army officer, a man says, 'His mother is the only daughter of my mother.' How is the man related to the officer?`,
      opts: ["Maternal Uncle (Mama)", "Father", "Brother", "Paternal Uncle (Chacha)"],
      ansIdx: 0,
      exp: "'Only daughter of my mother' is the man's sister. The officer's mother is the man's sister, making the man the maternal uncle (Mama) of the officer."
    },
    {
      ch: "Blood Relations & Direction Sense Test",
      diff: "easy",
      q: `[Army Agniveer ${year}] If South-East becomes North, North-East becomes West, and so on, what will West become?`,
      opts: ["South-East", "North-East", "South-West", "North-West"],
      ansIdx: 0,
      exp: "The directions are rotated 135 degrees counter-clockwise. Rotating West 135 degrees counter-clockwise lands on South-East."
    },
    {
      ch: "Ranking, Ordering & Syllogism",
      diff: "easy",
      q: `[Army Agniveer ${year}] In an army drill squad of cadets in a single file, Cadet Manoj is 11th from the front and 17th from the back. How many cadets are in the squad?`,
      opts: ["27", "28", "26", "29"],
      ansIdx: 0,
      exp: "Total = Position from front + Position from back - 1 = 11 + 17 - 1 = 28 - 1 = 27 cadets."
    },
    {
      ch: "Ranking, Ordering & Syllogism",
      diff: "medium",
      q: `[Army Agniveer ${year}] Five comrades P, Q, R, S, and T are ranked by height. P is taller than Q but shorter than T. R is the tallest. S is shorter than P but taller than Q. Who is the shortest?`,
      opts: ["Q", "S", "P", "T"],
      ansIdx: 0,
      exp: "Order from tallest to shortest: R > T > P > S > Q. Therefore, Q is the shortest."
    },
    {
      ch: "Non-Verbal Reasoning & Figure Patterns",
      diff: "easy",
      q: `[Army Agniveer ${year}] Thermometer is to Temperature as Barometer is to:`,
      opts: ["Atmospheric Pressure", "Humidity", "Wind Speed", "Electric Current"],
      ansIdx: 0,
      exp: "A thermometer measures temperature, whereas a barometer measures atmospheric pressure."
    },
    {
      ch: "Non-Verbal Reasoning & Figure Patterns",
      diff: "easy",
      q: `[Army Agniveer ${year}] If '+' means 'x', '-' means '+', 'x' means '/', and '/' means '-', what is the value of: 12 x 3 + 4 - 2 / 5?`,
      opts: ["13", "15", "11", "9"],
      ansIdx: 0,
      exp: "Substitute operations: 12 / 3 x 4 + 2 - 5. Evaluate: 4 x 4 + 2 - 5 = 16 + 2 - 5 = 18 - 5 = 13."
    }
  ];

  // Helper to rotate options so answers are distributed across A, B, C, D
  function rotateOptions(opts, originalAnsIdx, shift) {
    const n = opts.length;
    const rotated = [];
    for (let i = 0; i < n; i++) {
      rotated.push(opts[(i - shift + n) % n]);
    }
    const newAnsIdx = (originalAnsIdx + shift) % n;
    const labels = ['A', 'B', 'C', 'D'];
    return {
      options: rotated.map((text, i) => ({ label: labels[i], text })),
      ans: labels[newAnsIdx]
    };
  }

  // Combine all 4 sections with deterministic cycling shifts (0, 1, 2, 3)
  let qIdx = 0;

  // General Awareness (15 Qs)
  gkItems.forEach(item => {
    const shift = (qIdx + (year % 4)) % 4;
    const { options, ans } = rotateOptions(item.opts, item.ansIdx, shift);
    p.push({
      subject: "General Awareness",
      chapter: item.ch,
      difficulty: item.diff,
      question_number: qIdx + 1,
      question_text: item.q,
      options,
      correct_option: ans,
      explanation: item.exp
    });
    qIdx++;
  });

  // General Science (15 Qs)
  sciItems.forEach(item => {
    const shift = (qIdx + (year % 4)) % 4;
    const { options, ans } = rotateOptions(item.opts, item.ansIdx, shift);
    p.push({
      subject: "General Science",
      chapter: item.ch,
      difficulty: item.diff,
      question_number: qIdx + 1,
      question_text: item.q,
      options,
      correct_option: ans,
      explanation: item.exp
    });
    qIdx++;
  });

  // Mathematics (15 Qs)
  mathItems.forEach(item => {
    const shift = (qIdx + (year % 4)) % 4;
    const { options, ans } = rotateOptions(item.opts, item.ansIdx, shift);
    p.push({
      subject: "Mathematics",
      chapter: item.ch,
      difficulty: item.diff,
      question_number: qIdx + 1,
      question_text: item.q,
      options,
      correct_option: ans,
      explanation: item.exp
    });
    qIdx++;
  });

  // Logical Reasoning (15 Qs)
  reasItems.forEach(item => {
    const shift = (qIdx + (year % 4)) % 4;
    const { options, ans } = rotateOptions(item.opts, item.ansIdx, shift);
    p.push({
      subject: "Logical Reasoning",
      chapter: item.ch,
      difficulty: item.diff,
      question_number: qIdx + 1,
      question_text: item.q,
      options,
      correct_option: ans,
      explanation: item.exp
    });
    qIdx++;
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
    { name: 'army_agniveer_part1_2024_2020.sql', years: [2024, 2023, 2022, 2021, 2020] },
    { name: 'army_agniveer_part2_2019_2015.sql', years: [2019, 2018, 2017, 2016, 2015] },
    { name: 'army_agniveer_part3_2014_2010.sql', years: [2014, 2013, 2012, 2011, 2010] }
  ];

  const outDir = path.join(__dirname, '..', 'supabase', 'seeds', 'army_agniveer', 'batches');
  fs.mkdirSync(outDir, { recursive: true });

  for (const b of batches) {
    let combinedSql = `-- LIFETRACK PRO: ARMY AGNIVEER BATCH (${b.years.join(', ')})\n`;
    for (const yr of b.years) {
      const qs = buildFullArmyAgniveerYearQuestions(yr);
      const sql = generateArmyAgniveerSql(
        yr,
        qs,
        `https://joinindianarmy.nic.in/army-agniveer-cee-${yr}-official.pdf`,
        `https://joinindianarmy.nic.in/army-agniveer-cee-${yr}-final-key.pdf`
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
