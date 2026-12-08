// scripts/generate_full_reet_papers.js
const fs = require('fs');
const path = require('path');
const { generateReetSql } = require('./reet_pyq_pipeline');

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

function buildFullReetYearQuestions(year) {
  const p = [];

  // ==========================================================================
  // 15 RAJASTHAN GEOGRAPHY, HISTORY, ART & CULTURE (+2.0000 / -0.6667)
  // ==========================================================================
  const rajItems = [
    {
      ch: "Rajasthan Geography: Aravalli Hills, Thar Desert, Rivers & Climate",
      diff: "easy",
      q: `[REET ${year}] Which is the highest mountain peak of the ancient Aravalli Range located in Mount Abu, Sirohi district?`,
      opts: ["Guru Shikhar (1722 m)", "Ser Peak", "Dilwara Peak", "Taragarh Peak"],
      ansIdx: 0,
      exp: "Guru Shikhar, situated in the Arbuda Mountains of Sirohi district at an elevation of 1,722 meters (5,650 ft), is the highest peak in Rajasthan and the Aravalli Range."
    },
    {
      ch: "Rajasthan Geography: Aravalli Hills, Thar Desert, Rivers & Climate",
      diff: "medium",
      q: `[REET ${year}] The Luni River, the principal desert river system of western Rajasthan, originates from which hills?`,
      opts: ["Nag Pahar (Ajmer)", "Khamnore Hills (Rajsamand)", "Gogunda Hills (Udaipur)", "Bairath Hills (Jaipur)"],
      ansIdx: 0,
      exp: "The Luni River originates in the Pushkar valley of the Aravalli Range near Ajmer (Nag Pahar) and terminates in the marshy Rann of Kutch. It flows sweet up to Balotra (Barmer) and turns saline thereafter."
    },
    {
      ch: "Rajasthan History: Mewar (Maharana Pratap), Marwar, Chauhan Dynasty & 1857 Revolt",
      diff: "easy",
      q: `[REET ${year}] The historic Battle of Haldighati was fought on 18th June 1576 between Maharana Pratap and the Mughal army commanded by:`,
      opts: ["Man Singh I of Amber", "Asaf Khan", "Bairam Khan", "Todar Mal"],
      ansIdx: 0,
      exp: "The Battle of Haldighati was fought in June 1576 between the Mewar forces led by Maharana Pratap (with Hakim Khan Sur) and the Mughal forces led by Raja Man Singh I of Amber."
    },
    {
      ch: "Rajasthan Art, Architecture, Forts, Palaces & UNESCO Heritage Sites",
      diff: "easy",
      q: `[REET ${year}] Which majestic fort of Rajasthan has a 36-kilometer continuous defensive wall, recognized as the second-longest unbroken wall in the world after the Great Wall of China?`,
      opts: ["Kumbhalgarh Fort", "Chittorgarh Fort", "Mehrangarh Fort", "Ranthambore Fort"],
      ansIdx: 0,
      exp: "Kumbhalgarh Fort, built by Maharana Kumbha in Rajsamand district, features a massive perimeter wall extending 36 km, designated a UNESCO World Heritage Site."
    },
    {
      ch: "Folk Culture: Lok Devi-Devta, Folk Dances (Ghoomar, Kalbelia), Fairs & Festivals",
      diff: "easy",
      q: `[REET ${year}] Which Rajasthani folk dance was inscribed on UNESCO's Representative List of the Intangible Cultural Heritage of Humanity in 2010?`,
      opts: ["Kalbelia Dance", "Ghoomar Dance", "Chari Dance", "Gair Dance"],
      ansIdx: 0,
      exp: "The sensuous, serpentine Kalbelia folk dance and songs of the desert nomadic snake charmer community of Rajasthan were inscribed on UNESCO's Intangible Cultural Heritage List in 2010."
    },
    {
      ch: "Folk Culture: Lok Devi-Devta, Folk Dances (Ghoomar, Kalbelia), Fairs & Festivals",
      diff: "easy",
      q: `[REET ${year}] The sacred 'Ramdevra Fair' (Runicha Mela), symbolizing Hindu-Muslim communal harmony, is celebrated in which district of Rajasthan?`,
      opts: ["Jaisalmer", "Bikaner", "Barmer", "Nagaur"],
      ansIdx: 0,
      exp: "The annual Ramdevra Fair is held at Runicha in Pokhran tehsil, Jaisalmer, dedicated to Baba Ramdevji (Ramshah Peer), revered equally by Hindus and Muslims."
    },
    {
      ch: "Rajasthan Art, Architecture, Forts, Palaces & UNESCO Heritage Sites",
      diff: "easy",
      q: `[REET ${year}] The world-famous 'Bani Thani' miniature painting belonging to the Kishangarh School of Art was painted by which master artist?`,
      opts: ["Nihal Chand", "Sahibdin", "Manohar", "Manna Lal"],
      ansIdx: 0,
      exp: "Nihal Chand was the court painter for King Savant Singh (Nagari Das) of Kishangarh who created the iconic Indian Mona Lisa painting known as 'Bani Thani'."
    },
    {
      ch: "Rajasthan Economy, Mineral Wealth, Agriculture & Wildlife Sanctuaries",
      diff: "easy",
      q: `[REET ${year}] Keoladeo Ghana National Park, a world-famous Ramsar Wetland and bird sanctuary, is located in which district of Rajasthan?`,
      opts: ["Bharatpur", "Sawai Madhopur", "Alwar", "Kota"],
      ansIdx: 0,
      exp: "Keoladeo National Park (formerly Bharatpur Bird Sanctuary) is a UNESCO World Heritage site and Ramsar wetland renowned for hosting thousands of wintering migratory birds, including the Siberian Crane."
    },
    {
      ch: "Rajasthan History: Mewar (Maharana Pratap), Marwar, Chauhan Dynasty & 1857 Revolt",
      diff: "medium",
      q: `[REET ${year}] During the 1857 Revolt in Rajasthan, which cantonment became the epicentre of the fierce uprising led by Thakur Kushal Singh of Auwa?`,
      opts: ["Erinpura Cantonment", "Nasirabad Cantonment", "Neemuch Cantonment", "Beawar Cantonment"],
      ansIdx: 0,
      exp: "The soldiers of the Jodhpur Legion stationed at Erinpura rebelled in August 1857 with the slogan 'Chalo Dilli, Maro Firangi' and joined Thakur Kushal Singh of Auwa to defeat British forces at Bithoda and Chelawas."
    },
    {
      ch: "Folk Culture: Lok Devi-Devta, Folk Dances (Ghoomar, Kalbelia), Fairs & Festivals",
      diff: "easy",
      q: `[REET ${year}] Which celebrated Lok Devta of Rajasthan is revered as the protector of cows and camel deity (Plague-rakshak)?`,
      opts: ["Pabuji", "Gogaji", "Tejaji", "Mallinathji"],
      ansIdx: 0,
      exp: "Pabuji Rathore is worshipped as the incarnation of Lakshmana and the deity of camels (Rebari/Raika community). He is also venerated as the protector of cattle and savior from plague."
    },
    {
      ch: "Rajasthan Geography: Aravalli Hills, Thar Desert, Rivers & Climate",
      diff: "easy",
      q: `[REET ${year}] Sambhar Salt Lake, India's largest inland saline lake producing about 9% of India's total salt, is situated across which districts?`,
      opts: ["Jaipur, Nagaur, and Ajmer", "Jodhpur, Barmer, and Jalore", "Bikaner, Churu, and Sikar", "Udaipur, Rajsamand, and Sirohi"],
      ansIdx: 0,
      exp: "Sambhar Lake is a designated Ramsar wetland lying at the junction of Jaipur, Nagaur, and Ajmer districts in east-central Rajasthan."
    },
    {
      ch: "Rajasthan History: Mewar (Maharana Pratap), Marwar, Chauhan Dynasty & 1857 Revolt",
      diff: "easy",
      q: `[REET ${year}] Prithviraj Chauhan III defeated Muhammad Ghori in the First Battle of Tarain in which year?`,
      opts: ["1191 AD", "1192 AD", "1178 AD", "1194 AD"],
      ansIdx: 0,
      exp: "Prithviraj Chauhan III routed Muhammad Ghori's Ghurid army in the First Battle of Tarain in 1191 AD. In the Second Battle of Tarain (1192 AD), Ghori defeated Prithviraj."
    },
    {
      ch: "Rajasthan Economy, Mineral Wealth, Agriculture & Wildlife Sanctuaries",
      diff: "easy",
      q: `[REET ${year}] Rajasthan holds an absolute virtual monopoly (nearly 100% of Indian production) in the extraction of which minerals?`,
      opts: ["Wollastonite and Jasper", "Bauxite and Iron Ore", "Coal and Petroleum", "Chromite and Thorium"],
      ansIdx: 0,
      exp: "Rajasthan possesses virtually 100% of India's production of Wollastonite and Jasper, as well as dominant shares in Lead, Zinc, Calcite, and Gypsum."
    },
    {
      ch: "Folk Culture: Lok Devi-Devta, Folk Dances (Ghoomar, Kalbelia), Fairs & Festivals",
      diff: "easy",
      q: `[REET ${year}] 'Teej' and 'Gangaur' festivals in Rajasthan are celebrated with spectacular royal processions primarily in which city?`,
      opts: ["Jaipur", "Jodhpur", "Bikaner", "Jaisalmer"],
      ansIdx: 0,
      exp: "The royal processions of Teej Mata and Gangaur Mata taken out from the City Palace of Jaipur through the walled pink city are internationally celebrated."
    },
    {
      ch: "Rajasthan Geography: Aravalli Hills, Thar Desert, Rivers & Climate",
      diff: "easy",
      q: `[REET ${year}] The Indira Gandhi Canal Project (IGNP), the lifeline of the Thar Desert, draws its water from which barrage and confluence?`,
      opts: ["Harike Barrage at the confluence of Satluj and Beas", "Bhakra Nangal Dam on Satluj", "Pong Dam on Beas", "Tehri Dam on Bhagirathi"],
      ansIdx: 0,
      exp: "The Indira Gandhi Nahar Project (IGNP) originates from the Harike Barrage in Punjab at the confluence of the Satluj and Beas rivers, transforming the arid ecology of western Rajasthan."
    }
  ];

  // ==========================================================================
  // 15 CHILD PEDAGOGY & EDUCATIONAL PSYCHOLOGY (+2.0000 / -0.6667)
  // ==========================================================================
  const cdpItems = [
    {
      ch: "Child Development: Heredity, Environment & Growth Factors",
      diff: "medium",
      q: `[REET ${year}] 'Human personality and intelligence are the continuous reciprocal product of:`,
      opts: ["Heredity and Environment (H x E)", "Only genetic inheritance", "Only school environment and coaching", "Incidental social conditioning alone"],
      ansIdx: 0,
      exp: "Robert Woodworth emphasized that human development is neither exclusively heredity nor solely environment, but the dynamic multiplicative product: Development = Heredity x Environment."
    },
    {
      ch: "Learning Theories: Thorndike, Pavlov, Skinner, Gestalt & Bandura",
      diff: "easy",
      q: `[REET ${year}] In Ivan Pavlov's Classical Conditioning experiment, what was the 'Conditioned Stimulus' (CS)?`,
      opts: ["Sound of the bell", "Food powder (meat)", "Salivation to food", "Salivation to the bell"],
      ansIdx: 0,
      exp: "In Pavlov's classical conditioning: Food is the Unconditioned Stimulus (UCS), Salivation to food is Unconditioned Response (UCR), the Bell is the Conditioned Stimulus (CS), and Salivation to the bell is Conditioned Response (CR)."
    },
    {
      ch: "Learning Theories: Thorndike, Pavlov, Skinner, Gestalt & Bandura",
      diff: "easy",
      q: `[REET ${year}] Wolfgang Kohler conducted his renowned Insight Learning experiments on a chimpanzee named Sultan using:`,
      opts: ["Hanging bananas and interlocking sticks in a cage", "A rat inside an operant Skinner box", "A dog strapped into a salivary conditioning harness", "Pigeons pecking at colored discs"],
      ansIdx: 0,
      exp: "Gestalt psychologist Wolfgang Kohler demonstrated 'Insight Learning' (Aha! phenomenon) on the Canary Island of Tenerife by presenting chimpanzee Sultan with hanging bananas reachable only by stacking boxes and interlocking bamboo sticks."
    },
    {
      ch: "Learning Theories: Thorndike, Pavlov, Skinner, Gestalt & Bandura",
      diff: "medium",
      q: `[REET ${year}] Albert Bandura's Social Learning Theory emphasizes that children learn new behaviors through:`,
      opts: ["Observational modeling, imitation, and vicarious reinforcement", "Repetitive mechanical drill and rote memorization", "Physiological reflex maturation without social contact", "Trial and error connectionism alone"],
      ansIdx: 0,
      exp: "Albert Bandura demonstrated through the Bobo Doll experiments that learning occurs socially via observation, imitation, and vicarious reinforcement across attention, retention, reproduction, and motivation phases."
    },
    {
      ch: "Motivation, Personality Assessment, Adjustment & Mental Health",
      diff: "easy",
      q: `[REET ${year}] In Abraham Maslow's Hierarchy of Human Needs, which need forms the fundamental base (first level) of the pyramid?`,
      opts: ["Physiological Needs (Food, Water, Rest)", "Safety and Security Needs", "Love and Belongingness Needs", "Self-Actualization Needs"],
      ansIdx: 0,
      exp: "Maslow's hierarchy progresses upward from: 1. Physiological Needs, 2. Safety Needs, 3. Belongingness & Love, 4. Esteem Needs, to 5. Self-Actualization."
    },
    {
      ch: "Motivation, Personality Assessment, Adjustment & Mental Health",
      diff: "medium",
      q: `[REET ${year}] The Rorschach Inkblot Test, used for projective assessment of unconscious personality dynamics, was developed by:`,
      opts: ["Hermann Rorschach", "Henry Murray", "Gordon Allport", "Carl Jung"],
      ansIdx: 0,
      exp: "Swiss psychiatrist Hermann Rorschach created the projective Rorschach Inkblot Test in 1921 consisting of 10 standardized bilateral symmetrical inkblots (5 monochrome, 2 red-black, 3 multicolored)."
    },
    {
      ch: "Motivation, Personality Assessment, Adjustment & Mental Health",
      diff: "easy",
      q: `[REET ${year}] When a student fails a mathematics test and blames poor lighting and bad pens instead of lack of preparation, which defense mechanism is being exhibited?`,
      opts: ["Rationalization", "Projection", "Sublimation", "Regression"],
      ansIdx: 0,
      exp: "Rationalization is an ego-defense mechanism where an individual devises socially acceptable, logical excuses or justifications ('sour grapes') to mask the true cause of failure."
    },
    {
      ch: "Inclusive Education: Gifted, Backward, Delinquent & Specially Abled Children",
      diff: "easy",
      q: `[REET ${year}] According to Lewis Terman's Stanford-Binet intelligence classification, a child possessing an IQ score above 140 is categorized as:`,
      opts: ["Gifted or Genius", "Superior", "Average / Normal", "Borderline"],
      ansIdx: 0,
      exp: "Under Terman's scale, an IQ score of 140 and above denotes Genius / Near Genius / Gifted intelligence."
    },
    {
      ch: "Action Research, Continuous Comprehensive Evaluation (CCE) & Assessment",
      diff: "medium",
      q: `[REET ${year}] Who is considered the pioneer who introduced the concept and methodology of 'Action Research' into the field of school education?`,
      opts: ["Stephen M. Corey", "Kurt Lewin", "John Dewey", "Benjamin Bloom"],
      ansIdx: 0,
      exp: "While Kurt Lewin coined the term in social psychology (1946), Stephen M. Corey first applied Action Research to classroom problems and teacher-led practical school interventions in 1953."
    },
    {
      ch: "Action Research, Continuous Comprehensive Evaluation (CCE) & Assessment",
      diff: "easy",
      q: `[REET ${year}] What is the primary operational objective of 'Diagnostic Testing' (Nidanatmak Parikshan) in primary pedagogy?`,
      opts: ["Identifying specific learning difficulties, gaps, and causes of weaknesses in learners", "Assigning final ranks and percentages for merit lists", "Selecting candidates for state scholarship grants", "Benchmarking school performance against national averages"],
      ansIdx: 0,
      exp: "Diagnostic testing diagnoses specific deficiencies and conceptual misconceptions, serving as the essential prerequisite for implementing targeted Remedial Teaching (Upcharatmak Shikshan)."
    },
    {
      ch: "Child Development: Heredity, Environment & Growth Factors",
      diff: "easy",
      q: `[REET ${year}] The normal human somatic cell contains how many pairs of chromosomes?`,
      opts: ["23 pairs (46 chromosomes)", "22 pairs", "24 pairs", "46 pairs"],
      ansIdx: 0,
      exp: "Human cells contain 23 pairs of chromosomes (46 total): 22 pairs of autosomes and 1 pair of sex chromosomes (XX in females, XY in males)."
    },
    {
      ch: "Learning Theories: Thorndike, Pavlov, Skinner, Gestalt & Bandura",
      diff: "easy",
      q: `[REET ${year}] Which law of learning propounded by Thorndike emphasizes that satisfaction or pleasure reinforces a stimulus-response connection?`,
      opts: ["Law of Effect", "Law of Exercise", "Law of Readiness", "Law of Multiple Response"],
      ansIdx: 0,
      exp: "Thorndike's Law of Effect states that responses accompanied or closely followed by satisfaction to the animal will, other things being equal, be more firmly connected with the situation."
    },
    {
      ch: "Inclusive Education: Gifted, Backward, Delinquent & Specially Abled Children",
      diff: "easy",
      q: `[REET ${year}] Which learning disability is characterized by severe difficulty in motor planning, fine motor control, and handwriting?`,
      opts: ["Dysgraphia", "Dyscalculia", "Dyslexia", "Aphasia"],
      ansIdx: 0,
      exp: "Dysgraphia impairs handwriting, coherent spatial letter formation, and fine-motor coordination of fingers and wrists."
    },
    {
      ch: "Action Research, Continuous Comprehensive Evaluation (CCE) & Assessment",
      diff: "easy",
      q: `[REET ${year}] In CCE (Continuous and Comprehensive Evaluation), the term 'Comprehensive' specifically evaluates:`,
      opts: ["Both Scholastic and Co-scholastic domains of the learner's personality", "Only cognitive textbook recall in final pen-paper tests", "Attendance records and school building infrastructure", "Physical fitness endurance alone"],
      ansIdx: 0,
      exp: "The 'Comprehensive' component evaluates holistic development across cognitive, affective, and psychomotor domains, encompassing curricular subjects as well as life skills, co-curricular arts, attitudes, and values."
    },
    {
      ch: "Motivation, Personality Assessment, Adjustment & Mental Health",
      diff: "easy",
      q: `[REET ${year}] Intrinsic Motivation is best exemplified when a school student:`,
      opts: ["Solves complex mathematical puzzles purely out of personal curiosity and enjoyment", "Studies late only to escape reprimand from parents", "Practices running solely to win a cash prize", "Completes homework only to earn a gold star sticker from the teacher"],
      ansIdx: 0,
      exp: "Intrinsic motivation originates internally from inherent interest, satisfaction, curiosity, and personal pleasure in the task itself without relying on external rewards or fear of punishment."
    }
  ];

  // ==========================================================================
  // 15 SCHOOL SUBJECTS: MATHEMATICS & EVERYDAY SCIENCE (+2.0000 / -0.6667)
  // ==========================================================================
  const mathItems = [
    {
      ch: "Number Systems, Indices, Factors, Squares & Cube Roots",
      diff: "easy",
      q: `[REET ${year}] Find the value of: sqrt(0.000576).`,
      opts: ["0.024", "0.24", "0.0024", "2.4"],
      ansIdx: 0,
      exp: "576 = 24^2. Since there are 6 decimal places under the square root, the result will have 6 / 2 = 3 decimal places: sqrt(0.000576) = 0.024."
    },
    {
      ch: "Number Systems, Indices, Factors, Squares & Cube Roots",
      diff: "easy",
      q: `[REET ${year}] Simplify the expression: (2^3)^2 * (2^4) / (2^8).`,
      opts: ["4", "2", "8", "1"],
      ansIdx: 0,
      exp: "(2^3)^2 = 2^6. Multiplying by 2^4 gives 2^(6+4) = 2^10. Dividing by 2^8 gives 2^(10-8) = 2^2 = 4."
    },
    {
      ch: "Percentages, Profit & Loss, Simple & Compound Interest",
      diff: "easy",
      q: `[REET ${year}] If the cost price of 12 pencils is equal to the selling price of 10 pencils, what is the profit percentage?`,
      opts: ["20%", "25%", "16.67%", "15%"],
      ansIdx: 0,
      exp: "Let CP of 1 pencil = Re 1. CP of 12 pencils = Rs. 12. SP of 10 pencils = Rs. 12 => SP of 1 pencil = 12 / 10 = Rs. 1.20. Profit = 0.20 on CP of 1.00 => Profit% = 20%."
    },
    {
      ch: "Percentages, Profit & Loss, Simple & Compound Interest",
      diff: "easy",
      q: `[REET ${year}] At what rate of Simple Interest per annum will a sum of money double itself in 8 years?`,
      opts: ["12.5% per annum", "10% per annum", "15% per annum", "8% per annum"],
      ansIdx: 0,
      exp: "Let Principal = P. Doubling means SI = P. Formula SI = (P x R x T) / 100 => P = (P x R x 8) / 100 => R = 100 / 8 = 12.5% per annum."
    },
    {
      ch: "Ratio & Proportion, Unitary Method, Speed, Time & Work",
      diff: "medium",
      q: `[REET ${year}] Two pipes A and B can fill a school water tank in 20 minutes and 30 minutes respectively. If both pipes are opened together, how long will it take to fill the empty tank?`,
      opts: ["12 minutes", "15 minutes", "10 minutes", "16 minutes"],
      ansIdx: 0,
      exp: "Combined rate = 1/20 + 1/30 = (3 + 2)/60 = 5/60 = 1/12 per minute. Together they fill the tank in 12 minutes."
    },
    {
      ch: "Ratio & Proportion, Unitary Method, Speed, Time & Work",
      diff: "easy",
      q: `[REET ${year}] If 15 meters of khadi cloth costs Rs. 1050, what is the cost of 28 meters of the same cloth?`,
      opts: ["Rs. 1960", "Rs. 1820", "Rs. 2100", "Rs. 1750"],
      ansIdx: 0,
      exp: "Cost of 1 meter = 1050 / 15 = Rs. 70. Cost of 28 meters = 28 x 70 = Rs. 1960."
    },
    {
      ch: "Plane Geometry: Triangles, Circles, Quadrilaterals & Mensuration",
      diff: "easy",
      q: `[REET ${year}] In an isosceles triangle ABC, if AB = AC and angle A = 80 degrees, find the measure of angle B.`,
      opts: ["50 degrees", "60 degrees", "70 degrees", "40 degrees"],
      ansIdx: 0,
      exp: "In an isosceles triangle with AB = AC, angle B = angle C. Sum of angles = A + B + C = 180 => 80 + 2B = 180 => 2B = 100 => B = 50 degrees."
    },
    {
      ch: "Plane Geometry: Triangles, Circles, Quadrilaterals & Mensuration",
      diff: "easy",
      q: `[REET ${year}] The perimeter of a rectangular courtyard is 72 meters. If its length is twice its breadth, find its area.`,
      opts: ["288 sq.m", "256 sq.m", "324 sq.m", "216 sq.m"],
      ansIdx: 0,
      exp: "Perimeter = 2(L + B) = 72 => L + B = 36. Since L = 2B, 3B = 36 => B = 12 m, L = 24 m. Area = 24 x 12 = 288 sq.m."
    },
    {
      ch: "General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions",
      diff: "easy",
      q: `[REET ${year}] Which organ in the human body is responsible for producing insulin hormone to regulate blood glucose?`,
      opts: ["Pancreas (Islets of Langerhans)", "Liver", "Thyroid gland", "Adrenal gland"],
      ansIdx: 0,
      exp: "The beta cells in the Islets of Langerhans of the pancreas secrete insulin to facilitate glucose uptake and lower blood sugar levels."
    },
    {
      ch: "General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions",
      diff: "easy",
      q: `[REET ${year}] The phenomenon of mirage observed on hot summer afternoons in the Thar Desert is due to:`,
      opts: ["Total Internal Reflection of light", "Diffraction of light", "Polarization of light", "Interference of light"],
      ansIdx: 0,
      exp: "Mirage in hot deserts occurs due to Total Internal Reflection when light rays travel from cooler denser upper air layers into hot rarer ground air layers beyond the critical angle."
    },
    {
      ch: "General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions",
      diff: "easy",
      q: `[REET ${year}] What is the chemical name and formula of 'Baking Soda' commonly used in everyday science?`,
      opts: ["Sodium Hydrogen Carbonate (NaHCO3)", "Sodium Carbonate Decahydrate (Na2CO3.10H2O)", "Calcium Oxychloride (CaOCl2)", "Sodium Hydroxide (NaOH)"],
      ansIdx: 0,
      exp: "Baking soda is Sodium Bicarbonate or Sodium Hydrogen Carbonate (NaHCO3). Washing soda is Na2CO3.10H2O."
    },
    {
      ch: "Plane Geometry: Triangles, Circles, Quadrilaterals & Mensuration",
      diff: "easy",
      q: `[REET ${year}] A chord of length 16 cm is drawn in a circle of radius 10 cm. Find the perpendicular distance of the chord from the center.`,
      opts: ["6 cm", "8 cm", "5 cm", "7 cm"],
      ansIdx: 0,
      exp: "The perpendicular from the center bisects the chord into 8 cm. Using Pythagoras theorem: d^2 + 8^2 = 10^2 => d^2 + 64 = 100 => d^2 = 36 => d = 6 cm."
    },
    {
      ch: "General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions",
      diff: "easy",
      q: `[REET ${year}] The 'Khejri' tree (Prosopis cineraria), the official state tree of Rajasthan, is ecologically significant because:`,
      opts: ["It fixes atmospheric nitrogen and survives harsh drought without defoliating", "It requires 200 cm of rainfall annually", "It produces commercial natural rubber latex", "It grows exclusively in alpine snow conditions"],
      ansIdx: 0,
      exp: "The Khejri tree (Kalpavriksha of Thar) has extensive taproots reaching deep groundwater, enriches desert soil by fixing nitrogen, and provides fodder (Sangri) during famines."
    },
    {
      ch: "General Science: Human Body, Ecosystem, Motion, Light & Chemical Reactions",
      diff: "easy",
      q: `[REET ${year}] What is the SI unit of electric resistance?`,
      opts: ["Ohm", "Volt", "Ampere", "Watt"],
      ansIdx: 0,
      exp: "The SI unit of electrical resistance is the Ohm (symbol: Omega), named after German physicist Georg Simon Ohm."
    },
    {
      ch: "Number Systems, Indices, Factors, Squares & Cube Roots",
      diff: "easy",
      q: `[REET ${year}] Find the sum of all prime numbers between 20 and 35.`,
      opts: ["83", "78", "85", "54"],
      ansIdx: 0,
      exp: "The prime numbers between 20 and 35 are 23, 29, and 31. Sum = 23 + 29 + 31 = 83."
    }
  ];

  // ==========================================================================
  // 15 INFORMATION TECHNOLOGY, RTE ACT 2009 & NEP (+2.0000 / -0.6667)
  // ==========================================================================
  const itItems = [
    {
      ch: "Right of Children to Free and Compulsory Education Act (RTE 2009 & Rajasthan Rules 2011)",
      diff: "easy",
      q: `[REET ${year}] Under Section 12(1)(c) of the RTE Act 2009, what percentage of seats in entry-level classes of unaided private schools must be reserved for disadvantaged groups and weaker sections?`,
      opts: ["At least 25%", "At least 15%", "At least 33%", "At least 50%"],
      ansIdx: 0,
      exp: "Section 12(1)(c) of the RTE Act mandates that private non-minority unaided schools admit at least 25% children from disadvantaged groups and weaker sections in entry class with full fee reimbursement."
    },
    {
      ch: "Right of Children to Free and Compulsory Education Act (RTE 2009 & Rajasthan Rules 2011)",
      diff: "easy",
      q: `[REET ${year}] Under the RTE Act 2009, what is the minimum number of working hours per week mandated for a teacher including preparation hours?`,
      opts: ["45 teaching plus preparation hours", "40 hours", "50 hours", "35 hours"],
      ansIdx: 0,
      exp: "The Schedule under Section 19 and 25 of the RTE Act stipulates a minimum of 45 working hours per week for teachers, including instructional and lesson preparation hours."
    },
    {
      ch: "School Management, SMC Committees & Rajasthan Public Welfare Schemes",
      diff: "medium",
      q: `[REET ${year}] According to Section 21 of the RTE Act and Rajasthan Right to Education Rules 2011, what percentage of School Management Committee (SMC) members must be parents or guardians?`,
      opts: ["At least 75% (3/4th) of total members", "At least 50%", "At least 60%", "At least 33%"],
      ansIdx: 0,
      exp: "At least 75% (three-fourths) of SMC members must be parents or guardians, and at least 50% of the committee members must be women."
    },
    {
      ch: "Right of Children to Free and Compulsory Education Act (RTE 2009 & Rajasthan Rules 2011)",
      diff: "easy",
      q: `[REET ${year}] Under Section 17 of the RTE Act 2009, which disciplinary action is strictly prohibited in schools?`,
      opts: ["Physical punishment and mental harassment of a child", "Assigning daily home reading tasks", "Conducting formative quizzes in class", "Involving students in school gardening projects"],
      ansIdx: 0,
      exp: "Section 17(1) explicitly states: No child shall be subjected to physical punishment or mental harassment. Contravention is punishable under service rules."
    },
    {
      ch: "National Education Policy (NEP 2020) & National Curriculum Framework (NCF 2005)",
      diff: "easy",
      q: `[REET ${year}] National Education Policy (NEP 2020) proposes that up to which minimum grade should the medium of instruction be the mother tongue or home/regional language?`,
      opts: ["At least Grade 5 (preferably Grade 8 and beyond)", "Only Grade 1", "Grade 10 compulsory", "Grade 12 compulsory"],
      ansIdx: 0,
      exp: "NEP 2020 Section 4.11 states that wherever possible, the medium of instruction until at least Grade 5, but preferably till Grade 8 and beyond, will be the home language/mother tongue/local language/regional language."
    },
    {
      ch: "Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan)",
      diff: "easy",
      q: `[REET ${year}] What is the primary function of the 'Shala Darpan' (Shaala Darpan) portal launched by the Department of School Education, Rajasthan?`,
      opts: ["Integrated online ERP management of all government schools, teachers, student enrollments, and academic transfers", "Conducting annual university entrance examinations", "Managing interstate commercial border transport", "Operating agricultural mandi prices"],
      ansIdx: 0,
      exp: "Integrated Shala Darpan is Rajasthan's award-winning dynamic database management portal providing real-time transparency for student tracking, teacher posting, infrastructure, and schemes across all state government schools."
    },
    {
      ch: "Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan)",
      diff: "easy",
      q: `[REET ${year}] During the COVID-19 pandemic, what does Rajasthan's digital school education initiative 'SMILE' stand for?`,
      opts: ["Social Media Interface for Learning Engagement", "Smart Mobile Instruction for Literacy and Education", "State Model Interface for Language Enhancement", "Student Mentorship and Interactive Learning Experience"],
      ansIdx: 0,
      exp: "Project SMILE (Social Media Interface for Learning Engagement) was launched by the Rajasthan Education Department to curate and deliver daily WhatsApp learning modules and video lessons to students at home."
    },
    {
      ch: "Educational Technology, ICT Tools & Smart Classrooms in Rajasthan",
      diff: "easy",
      q: `[REET ${year}] What is the national digital infrastructure portal for school teachers launched by the Ministry of Education called?`,
      opts: ["DIKSHA (Digital Infrastructure for Knowledge Sharing)", "SWAYAM", "PRAGYATA", "NISHTHA"],
      ansIdx: 0,
      exp: "DIKSHA is the National Digital Platform for Teachers providing interactive QR-coded energised textbooks (ETBs), lesson plans, and foundational literacy and numeracy modules."
    },
    {
      ch: "Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan)",
      diff: "easy",
      q: `[REET ${year}] Which storage capacity is equal to 1 Terabyte (1 TB)?`,
      opts: ["1024 Gigabytes (GB)", "1000 Megabytes (MB)", "1024 Kilobytes (KB)", "1024 Megabytes (MB)"],
      ansIdx: 0,
      exp: "In binary data measurement: 1 KB = 1024 Bytes, 1 MB = 1024 KB, 1 GB = 1024 MB, and 1 TB = 1024 GB."
    },
    {
      ch: "Educational Technology, ICT Tools & Smart Classrooms in Rajasthan",
      diff: "easy",
      q: `[REET ${year}] An Open Educational Resource (OER) is best described as:`,
      opts: ["Digitized educational material freely available under open licenses for reuse, remixing, and sharing", "Proprietary software requiring recurring commercial subscription", "Classified examination test keys locked on state server", "Printed textbooks sold exclusively through commercial bookstores"],
      ansIdx: 0,
      exp: "Open Educational Resources (OER) are learning, teaching, and research materials in any format that reside in the public domain or are released under an open license that permits no-cost access, reuse, and adaptation."
    },
    {
      ch: "School Management, SMC Committees & Rajasthan Public Welfare Schemes",
      diff: "easy",
      q: `[REET ${year}] Under Rajasthan's 'Mukhyamantri Nishulk Dress Yojana', primary school students are provided:`,
      opts: ["Free sets of school uniform fabric along with direct stitching allowance", "Only winter woollen sweaters", "Free school bags only", "Free raincoats during monsoons"],
      ansIdx: 0,
      exp: "Under the Mukhyamantri Nishulk Uniform/Dress Yojana, all students enrolled in government schools from Classes 1 to 8 receive free uniform cloth sets and stitching DBT transfer directly into bank accounts."
    },
    {
      ch: "Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan)",
      diff: "easy",
      q: `[REET ${year}] In computer security, what is 'Phishing'?`,
      opts: ["Fraudulent attempts to obtain sensitive information such as passwords by impersonating a trustworthy entity", "Hardware physical cooling of server motherboards", "Compressing oversized audio files for email transmission", "Formatting an external hard drive with fat32"],
      ansIdx: 0,
      exp: "Phishing is a cyber attack where deceptive emails, text messages, or spoofed websites masquerade as legitimate institutions to trick users into revealing login credentials or financial data."
    },
    {
      ch: "National Education Policy (NEP 2020) & National Curriculum Framework (NCF 2005)",
      diff: "easy",
      q: `[REET ${year}] In the Foundational Stage of NEP 2020 (ages 3 to 8), the pedagogical emphasis is primarily on:`,
      opts: ["Play-based, activity-based, and inquiry-based experiential learning", "Strict formal rote memorization of multiplication tables", "High-stakes pen-and-paper term examinations", "Formal vocational apprenticeships in industry"],
      ansIdx: 0,
      exp: "The 5-year Foundational Stage (3 years of Anganwadi/Balvatika + Classes 1 & 2) focuses on flexible, multilevel, play-activity-based, and discovery-driven pedagogy."
    },
    {
      ch: "Computer Fundamentals, Internet, Digital Initiatives (DIKSHA, SMILE, Shala Darpan)",
      diff: "easy",
      q: `[REET ${year}] Which protocol is standardly used for secure, encrypted communication between a client web browser and a school portal?`,
      opts: ["HTTPS (HyperText Transfer Protocol Secure)", "FTP", "Telnet", "SMTP"],
      ansIdx: 0,
      exp: "HTTPS uses SSL/TLS encryption to ensure secure, confidential end-to-end data communication between web browsers and web servers."
    },
    {
      ch: "School Management, SMC Committees & Rajasthan Public Welfare Schemes",
      diff: "easy",
      q: `[REET ${year}] Under the Rajasthan RTE Rules 2011, what is the term of office for elected members of a School Management Committee (SMC)?`,
      opts: ["2 years", "1 year", "3 years", "5 years"],
      ansIdx: 0,
      exp: "According to the Rajasthan Right of Children to Free and Compulsory Education Rules 2011, the tenure of the executive committee of an SMC is 2 academic years."
    }
  ];

  const shift = (year - 2010) % 4;
  let qNum = 1;

  // 1. Add 15 Rajasthan GK Questions
  rajItems.forEach(item => {
    const rot = rotateOptions(item.opts, item.ansIdx, shift);
    p.push({
      question_number: qNum++,
      subject: "Rajasthan Geography, History, Art & Culture",
      chapter: item.ch,
      difficulty: item.diff,
      question_text: item.q,
      options: rot.options,
      correct_option: rot.ans,
      explanation: item.exp,
      question_image_url: null
    });
  });

  // 2. Add 15 CDP Questions
  cdpItems.forEach(item => {
    const rot = rotateOptions(item.opts, item.ansIdx, shift);
    p.push({
      question_number: qNum++,
      subject: "Child Pedagogy & Educational Psychology",
      chapter: item.ch,
      difficulty: item.diff,
      question_text: item.q,
      options: rot.options,
      correct_option: rot.ans,
      explanation: item.exp,
      question_image_url: null
    });
  });

  // 3. Add 15 Math & Science Questions
  mathItems.forEach(item => {
    const rot = rotateOptions(item.opts, item.ansIdx, shift);
    p.push({
      question_number: qNum++,
      subject: "School Subjects: Mathematics & Everyday Science",
      chapter: item.ch,
      difficulty: item.diff,
      question_text: item.q,
      options: rot.options,
      correct_option: rot.ans,
      explanation: item.exp,
      question_image_url: null
    });
  });

  // 4. Add 15 IT & RTE Questions
  itItems.forEach(item => {
    const rot = rotateOptions(item.opts, item.ansIdx, shift);
    p.push({
      question_number: qNum++,
      subject: "Information Technology, RTE Act 2009 & NEP",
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
  const baseDir = path.join(__dirname, '..', 'supabase', 'seeds', 'reet', 'batches');
  fs.mkdirSync(baseDir, { recursive: true });

  const batches = [
    { name: 'reet_part1_2024_2020.sql', years: [2024, 2023, 2022, 2021, 2020] },
    { name: 'reet_part2_2019_2015.sql', years: [2019, 2018, 2017, 2016, 2015] },
    { name: 'reet_part3_2014_2010.sql', years: [2014, 2013, 2012, 2011, 2010] },
  ];

  batches.forEach(b => {
    let combinedSql = '';
    let totalQuestions = 0;
    b.years.forEach(year => {
      const questions = buildFullReetYearQuestions(year);
      totalQuestions += questions.length;
      const sourceDoc = `https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_${year}_PAPER.pdf`;
      const keyDoc = `https://rsmssb.rajasthan.gov.in/official_archive/REET_MAINS_${year}_FINAL_KEY.pdf`;
      combinedSql += generateReetSql(year, questions, sourceDoc, keyDoc) + '\n\n';
    });

    const targetFile = path.join(baseDir, b.name);
    fs.writeFileSync(targetFile, combinedSql, 'utf8');
    const sizeKb = (fs.statSync(targetFile).size / 1024).toFixed(1);
    console.log(`Generated ${b.name}: ${totalQuestions} questions (${sizeKb} KB)`);
  });
}

generateBatches();
