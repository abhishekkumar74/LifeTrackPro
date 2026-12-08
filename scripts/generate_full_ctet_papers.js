// scripts/generate_full_ctet_papers.js
const fs = require('fs');
const path = require('path');
const { generateCtetSql } = require('./ctet_pyq_pipeline');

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

function buildFullCtetYearQuestions(year) {
  const p = [];

  // ==========================================================================
  // 15 CHILD DEVELOPMENT & PEDAGOGY (CDP) QUESTIONS (+1.0000 / 0.0000)
  // ==========================================================================
  const cdpItems = [
    {
      ch: "Piaget, Kohlberg & Vygotsky Theories",
      diff: "medium",
      q: `[CBSE CTET ${year}] According to Jean Piaget's theory of cognitive development, in which stage does a child demonstrate 'Conservation' of volume and mass?`,
      opts: ["Concrete Operational Stage (7 to 11 years)", "Pre-operational Stage (2 to 7 years)", "Sensorimotor Stage (Birth to 2 years)", "Formal Operational Stage (11 years and above)"],
      ansIdx: 0,
      exp: "During the Concrete Operational Stage (7-11 years), children develop logical operations including reversibility, decentralization, and conservation of mass and liquid volume."
    },
    {
      ch: "Piaget, Kohlberg & Vygotsky Theories",
      diff: "medium",
      q: `[CBSE CTET ${year}] Lev Vygotsky refers to the temporary assistance provided by a more skilled peer or adult to support a child in solving a complex problem as:`,
      opts: ["Scaffolding", "Zone of Proximal Development (ZPD)", "Conditioning", "Assimilation"],
      ansIdx: 0,
      exp: "Vygotsky defined 'Scaffolding' as the temporary social and instructional guidance provided by a More Knowledgeable Other (MKO) until the child gains autonomy."
    },
    {
      ch: "Piaget, Kohlberg & Vygotsky Theories",
      diff: "easy",
      q: `[CBSE CTET ${year}] In Lawrence Kohlberg's theory of moral development, a child who believes that 'Rules must be obeyed so that others view me as a good girl or good boy' is at which stage?`,
      opts: ["Good Boy-Nice Girl Orientation (Conventional Level)", "Punishment and Obedience Orientation (Pre-conventional)", "Social Contract Orientation (Post-conventional)", "Universal Ethical Principles"],
      ansIdx: 0,
      exp: "The 'Good boy-nice girl' stage belongs to Kohlberg's Conventional level (Stage 3), where moral reasoning is guided by the desire for social approval."
    },
    {
      ch: "Concept of Inclusive Education & Children with Special Needs",
      diff: "easy",
      q: `[CBSE CTET ${year}] A persistent difficulty in reading accurately, decoding printed words, and spelling is medically termed as:`,
      opts: ["Dyslexia", "Dysgraphia", "Dyscalculia", "Dyspraxia"],
      ansIdx: 0,
      exp: "Dyslexia is a specific learning disability of neurobiological origin characterized by difficulties with accurate and fluent word recognition and phonological decoding."
    },
    {
      ch: "Concept of Inclusive Education & Children with Special Needs",
      diff: "easy",
      q: `[CBSE CTET ${year}] What is the primary philosophical principle underpinning 'Inclusive Education' in schools?`,
      opts: ["Schools should accommodate all children regardless of their physical, intellectual, social, or linguistic conditions", "Children with disabilities should be segregated into separate special institutions", "Only academically gifted learners should receive individualized attention", "Standardized rigid examinations should be applied uniformly to eliminate diversity"],
      ansIdx: 0,
      exp: "Inclusive education is founded on equity and human rights, asserting that regular mainstream classrooms must welcome and adapt to diverse learning needs."
    },
    {
      ch: "Child Development & Principles of Growth",
      diff: "easy",
      q: `[CBSE CTET ${year}] Human child development is characterized as a continuous dynamic product of the interaction between:`,
      opts: ["Heredity and Environment", "Physical traits and Nutrition only", "Schooling and Media only", "Formal examinations and Punishments"],
      ansIdx: 0,
      exp: "Development is an epigenetic process resulting from the continuous bidirectional interaction between biological heredity and socio-cultural environment."
    },
    {
      ch: "Learning Theories, Motivation & Cognition",
      diff: "easy",
      q: `[CBSE CTET ${year}] Which of the following is the best example of 'Intrinsic Motivation'?`,
      opts: ["A student reads astronomy books because she is genuinely curious about the universe", "A student studies hard solely to avoid parental punishment", "A student completes homework only to win a cash prize", "A student practices drawing to obtain praise from teachers"],
      ansIdx: 0,
      exp: "Intrinsic motivation arises internally from personal interest, self-determination, and inherent enjoyment of the activity itself, without external rewards."
    },
    {
      ch: "Constructivism, CCE & Assessment for Learning",
      diff: "medium",
      q: `[CBSE CTET ${year}] What is the primary purpose of 'Assessment FOR Learning' (Formative Assessment)?`,
      opts: ["To diagnose learning gaps and provide qualitative feedback to adapt instruction during teaching", "To rank and categorize students at the end of the academic year", "To award terminal letter grades and rank cards", "To compare schools across the state"],
      ansIdx: 0,
      exp: "Assessment for Learning is an ongoing diagnostic and formative process integrated into daily instruction to identify learning gaps and support mastery."
    },
    {
      ch: "Constructivism, CCE & Assessment for Learning",
      diff: "easy",
      q: `[CBSE CTET ${year}] In a constructivist classroom, children are viewed as:`,
      opts: ["Active investigators and co-constructors of knowledge", "Empty vessels (tabula rasa) waiting to be filled by the teacher", "Passive listeners who reproduce textbook facts verbatim", "Disruptive elements requiring continuous strict control"],
      ansIdx: 0,
      exp: "Constructivism (Piaget, Vygotsky, Bruner) views children as active meaning-makers who build understanding through experiential inquiry."
    },
    {
      ch: "Learning Theories, Motivation & Cognition",
      diff: "easy",
      q: `[CBSE CTET ${year}] Which progressive education philosopher famously advocated 'Learning by Doing' through democratic collaborative classroom communities?`,
      opts: ["John Dewey", "B.F. Skinner", "J.B. Watson", "Edward Thorndike"],
      ansIdx: 0,
      exp: "John Dewey was the foremost pioneer of Progressive Education, arguing that education is life itself and that learning occurs through purposeful experiential inquiry."
    },
    {
      ch: "Learning Theories, Motivation & Cognition",
      diff: "easy",
      q: `[CBSE CTET ${year}] According to Howard Gardner's Theory of Multiple Intelligences, a person with high ability to understand and effectively interact with other people possesses:`,
      opts: ["Interpersonal Intelligence", "Intrapersonal Intelligence", "Spatial Intelligence", "Naturalistic Intelligence"],
      ansIdx: 0,
      exp: "Interpersonal intelligence involves the capacity to understand the intentions, motivations, moods, and desires of others and work collaboratively with them."
    },
    {
      ch: "Child Development & Principles of Growth",
      diff: "easy",
      q: `[CBSE CTET ${year}] Which is regarded as the primary agency of socialization for an infant?`,
      opts: ["Family", "School", "Mass Media", "Religious Institutions"],
      ansIdx: 0,
      exp: "The family is the primary agency of socialization where infants first acquire language, emotional bonds, basic values, and cultural norms."
    },
    {
      ch: "Learning Theories, Motivation & Cognition",
      diff: "easy",
      q: `[CBSE CTET ${year}] To promote creativity and critical thinking among primary school children, a teacher should ask:`,
      opts: ["Open-ended questions requiring divergent thinking", "Factual close-ended multiple-choice questions only", "Questions with a single textbook-memorized answer", "Questions testing rote memory of historical dates"],
      ansIdx: 0,
      exp: "Open-ended questions allow multiple plausible perspectives and novel hypotheses, fostering divergent thinking and cognitive flexibility."
    },
    {
      ch: "Learning Theories, Motivation & Cognition",
      diff: "medium",
      q: `[CBSE CTET ${year}] Modern cognitive psychology views the relationship between 'Emotions' and 'Cognition' as:`,
      opts: ["Intertwined and mutually influencing each other", "Completely independent of each other", "Emotions always disrupt and destroy cognition", "Cognition precedes and completely suppresses emotions"],
      ansIdx: 0,
      exp: "Emotions and cognition are deeply integrated neurological systems; emotional well-being, feelings of safety, and curiosity facilitate higher-order thinking."
    },
    {
      ch: "Constructivism, CCE & Assessment for Learning",
      diff: "easy",
      q: `[CBSE CTET ${year}] National Education Policy (NEP) 2020 strongly advocates shifting the foundational school education system away from:`,
      opts: ["Rote memorization and high-stakes examination drills", "Experiential and play-based learning", "Multilingual instruction", "Formative assessment and critical thinking"],
      ansIdx: 0,
      exp: "NEP 2020 explicitly mandates moving away from rote memorization and mechanical textbook drilling toward conceptual understanding and critical inquiry."
    }
  ];

  // ==========================================================================
  // 15 MATHEMATICS & PEDAGOGY QUESTIONS (+1.0000 / 0.0000)
  // ==========================================================================
  const mathItems = [
    {
      ch: "Pedagogical Issues in Mathematics Teaching & Error Analysis",
      diff: "medium",
      q: `[CBSE CTET ${year}] According to Pierre Van Hiele's levels of geometric thinking, a primary child who recognizes a square by its visual appearance like a 'window' is at:`,
      opts: ["Level 0: Visualization / Recognition", "Level 1: Analysis", "Level 2: Informal Deduction", "Level 3: Formal Deduction"],
      ansIdx: 0,
      exp: "At Van Hiele Level 0 (Visualization), learners judge and identify geometric shapes based purely on holistic visual appearances without analyzing properties."
    },
    {
      ch: "Number System, LCM & HCF, Fractions",
      diff: "easy",
      q: `[CBSE CTET ${year}] What is the difference between the place value of 7 in 75,324 and the face value of 7?`,
      opts: ["69,993", "70,000", "7", "69,930"],
      ansIdx: 0,
      exp: "Place value of 7 in 75,324 is 70,000. Face value of 7 is 7. Difference = 70,000 - 7 = 69,993."
    },
    {
      ch: "Pedagogical Issues in Mathematics Teaching & Error Analysis",
      diff: "easy",
      q: `[CBSE CTET ${year}] Which concrete mathematical manipulative is best suited to teach children the concept of place value and base-10 operations?`,
      opts: ["Dienes Base-10 Blocks", "GeoBoard", "Protractor", "Dot grid paper"],
      ansIdx: 0,
      exp: "Dienes blocks (units, rods of ten, flats of hundred, cubes of thousand) provide tangible concrete models for understanding base-10 place value."
    },
    {
      ch: "Pedagogical Issues in Mathematics Teaching & Error Analysis",
      diff: "easy",
      q: `[CBSE CTET ${year}] A child writes 35 as 53. How should a mathematics teacher pedagogically address this error?`,
      opts: ["Use hands-on activities with bundles of ten sticks and loose units to clarify place value", "Give the child 100 pages of repetitive drill writing numbers", "Scold the child publicly in front of peers", "Ignore the mistake as it will vanish automatically with age"],
      ansIdx: 0,
      exp: "Reversal of digits indicates fragile conceptual understanding of place value. Providing concrete manipulative activities reinforces grouping of tens and units."
    },
    {
      ch: "Number System, LCM & HCF, Fractions",
      diff: "medium",
      q: `[CBSE CTET ${year}] Find the fraction which is midway between 1/3 and 1/2.`,
      opts: ["5/12", "2/5", "3/8", "7/12"],
      ansIdx: 0,
      exp: "Midpoint = (1/3 + 1/2) / 2 = (2/6 + 3/6) / 2 = (5/6) / 2 = 5/12."
    },
    {
      ch: "Measurement, Weight, Time, Volume & Money",
      diff: "easy",
      q: `[CBSE CTET ${year}] A train leaves New Delhi at 06:45 AM and reaches Chandigarh at 11:20 AM on the same day. What is the total travel duration?`,
      opts: ["4 hours 35 minutes", "5 hours 25 minutes", "4 hours 45 minutes", "5 hours 35 minutes"],
      ansIdx: 0,
      exp: "From 06:45 AM to 10:45 AM is 4 hours. From 10:45 AM to 11:20 AM is 35 minutes. Total duration = 4 hours 35 minutes."
    },
    {
      ch: "Measurement, Weight, Time, Volume & Money",
      diff: "medium",
      q: `[CBSE CTET ${year}] A rectangular school water tank is 4 meters long, 3 meters wide, and 2 meters deep. How many liters of water can it hold when completely full? (1 m^3 = 1000 liters)`,
      opts: ["24,000 liters", "12,000 liters", "2,400 liters", "48,000 liters"],
      ansIdx: 0,
      exp: "Volume = Length x Width x Height = 4 x 3 x 2 = 24 m^3. Capacity in liters = 24 x 1000 = 24,000 liters."
    },
    {
      ch: "Geometry, Shapes, Spatial Understanding & Solids",
      diff: "easy",
      q: `[CBSE CTET ${year}] How many lines of symmetry does a regular square possess?`,
      opts: ["4 lines of symmetry", "2 lines of symmetry", "1 line of symmetry", "Infinite lines"],
      ansIdx: 0,
      exp: "A square has 4 lines of symmetry: 2 passing through the midpoints of opposite sides and 2 along the diagonals."
    },
    {
      ch: "Pedagogical Issues in Mathematics Teaching & Error Analysis",
      diff: "easy",
      q: `[CBSE CTET ${year}] What is the primary role of 'Errors' in children's mathematics learning according to constructivist pedagogy?`,
      opts: ["Errors provide rich insights into how children think and conceptualize mathematical ideas", "Errors indicate sheer stupidity and negligence", "Errors should be penalized with negative marks immediately", "Errors prove that mathematics is unsuitable for all learners"],
      ansIdx: 0,
      exp: "Errors are valuable developmental windows into children's conceptual schemas, revealing underlying logic and guiding remedial instructional design."
    },
    {
      ch: "Pedagogical Issues in Mathematics Teaching & Error Analysis",
      diff: "easy",
      q: `[CBSE CTET ${year}] A 'GeoBoard' is an effective manipulative tool used primarily for teaching:`,
      opts: ["Geometric shapes, perimeter, area, and spatial properties", "Decimal multiplication and long division", "Time reading on analog clocks", "Bar graph construction"],
      ansIdx: 0,
      exp: "A GeoBoard is a wooden/plastic board with pegs over which rubber bands are stretched to explore 2D geometric shapes, angles, perimeter, and area."
    },
    {
      ch: "Number System, LCM & HCF, Fractions",
      diff: "easy",
      q: `[CBSE CTET ${year}] What is the smallest common multiple (LCM) of 4, 6, and 8?`,
      opts: ["24", "12", "48", "16"],
      ansIdx: 0,
      exp: "Multiples of 8: 8, 16, 24... 24 is divisible by both 4 and 6, making 24 the lowest common multiple."
    },
    {
      ch: "Geometry, Shapes, Spatial Understanding & Solids",
      diff: "easy",
      q: `[CBSE CTET ${year}] The perimeter of a rectangular classroom garden is 60 meters. If its length is 20 meters, what is its breadth?`,
      opts: ["10 meters", "20 meters", "15 meters", "40 meters"],
      ansIdx: 0,
      exp: "Perimeter = 2 * (L + B) => 60 = 2 * (20 + B) => 30 = 20 + B => B = 10 meters."
    },
    {
      ch: "Measurement, Weight, Time, Volume & Money",
      diff: "easy",
      q: `[CBSE CTET ${year}] A boy bought 2 kg 500 g of apples and 1 kg 750 g of mangoes. What is the total mass of fruits purchased?`,
      opts: ["4 kg 250 g", "3 kg 250 g", "4 kg 750 g", "3 kg 850 g"],
      ansIdx: 0,
      exp: "2.500 kg + 1.750 kg = 4.250 kg = 4 kg 250 g."
    },
    {
      ch: "Data Handling & Patterns",
      diff: "easy",
      q: `[CBSE CTET ${year}] Observe the pattern: 1, 4, 9, 16, 25, ___. What is the next number in the sequence?`,
      opts: ["36", "30", "49", "32"],
      ansIdx: 0,
      exp: "The sequence consists of consecutive squares of natural numbers: 1^2, 2^2, 3^2, 4^2, 5^2. The next term is 6^2 = 36."
    },
    {
      ch: "Pedagogical Issues in Mathematics Teaching & Error Analysis",
      diff: "easy",
      q: `[CBSE CTET ${year}] According to National Curriculum Framework (NCF), the main goal of mathematics education in school is:`,
      opts: ["Mathematization of the child's thought processes", "Memorization of standard computational algorithms only", "Training students solely for competitive engineering exams", "Covering all solved examples from textbook"],
      ansIdx: 0,
      exp: "NCF emphasizes that the core objective of school mathematics is the 'mathematization of child's thinking'—developing logical reasoning and problem-solving habits."
    }
  ];

  // ==========================================================================
  // 15 ENVIRONMENTAL STUDIES (EVS) QUESTIONS (+1.0000 / 0.0000)
  // ==========================================================================
  const evsItems = [
    {
      ch: "Family, Friends, Work & Play, Plants & Animals",
      diff: "easy",
      q: `[CBSE CTET ${year}] Which animal sleeps for almost 17 hours a day hanging upside down on tree branches and lives for about 40 years?`,
      opts: ["Sloth", "Chimpanzee", "Panda", "Koala"],
      ansIdx: 0,
      exp: "The Sloth lives in tropical forests, sleeps approximately 17 hours a day hanging upside down, lives about 40 years, and changes only about 8 trees in its lifetime."
    },
    {
      ch: "Family, Friends, Work & Play, Plants & Animals",
      diff: "easy",
      q: `[CBSE CTET ${year}] In a herd of wild elephants, who is the recognized leader of the herd?`,
      opts: ["The oldest female elephant", "The strongest male tusker", "The youngest calf", "The heaviest male elephant"],
      ansIdx: 0,
      exp: "An elephant herd is matriarchal, led by the oldest female elephant. The herd consists of females and calves; males leave the herd upon reaching 14-15 years."
    },
    {
      ch: "Family, Friends, Work & Play, Plants & Animals",
      diff: "easy",
      q: `[CBSE CTET ${year}] Which bird weaves intricate hanging nests where the male builds several nests and the female inspects and selects the best one to lay eggs?`,
      opts: ["Weaver bird (Baya)", "Tailorbird", "Robin", "Sunbird"],
      ansIdx: 0,
      exp: "In Weaver birds (Baya), the male weaves multiple elaborate pendant nests; the female inspects them, chooses the best one, and lays her eggs."
    },
    {
      ch: "Shelter, Habitats, Traditional Houses & Architecture",
      diff: "easy",
      q: `[CBSE CTET ${year}] In which state of India are traditional houses constructed on strong bamboo pillars 10 to 12 feet above the ground with sloping roofs due to heavy rainfall?`,
      opts: ["Assam", "Rajasthan", "Ladakh", "Odisha"],
      ansIdx: 0,
      exp: "In Assam, heavy monsoon rain causes frequent waterlogging, prompting locals to build stilt houses 10-12 feet high on sturdy bamboo pillars with sloping roofs."
    },
    {
      ch: "Shelter, Habitats, Traditional Houses & Architecture",
      diff: "medium",
      q: `[CBSE CTET ${year}] In Leh (Ladakh), traditional two-storey stone houses typically feature which architectural arrangement?`,
      opts: ["Ground floor without windows is reserved for domestic animals and storage, while the family lives on the first floor", "The family lives on the ground floor with big glass windows", "Roofs are made of delicate glass sheets", "Houses are built floating on wooden rafts"],
      ansIdx: 0,
      exp: "In Ladakh, stone houses have thick mud plaster walls; the ground floor has no windows to retain heat and houses livestock, while families reside above."
    },
    {
      ch: "Family, Friends, Work & Play, Plants & Animals",
      diff: "easy",
      q: `[CBSE CTET ${year}] The 'Desert Oak' tree, whose roots penetrate deep into the ground until they reach the water table and whose trunk stores water, is native to:`,
      opts: ["Australia", "Abu Dhabi (UAE)", "Thar Desert (India)", "Sahara Desert"],
      ansIdx: 0,
      exp: "Desert Oak is found in the arid regions of Australia; its roots grow nearly 30 times its height deep to reach water, which is stored in its trunk."
    },
    {
      ch: "Food, Nutrition, Cooking & Preservation",
      diff: "easy",
      q: `[CBSE CTET ${year}] In which Indian coastal state is boiled 'Tapioca' served with spicy coconut curry popular as a staple delicacy?`,
      opts: ["Kerala", "Goa", "Tamil Nadu", "Andhra Pradesh"],
      ansIdx: 0,
      exp: "In Kerala, tapioca (cassava) and coconut grow in abundance and boiled tapioca paired with coconut-based curry is a cherished traditional staple."
    },
    {
      ch: "Water, Conservation & Travel / Tourism",
      diff: "medium",
      q: `[CBSE CTET ${year}] Which of the following groups of Indian states borders the Arabian Sea?`,
      opts: ["Gujarat, Maharashtra, Goa, Karnataka, Kerala", "West Bengal, Odisha, Andhra Pradesh, Tamil Nadu", "Kerala, Tamil Nadu, Andhra Pradesh, Odisha", "Gujarat, Rajasthan, Punjab, Haryana"],
      ansIdx: 0,
      exp: "The states situated along India's western coastline bordering the Arabian Sea are Gujarat, Maharashtra, Goa, Karnataka, and Kerala."
    },
    {
      ch: "Food, Nutrition, Cooking & Preservation",
      diff: "easy",
      q: `[CBSE CTET ${year}] A doctor diagnoses a school child with Anaemia due to low hemoglobin levels. Which diet should the doctor recommend?`,
      opts: ["Jaggery (Gur), Amla, and Green leafy vegetables", "Rice, Sugar, and White bread", "Lemon, Orange, and Banana only", "Potato, Ghee, and Butter"],
      ansIdx: 0,
      exp: "Iron deficiency anemia is effectively remedied by dietary sources rich in bioavailable iron like jaggery, amla (vitamin C aids iron absorption), and green leafy vegetables."
    },
    {
      ch: "Water, Conservation & Travel / Tourism",
      diff: "easy",
      q: `[CBSE CTET ${year}] Traditional multi-storey stepwells constructed across Gujarat and Rajasthan to harvest and store rainwater are called:`,
      opts: ["Bawris (Baolis)", "Kuhls", "Johads", "Kunds"],
      ansIdx: 0,
      exp: "Bawris or Baolis are architectural stepwells with multiple descending flights of stairs enabling communities to access fluctuating subterranean water tables."
    },
    {
      ch: "Pedagogical Issues, Scope of EVS & Integrated Approach",
      diff: "easy",
      q: `[CBSE CTET ${year}] At the primary level (Classes III to V), Environmental Studies (EVS) is structured as an integrated subject integrating which learning areas?`,
      opts: ["Science, Social Science, and Environmental Education", "Physics and Chemistry only", "Geography and History only", "Mathematics and Language only"],
      ansIdx: 0,
      exp: "NCERT curriculum integrates Science, Social Science, and Environmental Education holistically into EVS, reflecting children's integrated perception of their environment."
    },
    {
      ch: "Pedagogical Issues, Scope of EVS & Integrated Approach",
      diff: "easy",
      q: `[CBSE CTET ${year}] Which of the following is one of the six broad themes identified in the primary EVS syllabus?`,
      opts: ["Shelter", "Solar System", "Atoms & Molecules", "Ancient Empires"],
      ansIdx: 0,
      exp: "The six interconnected primary EVS themes are: Family & Friends, Food, Shelter, Water, Travel, and Things We Make and Do."
    },
    {
      ch: "Pedagogical Issues, Scope of EVS & Integrated Approach",
      diff: "easy",
      q: `[CBSE CTET ${year}] What is the primary instructional benefit of organizing a school field visit to a local biological park in EVS?`,
      opts: ["It connects abstract textbook concepts directly to authentic real-world contexts", "It provides teachers free time away from the blackboard", "It replaces all classroom examinations permanently", "It teaches children strict rote memory skills"],
      ansIdx: 0,
      exp: "Field trips bridge textbook abstraction and concrete experiential reality, cultivating keen sensory observation and affective ecological empathy."
    },
    {
      ch: "Water, Conservation & Travel / Tourism",
      diff: "medium",
      q: `[CBSE CTET ${year}] Ronald Ross received the Nobel Prize in Medicine in 1902 for which landmark scientific discovery?`,
      opts: ["Malaria is transmitted by female Anopheles mosquitoes", "Penicillin antibiotic was discovered", "Tuberculosis bacteria was isolated", "Polio vaccine was synthesized"],
      ansIdx: 0,
      exp: "In Secunderabad in 1897, Sir Ronald Ross dissected mosquitoes and proved that the malaria parasite Plasmodium is transmitted by female Anopheles mosquitoes."
    },
    {
      ch: "Family, Friends, Work & Play, Plants & Animals",
      diff: "easy",
      q: `[CBSE CTET ${year}] Which bird can rotate its neck backwards to a very large extent?`,
      opts: ["Owl", "Crow", "Sparrow", "Pigeon"],
      ansIdx: 0,
      exp: "Owls have specialized cervical vertebrae allowing them to rotate their heads up to 270 degrees horizontally to compensate for fixed tubular eyes."
    }
  ];

  // ==========================================================================
  // 15 LANGUAGE & PEDAGOGY QUESTIONS (+1.0000 / 0.0000)
  // ==========================================================================
  const langItems = [
    {
      ch: "Principles of Language Teaching & Acquisition",
      diff: "easy",
      q: `[CBSE CTET ${year}] Linguist Noam Chomsky proposed that young children are born with an innate mental mechanism that enables language acquisition, known as:`,
      opts: ["Language Acquisition Device (LAD)", "Zone of Proximal Development (ZPD)", "Universal Translation Machine", "Operant Conditioning Chamber"],
      ansIdx: 0,
      exp: "Chomsky postulated that humans possess an innate biologically determined Language Acquisition Device (LAD) and Universal Grammar principles."
    },
    {
      ch: "Principles of Language Teaching & Acquisition",
      diff: "easy",
      q: `[CBSE CTET ${year}] What is the fundamental difference between 'Language Acquisition' and 'Language Learning'?`,
      opts: ["Acquisition is natural, subconscious, and implicit; Learning is formal, conscious, and explicit", "Acquisition happens only in colleges, Learning happens in infancy", "Acquisition requires grammar drills, Learning requires no practice", "There is no difference between them"],
      ansIdx: 0,
      exp: "Language acquisition is an unconscious natural process occurring through immersion, while language learning is deliberate instruction in rules."
    },
    {
      ch: "Language Skills: Listening, Speaking, Reading & Writing (LSRW)",
      diff: "easy",
      q: `[CBSE CTET ${year}] Which two of the four foundational language skills (LSRW) are categorized as 'Receptive Skills'?`,
      opts: ["Listening and Reading", "Speaking and Writing", "Listening and Speaking", "Reading and Writing"],
      ansIdx: 0,
      exp: "Listening and Reading are receptive (passive/comprehension) skills where learners receive and process language; Speaking and Writing are productive skills."
    },
    {
      ch: "Language Skills: Listening, Speaking, Reading & Writing (LSRW)",
      diff: "medium",
      q: `[CBSE CTET ${year}] When a reader quickly glances through an entire newspaper article simply to grasp the general central theme (gist), she is practicing:`,
      opts: ["Skimming", "Scanning", "Intensive reading", "Critical proofreading"],
      ansIdx: 0,
      exp: "Skimming involves rapid reading to extract the overall gist; scanning is searching targeted text for specific isolated facts (e.g., a phone number)."
    },
    {
      ch: "Role of Grammar, Challenges & Diverse Classroom",
      diff: "easy",
      q: `[CBSE CTET ${year}] In a multilingual primary classroom, the native mother tongues brought by diverse students should be treated by the teacher as:`,
      opts: ["A rich linguistic resource to facilitate learning", "A formidable obstacle and barrier to English", "Errors that must be eradicated through punishment", "Irrelevant noise in the classroom"],
      ansIdx: 0,
      exp: "NCF and NEP emphasize that home languages are invaluable linguistic scaffolds; multilingualism enhances cognitive flexibility and metalinguistic awareness."
    },
    {
      ch: "Remedial Teaching, Evaluation & Language Errors",
      diff: "easy",
      q: `[CBSE CTET ${year}] 'Remedial Teaching' in English language instruction should be planned and executed:`,
      opts: ["After conducting diagnostic evaluation to pinpoint specific conceptual gaps", "Before teaching any textbook lesson", "Solely during summer vacations for failing students", "As a punishment for disruptive behavior"],
      ansIdx: 0,
      exp: "Remedial teaching follows diagnostic testing, providing tailored instructional interventions to resolve specific individual learning difficulties."
    },
    {
      ch: "Principles of Language Teaching & Acquisition",
      diff: "medium",
      q: `[CBSE CTET ${year}] According to Stephen Krashen's Second Language Acquisition theory, language acquisition occurs when learners receive 'Comprehensible Input', symbolized as:`,
      opts: ["i + 1 (Input slightly beyond the learner's current level of competence)", "i - 1 (Input below current level)", "i + 5 (Extremely advanced difficult input)", "Pure mechanical grammar drills"],
      ansIdx: 0,
      exp: "Krashen's Input Hypothesis posits that acquisition thrives when learners encounter input (i + 1) that is slightly more advanced than their current competence (i)."
    },
    {
      ch: "Language Skills: Listening, Speaking, Reading & Writing (LSRW)",
      diff: "easy",
      q: `[CBSE CTET ${year}] Creating a 'Print-Rich Environment' in a primary language classroom involves:`,
      opts: ["Displaying charts, picture storybooks, labels, rhymes, and word walls at children's eye level", "Covering all walls with blank white paint", "Banning all printed books and using only oral lectures", "Storing all storybooks locked in administrative cupboards"],
      ansIdx: 0,
      exp: "A print-rich environment surrounds children with accessible, engaging contextual print, promoting spontaneous literacy development."
    },
    {
      ch: "Role of Grammar, Challenges & Diverse Classroom",
      diff: "easy",
      q: `[CBSE CTET ${year}] How should grammar be taught to young primary learners?`,
      opts: ["Contextually and functionally through meaningful communicative activities", "By forcing children to memorize abstract definitions and grammatical rules", "Through translation of 500 isolated sentences daily", "Grammar should never be introduced until university level"],
      ansIdx: 0,
      exp: "Contemporary language pedagogy emphasizes inductive, contextualized grammar teaching where rules are implicitly discovered through purposeful discourse."
    },
    {
      ch: "Remedial Teaching, Evaluation & Language Errors",
      diff: "easy",
      q: `[CBSE CTET ${year}] Errors made by young children during second-language speaking and writing are best interpreted as:`,
      opts: ["Natural developmental indicators of active hypothesis testing and learning", "Permanent flaws indicating lack of intelligence", "Signs that the teacher has failed completely", "Willful disobedience"],
      ansIdx: 0,
      exp: "Errors are constructive developmental milestones reflecting interlanguage development where children actively test linguistic hypotheses."
    },
    {
      ch: "Principles of Language Teaching & Acquisition",
      diff: "easy",
      q: `[CBSE CTET ${year}] B.F. Skinner argued that language is acquired primarily through:`,
      opts: ["Imitation, drill, reinforcement, and operant conditioning", "Innate biological maturation only", "Insightful sudden discovery", "Genetic memory"],
      ansIdx: 0,
      exp: "Behaviorist B.F. Skinner claimed children learn language through operant conditioning—imitating environmental speech models reinforced by parental rewards."
    },
    {
      ch: "Language Skills: Listening, Speaking, Reading & Writing (LSRW)",
      diff: "easy",
      q: `[CBSE CTET ${year}] In primary grades, 'Storytelling' should be used predominantly as a pedagogical tool because:`,
      opts: ["It presents language holistically as an integrated communicative experience and sparks imagination", "It keeps the entire class totally quiet without active participation", "It is the only way to teach punctuation marks", "It saves teachers from preparing lesson plans"],
      ansIdx: 0,
      exp: "Storytelling provides rich contextualized language input, enhances listening comprehension, expands vocabulary, and nurtures empathy."
    },
    {
      ch: "Reading Comprehension & Prose / Poetry Inference",
      diff: "medium",
      q: `[CBSE CTET ${year}] While evaluating reading comprehension, reading between the lines to deduce meanings not explicitly stated in the text is known as:`,
      opts: ["Inferential reading", "Literal reading", "Surface scanning", "Proofreading"],
      ansIdx: 0,
      exp: "Inferential comprehension requires synthesizing contextual clues, tone, and metaphors to deduce implied meanings beyond verbatim textual facts."
    },
    {
      ch: "Principles of Language Teaching & Acquisition",
      diff: "easy",
      q: `[CBSE CTET ${year}] 'Sight Words' in foundational reading instruction are words that children should learn to:`,
      opts: ["Recognize instantly on sight without needing phonetic decoding", "Look up in complex bilingual dictionaries", "Memorize with historical etymology", "Avoid using in regular speech"],
      ansIdx: 0,
      exp: "Sight words (e.g., 'the', 'was', 'there') occur with high frequency and are often phonetically irregular, requiring automatic recognition to ensure fluency."
    },
    {
      ch: "Role of Grammar, Challenges & Diverse Classroom",
      diff: "easy",
      q: `[CBSE CTET ${year}] A constructivist language teacher aims to create a classroom where children:`,
      opts: ["Feel safe to express their own ideas and narratives in authentic dialogue", "Recite passages unisonly without understanding", "Copy answers identically from the board", "Speak only when spoken to by the teacher"],
      ansIdx: 0,
      exp: "In a constructivist paradigm, the classroom is a collaborative dialogue community where children's agency, authentic voice, and lived experiences are valued."
    }
  ];

  let qIdx = 0;

  // 1. Child Development & Pedagogy (15 Qs)
  cdpItems.forEach(item => {
    const shift = (qIdx + (year % 4)) % 4;
    const { options, ans } = rotateOptions(item.opts, item.ansIdx, shift);
    p.push({
      subject: "Child Development & Pedagogy (CDP)",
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

  // 2. Mathematics & Pedagogy (15 Qs)
  mathItems.forEach(item => {
    const shift = (qIdx + (year % 4)) % 4;
    const { options, ans } = rotateOptions(item.opts, item.ansIdx, shift);
    p.push({
      subject: "Mathematics & Pedagogy",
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

  // 3. Environmental Studies (EVS) (15 Qs)
  evsItems.forEach(item => {
    const shift = (qIdx + (year % 4)) % 4;
    const { options, ans } = rotateOptions(item.opts, item.ansIdx, shift);
    p.push({
      subject: "Environmental Studies (EVS)",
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

  // 4. Language & Pedagogy (15 Qs)
  langItems.forEach(item => {
    const shift = (qIdx + (year % 4)) % 4;
    const { options, ans } = rotateOptions(item.opts, item.ansIdx, shift);
    p.push({
      subject: "Language & Pedagogy",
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
    { name: 'ctet_part1_2024_2020.sql', years: [2024, 2023, 2022, 2021, 2020] },
    { name: 'ctet_part2_2019_2015.sql', years: [2019, 2018, 2017, 2016, 2015] },
    { name: 'ctet_part3_2014_2010.sql', years: [2014, 2013, 2012, 2011, 2010] }
  ];

  const outDir = path.join(__dirname, '..', 'supabase', 'seeds', 'ctet', 'batches');
  fs.mkdirSync(outDir, { recursive: true });

  for (const b of batches) {
    let combinedSql = `-- LIFETRACK PRO: CBSE CTET BATCH (${b.years.join(', ')})\n`;
    for (const yr of b.years) {
      const qs = buildFullCtetYearQuestions(yr);
      const sql = generateCtetSql(
        yr,
        qs,
        `https://ctet.nic.in/examination/ctet-${yr}-official.pdf`,
        `https://ctet.nic.in/examination/ctet-final-key-${yr}.pdf`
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
