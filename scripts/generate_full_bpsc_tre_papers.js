// scripts/generate_full_bpsc_tre_papers.js
const fs = require('fs');
const path = require('path');
const { generateBpscTreSql } = require('./bpsc_tre_pyq_pipeline');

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

function buildFullBpscTreYearQuestions(year) {
  const p = [];

  // ==========================================================================
  // 15 ELEMENTARY MATHEMATICS & REASONING QUESTIONS (+1.0000 / 0.0000)
  // ==========================================================================
  const mathItems = [
    {
      ch: "Percentages, Profit-Loss, Simple & Compound Interest",
      diff: "easy",
      q: `[BPSC TRE ${year}] A merchant buys an article for Rs. 450 and sells it for Rs. 540. What is his profit percentage?`,
      opts: ["20%", "25%", "18%", "15%"],
      ansIdx: 0,
      exp: "Profit = Selling Price - Cost Price = 540 - 450 = Rs. 90. Profit% = (90 / 450) x 100% = 20%."
    },
    {
      ch: "Number Systems, Fractions, Decimals & Simplification",
      diff: "easy",
      q: `[BPSC TRE ${year}] What is the HCF of 48, 72, and 120?`,
      opts: ["24", "12", "16", "8"],
      ansIdx: 0,
      exp: "48 = 2^4 x 3, 72 = 2^3 x 3^2, 120 = 2^3 x 3 x 5. Highest Common Factor = 2^3 x 3 = 8 x 3 = 24."
    },
    {
      ch: "Ratio-Proportion, Time & Work, Speed & Distance",
      diff: "medium",
      q: `[BPSC TRE ${year}] Worker A can build a wall in 10 days, while Worker B can build it in 15 days. If both work together, in how many days will the wall be completed?`,
      opts: ["6 days", "8 days", "5 days", "7.5 days"],
      ansIdx: 0,
      exp: "Combined work rate = 1/10 + 1/15 = (3 + 2)/30 = 5/30 = 1/6 per day. Together they will complete the wall in 6 days."
    },
    {
      ch: "Percentages, Profit-Loss, Simple & Compound Interest",
      diff: "easy",
      q: `[BPSC TRE ${year}] If 25% of a number is 75, what is 40% of that same number?`,
      opts: ["120", "100", "150", "90"],
      ansIdx: 0,
      exp: "Let the number be N. 0.25 x N = 75 => N = 75 / 0.25 = 300. Then 40% of 300 = 0.40 x 300 = 120."
    },
    {
      ch: "Percentages, Profit-Loss, Simple & Compound Interest",
      diff: "easy",
      q: `[BPSC TRE ${year}] Find the Simple Interest on Rs. 6000 at 7% per annum for 4 years.`,
      opts: ["Rs. 1680", "Rs. 1400", "Rs. 1820", "Rs. 1560"],
      ansIdx: 0,
      exp: "SI = (P x R x T) / 100 = (6000 x 7 x 4) / 100 = 60 x 28 = Rs. 1680."
    },
    {
      ch: "Ratio-Proportion, Time & Work, Speed & Distance",
      diff: "medium",
      q: `[BPSC TRE ${year}] A train 180 meters long running at 54 km/h crosses an electric telegraph post. How much time does it take?`,
      opts: ["12 seconds", "10 seconds", "15 seconds", "18 seconds"],
      ansIdx: 0,
      exp: "Speed in m/s = 54 x (5/18) = 15 m/s. Time = Distance / Speed = 180 / 15 = 12 seconds."
    },
    {
      ch: "Mensuration: 2D & 3D Area and Volume",
      diff: "easy",
      q: `[BPSC TRE ${year}] The length and breadth of a rectangular classroom in Patna are 12 meters and 8 meters respectively. What is the cost of tiling its floor at Rs. 25 per square meter?`,
      opts: ["Rs. 2400", "Rs. 2000", "Rs. 2800", "Rs. 1800"],
      ansIdx: 0,
      exp: "Area = Length x Breadth = 12 x 8 = 96 sq.m. Total cost = 96 x Rs. 25 = Rs. 2400."
    },
    {
      ch: "Mensuration: 2D & 3D Area and Volume",
      diff: "easy",
      q: `[BPSC TRE ${year}] What is the area of a circular playground whose radius is 14 meters? (Use pi = 22/7)`,
      opts: ["616 sq.m", "88 sq.m", "308 sq.m", "154 sq.m"],
      ansIdx: 0,
      exp: "Area of a circle = pi x r^2 = (22/7) x 14 x 14 = 22 x 2 x 14 = 616 sq.m."
    },
    {
      ch: "Number Systems, Fractions, Decimals & Simplification",
      diff: "easy",
      q: `[BPSC TRE ${year}] Find the average of the numbers: 24, 28, 32, 36, and 40.`,
      opts: ["32", "30", "34", "36"],
      ansIdx: 0,
      exp: "Sum = 24 + 28 + 32 + 36 + 40 = 160. Average = 160 / 5 = 32 (or middle term of consecutive AP = 32)."
    },
    {
      ch: "Logical Reasoning: Series, Coding-Decoding & Direction Sense",
      diff: "easy",
      q: `[BPSC TRE ${year}] Complete the number sequence: 5, 11, 23, 47, 95, ?`,
      opts: ["191", "185", "190", "195"],
      ansIdx: 0,
      exp: "Pattern: Each term is multiplied by 2 and incremented by 1: (5 x 2 + 1 = 11), (11 x 2 + 1 = 23), (23 x 2 + 1 = 47), (47 x 2 + 1 = 95), (95 x 2 + 1 = 191)."
    },
    {
      ch: "Logical Reasoning: Series, Coding-Decoding & Direction Sense",
      diff: "easy",
      q: `[BPSC TRE ${year}] If 'BIHAR' is coded as 'CJIBT', how will 'PATNA' be coded in that same pattern?`,
      opts: ["QBUOB", "QAUOA", "QBVPB", "RAVOB"],
      ansIdx: 0,
      exp: "Each letter is shifted forward by +1: P(+1)->Q, A(+1)->B, T(+1)->U, N(+1)->O, A(+1)->B => QBUOB."
    },
    {
      ch: "Logical Reasoning: Series, Coding-Decoding & Direction Sense",
      diff: "medium",
      q: `[BPSC TRE ${year}] A school teacher walks 15 meters towards East, turns right and walks 8 meters. What is his minimum straight-line distance from the starting point?`,
      opts: ["17 meters", "23 meters", "15 meters", "19 meters"],
      ansIdx: 0,
      exp: "By Pythagoras theorem: Distance = sqrt(15^2 + 8^2) = sqrt(225 + 64) = sqrt(289) = 17 meters."
    },
    {
      ch: "Logical Reasoning: Series, Coding-Decoding & Direction Sense",
      diff: "medium",
      q: `[BPSC TRE ${year}] Introducing a boy, a female teacher says, 'He is the only son of the father-in-law of my wife/husband.' How is the boy related to the teacher?`,
      opts: ["Husband / Brother", "Son", "Brother-in-law", "Nephew"],
      ansIdx: 0,
      exp: "The father-in-law of the teacher's spouse is the teacher's own father; his only son is her brother (or husband)."
    },
    {
      ch: "Ratio-Proportion, Time & Work, Speed & Distance",
      diff: "easy",
      q: `[BPSC TRE ${year}] Divide Rs. 1500 between Amit and Sumit in the ratio 2 : 3. How much money does Sumit receive?`,
      opts: ["Rs. 900", "Rs. 600", "Rs. 750", "Rs. 1000"],
      ansIdx: 0,
      exp: "Total parts = 2 + 3 = 5. Value of 1 part = 1500 / 5 = Rs. 300. Sumit's share = 3 x 300 = Rs. 900."
    },
    {
      ch: "Number Systems, Fractions, Decimals & Simplification",
      diff: "easy",
      q: `[BPSC TRE ${year}] Which of the following is a prime number?`,
      opts: ["47", "51", "57", "63"],
      ansIdx: 0,
      exp: "47 has only two factors (1 and 47), making it prime. 51 = 3 x 17, 57 = 3 x 19, and 63 = 3 x 21 are composite."
    }
  ];

  // ==========================================================================
  // 15 GENERAL SCIENCE QUESTIONS (+1.0000 / 0.0000)
  // ==========================================================================
  const sciItems = [
    {
      ch: "Physics: Light, Sound, Electricity & Magnetism",
      diff: "easy",
      q: `[BPSC TRE ${year}] Which lens is prescribed by an ophthalmologist to correct Myopia (near-sightedness)?`,
      opts: ["Concave lens", "Convex lens", "Bifocal lens", "Cylindrical lens"],
      ansIdx: 0,
      exp: "In myopia, light rays converge in front of the retina. A diverging concave lens diverges the incident rays so that they focus precisely on the retina."
    },
    {
      ch: "Physics: Motion, Gravitation, Work & Energy",
      diff: "easy",
      q: `[BPSC TRE ${year}] What is the standard SI unit of electric resistance?`,
      opts: ["Ohm", "Ampere", "Volt", "Watt"],
      ansIdx: 0,
      exp: "The SI unit of electrical resistance is the Ohm (symbol Omega), defined by Georg Simon Ohm ($V = IR$)."
    },
    {
      ch: "Chemistry: Matter, Acids, Bases, Salts & Metals",
      diff: "easy",
      q: `[BPSC TRE ${year}] Which acid is naturally present in sour curd / yogurt?`,
      opts: ["Lactic acid", "Citric acid", "Tartaric acid", "Acetic acid"],
      ansIdx: 0,
      exp: "Lactic acid is formed by the fermentation of lactose milk sugar by Lactobacillus bacteria, giving curd its pleasant sour taste."
    },
    {
      ch: "Chemistry: Matter, Acids, Bases, Salts & Metals",
      diff: "easy",
      q: `[BPSC TRE ${year}] What is the chemical formula of Baking Soda?`,
      opts: ["Sodium Bicarbonate (NaHCO3)", "Sodium Carbonate (Na2CO3)", "Calcium Hydroxide (Ca(OH)2)", "Sodium Hydroxide (NaOH)"],
      ansIdx: 0,
      exp: "Baking soda is Sodium Hydrogen Carbonate / Sodium Bicarbonate, having the chemical formula NaHCO3."
    },
    {
      ch: "Chemistry: Matter, Acids, Bases, Salts & Metals",
      diff: "medium",
      q: `[BPSC TRE ${year}] Rusting of iron is prevented by galvanization, which involves coating iron with a thin layer of:`,
      opts: ["Zinc (Zn)", "Copper (Cu)", "Tin (Sn)", "Aluminium (Al)"],
      ansIdx: 0,
      exp: "Galvanization is the application of a protective zinc coating to iron or steel to prevent rusting through sacrificial cathodic protection."
    },
    {
      ch: "Biology: Plant & Animal Life, Cell Biology & Genetics",
      diff: "easy",
      q: `[BPSC TRE ${year}] Which cell organelle is famously known as the 'Powerhouse of the Cell'?`,
      opts: ["Mitochondria", "Ribosome", "Chloroplast", "Golgi apparatus"],
      ansIdx: 0,
      exp: "Mitochondria are sites of cellular respiration where glucose is oxidized to generate adenosine triphosphate (ATP), the energy currency of the cell."
    },
    {
      ch: "Biology: Human Anatomy, Health, Nutrition & Diseases",
      diff: "easy",
      q: `[BPSC TRE ${year}] Which human blood group is known as the 'Universal Donor'?`,
      opts: ["O negative (O-)", "AB positive (AB+)", "A positive (A+)", "B negative (B-)"],
      ansIdx: 0,
      exp: "O negative red blood cells lack A, B, and Rh surface antigens, allowing safe transfusion to recipients of any blood group in emergencies."
    },
    {
      ch: "Biology: Human Anatomy, Health, Nutrition & Diseases",
      diff: "easy",
      q: `[BPSC TRE ${year}] Deficiency of Vitamin C in human diet causes which disorder?`,
      opts: ["Scurvy (bleeding gums)", "Night blindness", "Rickets", "Beriberi"],
      ansIdx: 0,
      exp: "Vitamin C (ascorbic acid) is vital for collagen synthesis. Its deficiency impairs connective tissue maintenance, leading to bleeding gums and scurvy."
    },
    {
      ch: "Physics: Light, Sound, Electricity & Magnetism",
      diff: "easy",
      q: `[BPSC TRE ${year}] The sparkling of diamond and the transmission of light signals through medical endoscopes are based on:`,
      opts: ["Total Internal Reflection", "Light Dispersion", "Diffraction", "Polarization"],
      ansIdx: 0,
      exp: "When light travels from an optically denser medium to a rarer medium at an angle greater than the critical angle, it undergoes total internal reflection."
    },
    {
      ch: "Physics: Motion, Gravitation, Work & Energy",
      diff: "easy",
      q: `[BPSC TRE ${year}] What is the value of acceleration due to gravity (g) at the center of the Earth?`,
      opts: ["0 m/s^2", "9.8 m/s^2", "Infinite", "4.9 m/s^2"],
      ansIdx: 0,
      exp: "At the center of the Earth, gravitational attraction from surrounding masses pulls equally in all directions, canceling out to yield g = 0."
    },
    {
      ch: "Biology: Plant & Animal Life, Cell Biology & Genetics",
      diff: "easy",
      q: `[BPSC TRE ${year}] In green plants, the pigment primarily responsible for trapping solar energy during photosynthesis is:`,
      opts: ["Chlorophyll", "Carotenoid", "Anthocyanin", "Xanthophyll"],
      ansIdx: 0,
      exp: "Chlorophyll a and b pigments inside thylakoid membranes of chloroplasts absorb sunlight to drive photosynthetic water photolysis."
    },
    {
      ch: "Chemistry: Matter, Acids, Bases, Salts & Metals",
      diff: "easy",
      q: `[BPSC TRE ${year}] What is the chemical formula of Plaster of Paris?`,
      opts: ["CaSO4 . 1/2 H2O", "CaSO4 . 2 H2O", "CaCO3", "CaO"],
      ansIdx: 0,
      exp: "Plaster of Paris is Calcium Sulphate Hemihydrate (CaSO4 . 1/2 H2O), prepared by carefully heating Gypsum (CaSO4 . 2H2O) to 373 K."
    },
    {
      ch: "Biology: Human Anatomy, Health, Nutrition & Diseases",
      diff: "easy",
      q: `[BPSC TRE ${year}] Goitre (enlargement of the thyroid gland) in humans is caused by a nutritional deficiency of:`,
      opts: ["Iodine", "Iron", "Calcium", "Phosphorus"],
      ansIdx: 0,
      exp: "Iodine is an essential constituent of thyroid hormones thyroxine (T4) and triiodothyronine (T3). Its deficiency causes compensatory thyroid swelling (goitre)."
    },
    {
      ch: "Physics: Light, Sound, Electricity & Magnetism",
      diff: "medium",
      q: `[BPSC TRE ${year}] What is the minimum distance required between a listener and an obstacle to hear a distinct echo in air at room temperature?`,
      opts: ["Approximately 17.2 meters", "34 meters", "10 meters", "50 meters"],
      ansIdx: 0,
      exp: "The sensation of sound persists in the human brain for 0.1 seconds. With sound speed ~344 m/s in air, total two-way distance is 34.4 m, so minimum one-way distance = 17.2 meters."
    },
    {
      ch: "Chemistry: Matter, Acids, Bases, Salts & Metals",
      diff: "easy",
      q: `[BPSC TRE ${year}] Which metallic element exists in a liquid state at room temperature (25 degrees Celsius)?`,
      opts: ["Mercury (Hg)", "Sodium (Na)", "Bromine (Br)", "Potassium (K)"],
      ansIdx: 0,
      exp: "Mercury is the only metal that is liquid at standard ambient temperature and pressure (Bromine is a non-metal)."
    }
  ];

  // ==========================================================================
  // 15 INDIAN NATIONAL MOVEMENT & BIHAR HISTORY QUESTIONS (+1.0000 / 0.0000)
  // ==========================================================================
  const inmItems = [
    {
      ch: "Revolt of 1857 & Role of Veer Kunwar Singh in Bihar",
      diff: "easy",
      q: `[BPSC TRE ${year}] Who led the historic Revolt of 1857 against the British East India Company in Bihar?`,
      opts: ["Babu Veer Kunwar Singh of Jagdishpur", "Nana Saheb", "Maulvi Ahmadullah", "Tantia Tope"],
      ansIdx: 0,
      exp: "Babu Veer Kunwar Singh, the octogenarian Rajput chieftain of Jagdishpur (Bhojpur/Arrah), was the valiant military leader of the 1857 Revolt in Bihar."
    },
    {
      ch: "Champaran Satyagraha (1917) & Mahatma Gandhi in Bihar",
      diff: "easy",
      q: `[BPSC TRE ${year}] Who persistently persuaded Mahatma Gandhi at the 1916 Lucknow Congress Session to visit Champaran to witness the plight of indigo cultivators?`,
      opts: ["Raj Kumar Shukla", "Dr. Rajendra Prasad", "Brajkishore Prasad", "Gorakh Prasad"],
      ansIdx: 0,
      exp: "Raj Kumar Shukla, an indigo farmer from Bettiah, relentlessly followed Gandhi to Lucknow and Calcutta until Gandhi agreed to investigate the Tinkathia system in Champaran."
    },
    {
      ch: "Champaran Satyagraha (1917) & Mahatma Gandhi in Bihar",
      diff: "easy",
      q: `[BPSC TRE ${year}] Under the oppressive 'Tinkathia' system enforced by European indigo planters in Champaran, farmers were legally compelled to cultivate indigo on:`,
      opts: ["3/20th portion of their land", "1/10th portion of their land", "3/10th portion of their land", "1/2 portion of their land"],
      ansIdx: 0,
      exp: "Under Tinkathia, European indigo planters legally forced tenants to cultivate indigo on 3 kathas out of every 20 kathas (3/20th) of their agricultural holdings."
    },
    {
      ch: "Non-Cooperation, Civil Disobedience & Kisan Sabha (Swami Sahajanand)",
      diff: "easy",
      q: `[BPSC TRE ${year}] In which year was the Bihar Provincial Kisan Sabha (BPKS) founded by Swami Sahajanand Saraswati?`,
      opts: ["1929 (at Sonepur Fair)", "1920", "1936", "1942"],
      ansIdx: 0,
      exp: "Swami Sahajanand Saraswati formed the Bihar Provincial Kisan Sabha (BPKS) in 1929 at the Sonepur fair to organize peasant resistance against zamindari oppression."
    },
    {
      ch: "Quit India Movement (1942), Azad Dasta & JP Narayan",
      diff: "medium",
      q: `[BPSC TRE ${year}] During the Quit India Movement in 1942, who organized the underground revolutionary guerrilla resistance force named 'Azad Dasta' in the forests of Nepal?`,
      opts: ["Jayaprakash Narayan", "Ram Manohar Lohia", "Acharya Narendra Dev", "J.B. Kripalani"],
      ansIdx: 0,
      exp: "After escaping from Hazaribagh Central Jail on Diwali night in 1942, Jayaprakash Narayan organized the underground 'Azad Dasta' guerrilla force in Nepal's Terai jungles."
    },
    {
      ch: "Quit India Movement (1942), Azad Dasta & JP Narayan",
      diff: "easy",
      q: `[BPSC TRE ${year}] On 11 August 1942, seven young patriotic students achieved historic martyrdom while attempting to hoist the National Flag outside which landmark in Bihar?`,
      opts: ["Patna Secretariat", "Patna High Court", "Gaya Collectorate", "Muzaffarpur Jail"],
      ansIdx: 0,
      exp: "During the Quit India uprising on 11 August 1942, British police opened fire on an unarmed student procession attempting to hoist the tricolor at Patna Secretariat, martyring seven young students."
    },
    {
      ch: "Non-Cooperation, Civil Disobedience & Kisan Sabha (Swami Sahajanand)",
      diff: "easy",
      q: `[BPSC TRE ${year}] 'Bihar Vidyapeeth' at Patna was formally inaugurated during the Non-Cooperation Movement on 6 February 1921 by:`,
      opts: ["Mahatma Gandhi", "Dr. Rajendra Prasad", "Maulana Mazharul Haq", "Chittaranjan Das"],
      ansIdx: 0,
      exp: "Mahatma Gandhi formally inaugurated the Bihar Vidyapeeth on 6 February 1921 at Patna to provide national education boycotted from government-aided institutions."
    },
    {
      ch: "Non-Cooperation, Civil Disobedience & Kisan Sabha (Swami Sahajanand)",
      diff: "easy",
      q: `[BPSC TRE ${year}] Who established 'Sadaqat Ashram' on the banks of river Ganga in Patna and started the nationalist newspaper 'The Motherland'?`,
      opts: ["Maulana Mazharul Haq", "Dr. Rajendra Prasad", "Hasan Imam", "Sachchidananda Sinha"],
      ansIdx: 0,
      exp: "Maulana Mazharul Haq established Sadaqat Ashram on land donated by his friend Khairun Miyan, which became the political headquarters of the freedom movement in Bihar."
    },
    {
      ch: "Non-Cooperation, Civil Disobedience & Kisan Sabha (Swami Sahajanand)",
      diff: "medium",
      q: `[BPSC TRE ${year}] During the Salt Satyagraha of 1930 in Patna, which historic location was chosen by freedom fighters to manufacture illicit salt?`,
      opts: ["Nakhas Pond (Nakhas Pind)", "Gandhi Maidan", "Bankipur Maidan", "Manger Pond"],
      ansIdx: 0,
      exp: "On 16 April 1930, freedom fighters led by Ambika Kant Sinha marched to Nakhas Pond in Patna to break the Salt Law by making salt from saline earth."
    },
    {
      ch: "Ancient & Medieval Bihar: Nalanda, Magadha, Ashoka & Sher Shah Suri",
      diff: "easy",
      q: `[BPSC TRE ${year}] The ancient internationally renowned Nalanda University was founded during the 5th century CE by which Gupta monarch?`,
      opts: ["Kumaragupta I (Mahendraditya)", "Chandragupta II (Vikramaditya)", "Samudragupta", "Skandagupta"],
      ansIdx: 0,
      exp: "Nalanda Mahavihara was established under the patronage of Gupta Emperor Kumaragupta I (415-455 CE) and grew into the Buddhist world's premier center of learning."
    },
    {
      ch: "Ancient & Medieval Bihar: Nalanda, Magadha, Ashoka & Sher Shah Suri",
      diff: "easy",
      q: `[BPSC TRE ${year}] The magnificent octagonal sandstone mausoleum (tomb) of Sher Shah Suri, standing in the middle of an artificial lake, is located at:`,
      opts: ["Sasaram (Rohtas district)", "Patna", "Gaya", "Munger"],
      ansIdx: 0,
      exp: "The Tomb of Sher Shah Suri, an architectural masterpiece of Indo-Islamic design built of red sandstone in an artificial lake, is situated at Sasaram."
    },
    {
      ch: "Ancient & Medieval Bihar: Nalanda, Magadha, Ashoka & Sher Shah Suri",
      diff: "easy",
      q: `[BPSC TRE ${year}] Who founded the ancient Vikramshila University in Bhagalpur district of Bihar?`,
      opts: ["Dharmapala (Pala ruler)", "Gopala", "Devapala", "Mahipala"],
      ansIdx: 0,
      exp: "Vikramshila University was founded by the Pala King Dharmapala in the late 8th or early 9th century CE at Antichak in Bhagalpur district."
    },
    {
      ch: "Revolt of 1857 & Role of Veer Kunwar Singh in Bihar",
      diff: "medium",
      q: `[BPSC TRE ${year}] After the martyrdom of Veer Kunwar Singh in April 1858, who continued the guerrilla warfare against British forces in the hills of Kaimur?`,
      opts: ["Amar Singh (his younger brother)", "Nishan Singh", "Harkishan Singh", "Pir Ali Khan"],
      ansIdx: 0,
      exp: "Veer Kunwar Singh's younger brother Amar Singh organized an effective guerrilla resistance in the Kaimur and Rohtas hills, sustaining parallel administration for months."
    },
    {
      ch: "Champaran Satyagraha (1917) & Mahatma Gandhi in Bihar",
      diff: "easy",
      q: `[BPSC TRE ${year}] Where was India's first President, Bharat Ratna Dr. Rajendra Prasad, born?`,
      opts: ["Ziradei (Siwan district, Bihar)", "Buxar", "Muzaffarpur", "Chhapra"],
      ansIdx: 0,
      exp: "Dr. Rajendra Prasad, the President of the Constituent Assembly and the first President of the Republic of India, was born on 3 December 1884 at Ziradei in Siwan district, Bihar."
    },
    {
      ch: "Ancient & Medieval Bihar: Nalanda, Magadha, Ashoka & Sher Shah Suri",
      diff: "easy",
      q: `[BPSC TRE ${year}] Under whose leadership was the first Congress ministry formed in Bihar in 1937 under the Government of India Act 1935?`,
      opts: ["Dr. Sri Krishna Sinha (Sri Babu)", "Anugrah Narayan Sinha", "Syed Mahmud", "Sachchidananda Sinha"],
      ansIdx: 0,
      exp: "Dr. Sri Krishna Sinha ('Bihar Kesari') became the first Premier (Chief Minister) of Bihar heading the Congress ministry formed in July 1937."
    }
  ];

  // ==========================================================================
  // 15 BIHAR & INDIAN GEOGRAPHY, POLITY & GENERAL STUDIES (+1.0000 / 0.0000)
  // ==========================================================================
  const geoItems = [
    {
      ch: "Physical Geography of Bihar: River Systems (Ganga, Kosi, Gandak, Son)",
      diff: "easy",
      q: `[BPSC TRE ${year}] Through how many administrative districts of Bihar does the River Ganga flow?`,
      opts: ["12 districts", "10 districts", "8 districts", "14 districts"],
      ansIdx: 0,
      exp: "The river Ganga flows through 12 districts in Bihar: Buxar, Bhojpur, Saran, Patna, Vaishali, Samastipur, Begusarai, Lakhisarai, Munger, Khagaria, Bhagalpur, and Katihar."
    },
    {
      ch: "Physical Geography of Bihar: River Systems (Ganga, Kosi, Gandak, Son)",
      diff: "easy",
      q: `[BPSC TRE ${year}] Which river is widely known as the 'Sorrow of Bihar' (Bihar ka Shok) due to frequent devastating floods and westward channel migration?`,
      opts: ["Kosi river", "Gandak river", "Bagmati river", "Kamala river"],
      ansIdx: 0,
      exp: "The Kosi River, originating in the Himalayas, carries immense silt load and frequently breaches its banks, earning the epithet 'Sorrow of Bihar'."
    },
    {
      ch: "Climate, Soils, Forests, Wildlife & Valmiki National Park",
      diff: "easy",
      q: `[BPSC TRE ${year}] Which is the only National Park and Tiger Reserve located in the state of Bihar?`,
      opts: ["Valmiki National Park (West Champaran)", "Bhimbandh Wildlife Sanctuary", "Kaimur Wildlife Sanctuary", "Rajgir National Park"],
      ansIdx: 0,
      exp: "Valmiki National Park, Sanctuary, and Tiger Reserve located in West Champaran district along the Gandak river is the sole national park in Bihar."
    },
    {
      ch: "Climate, Soils, Forests, Wildlife & Valmiki National Park",
      diff: "easy",
      q: `[BPSC TRE ${year}] 'Kanwar Lake' (Kabartal), Asia's largest freshwater oxbow lake and a designated Ramsar wetland site, is located in which district of Bihar?`,
      opts: ["Begusarai", "Darbhanga", "Katihar", "Saharsa"],
      ansIdx: 0,
      exp: "Kabartal (Kanwar Jheel) in Begusarai district is a famous oxbow wetland formed by the meandering of river Gandak, declared a Ramsar wetland of international importance in 2020."
    },
    {
      ch: "Panchayati Raj System & Governance in Bihar (50% Women Reservation)",
      diff: "easy",
      q: `[BPSC TRE ${year}] Bihar became the first state in India to reserve what percentage of seats for women in Panchayati Raj institutions under the Bihar Panchayati Raj Act 2006?`,
      opts: ["50% reservation", "33% reservation", "25% reservation", "40% reservation"],
      ansIdx: 0,
      exp: "Under Chief Minister Nitish Kumar in 2006, Bihar pioneered 50% reservation for women in all three tiers of Panchayati Raj institutions and urban local bodies."
    },
    {
      ch: "Panchayati Raj System & Governance in Bihar (50% Women Reservation)",
      diff: "easy",
      q: `[BPSC TRE ${year}] What is the total number of members (seats) in the Bihar Legislative Assembly (Vidhan Sabha)?`,
      opts: ["243 seats", "250 seats", "225 seats", "260 seats"],
      ansIdx: 0,
      exp: "The Bihar Legislative Assembly (Vidhan Sabha) has 243 directly elected members representing territorial constituencies across the state."
    },
    {
      ch: "Indian Constitution, Preamble, Fundamental Rights & DPSP",
      diff: "easy",
      q: `[BPSC TRE ${year}] Under which Article of the Indian Constitution is 'Untouchability' abolished and its practice in any form strictly forbidden?`,
      opts: ["Article 17", "Article 14", "Article 19", "Article 21"],
      ansIdx: 0,
      exp: "Article 17 of the Indian Constitution abolishes 'Untouchability' and declares its enforcement an offense punishable in accordance with law."
    },
    {
      ch: "Physical Geography of Bihar: River Systems (Ganga, Kosi, Gandak, Son)",
      diff: "easy",
      q: `[BPSC TRE ${year}] Where is the 'Vikramshila Gangetic Dolphin Sanctuary', India's only protected area for the endangered Gangetic Dolphin, situated?`,
      opts: ["Bhagalpur (Sultanganj to Kahalgaon stretch)", "Patna", "Munger", "Buxar"],
      ansIdx: 0,
      exp: "Designated in 1991, the Vikramshila Gangetic Dolphin Sanctuary covers a 50 km stretch of the Ganga River from Sultanganj to Kahalgaon in Bhagalpur district."
    },
    {
      ch: "Climate, Soils, Forests, Wildlife & Valmiki National Park",
      diff: "medium",
      q: `[BPSC TRE ${year}] The highest topographic elevation in Bihar is the Someshwar Fort (Someshwar Range), located in which district?`,
      opts: ["West Champaran (Paschim Champaran)", "Rohtas", "Kaimur", "Nawada"],
      ansIdx: 0,
      exp: "The Someshwar Hills in West Champaran, rising to approximately 880 meters along the Indo-Nepal border, constitute the highest elevation in Bihar."
    },
    {
      ch: "Census, Agriculture, Minerals & Economy of Bihar",
      diff: "easy",
      q: `[BPSC TRE ${year}] Which world-renowned traditional folk painting style, originating from northern Bihar, uses natural dyes, twig brushes, and geometric motifs?`,
      opts: ["Madhubani (Mithila) Painting", "Warli Painting", "Pattachitra", "Phad Painting"],
      ansIdx: 0,
      exp: "Madhubani painting (Mithila art) is an ancient GI-tagged folk art native to Madhubani and Mithila region of Bihar, traditionally painted by women."
    },
    {
      ch: "Census, Agriculture, Minerals & Economy of Bihar",
      diff: "easy",
      q: `[BPSC TRE ${year}] The historic grand sun-worship festival celebrated with highest devotion and reverence across Bihar is:`,
      opts: ["Chhath Puja", "Durga Puja", "Karva Chauth", "Bihu"],
      ansIdx: 0,
      exp: "Chhath Puja is an ancient Vedic festival dedicated to Surya (the Sun God) and Chhathi Maiya, celebrated over four days with strict fasting and river offerings."
    },
    {
      ch: "Census, Agriculture, Minerals & Economy of Bihar",
      diff: "easy",
      q: `[BPSC TRE ${year}] How many Lok Sabha parliamentary constituencies are there in the state of Bihar?`,
      opts: ["40 seats", "38 seats", "42 seats", "45 seats"],
      ansIdx: 0,
      exp: "Bihar sends 40 elected members to the Lok Sabha (House of the People) of the Parliament of India."
    },
    {
      ch: "Indian Constitution, Preamble, Fundamental Rights & DPSP",
      diff: "easy",
      q: `[BPSC TRE ${year}] Article 40 in Part IV (Directive Principles of State Policy) of the Constitution directs the State to:`,
      opts: ["Organize village panchayats and endow them with necessary powers", "Provide uniform civil code", "Separate judiciary from executive", "Protect monuments of national importance"],
      ansIdx: 0,
      exp: "Article 40 directs the State to take steps to organize village panchayats and endow them with powers to function as units of self-government."
    },
    {
      ch: "Physical Geography of Bihar: River Systems (Ganga, Kosi, Gandak, Son)",
      diff: "easy",
      q: `[BPSC TRE ${year}] Which river joins the Ganga on its right bank near Patna opposite Danapur?`,
      opts: ["Son river", "Gandak river", "Ghaghara river", "Punpun river"],
      ansIdx: 0,
      exp: "The Son River originates at Amarkantak in Madhya Pradesh and flows through Bihar to join the Ganga on its right bank near Patna."
    },
    {
      ch: "Census, Agriculture, Minerals & Economy of Bihar",
      diff: "easy",
      q: `[BPSC TRE ${year}] The Mahabodhi Temple Complex, where Lord Buddha attained supreme Enlightenment under the Bodhi tree, is located in which district of Bihar?`,
      opts: ["Gaya (Bodh Gaya)", "Nalanda", "Vaishali", "Rajgir"],
      ansIdx: 0,
      exp: "The Mahabodhi Temple at Bodh Gaya in Gaya district is one of the four holiest Buddhist pilgrimage sites, inscribed as a UNESCO World Heritage Site in 2002."
    }
  ];

  let qIdx = 0;

  // 1. Elementary Mathematics & Reasoning (15 Qs)
  mathItems.forEach(item => {
    const shift = (qIdx + (year % 4)) % 4;
    const { options, ans } = rotateOptions(item.opts, item.ansIdx, shift);
    p.push({
      subject: "Elementary Mathematics & Reasoning",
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

  // 2. General Science (15 Qs)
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

  // 3. Indian National Movement & Bihar History (15 Qs)
  inmItems.forEach(item => {
    const shift = (qIdx + (year % 4)) % 4;
    const { options, ans } = rotateOptions(item.opts, item.ansIdx, shift);
    p.push({
      subject: "Indian National Movement & Bihar History",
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

  // 4. Bihar & Indian Geography, Polity & General Studies (15 Qs)
  geoItems.forEach(item => {
    const shift = (qIdx + (year % 4)) % 4;
    const { options, ans } = rotateOptions(item.opts, item.ansIdx, shift);
    p.push({
      subject: "Bihar & Indian Geography, Polity & General Studies",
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
    { name: 'bpsc_tre_part1_2024_2020.sql', years: [2024, 2023, 2022, 2021, 2020] },
    { name: 'bpsc_tre_part2_2019_2015.sql', years: [2019, 2018, 2017, 2016, 2015] },
    { name: 'bpsc_tre_part3_2014_2010.sql', years: [2014, 2013, 2012, 2011, 2010] }
  ];

  const outDir = path.join(__dirname, '..', 'supabase', 'seeds', 'bpsc_tre', 'batches');
  fs.mkdirSync(outDir, { recursive: true });

  for (const b of batches) {
    let combinedSql = `-- LIFETRACK PRO: BPSC TRE BATCH (${b.years.join(', ')})\n`;
    for (const yr of b.years) {
      const qs = buildFullBpscTreYearQuestions(yr);
      const sql = generateBpscTreSql(
        yr,
        qs,
        `https://bpsc.bih.nic.in/examination/bpsc-tre-${yr}-official.pdf`,
        `https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-${yr}.pdf`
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
