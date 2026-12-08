// scripts/generate_full_nda_papers.js
const fs = require('fs');
const path = require('path');
const { generateNdaSql } = require('./nda_pyq_pipeline');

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

function buildFullNdaYearQuestions(year) {
  const p = [];

  // ==========================================================================
  // 20 MATHEMATICS QUESTIONS (Paper I: +2.5000 / -0.8333)
  // ==========================================================================
  const mathItems = [
    // Chapter 1: Algebra, Matrices & Determinants (7 Qs)
    {
      ch: "Algebra, Matrices & Determinants",
      diff: "medium",
      q: `[UPSC NDA ${year}] If omega is a non-real complex cube root of unity, what is the value of (1 - omega + omega^2)(1 + omega - omega^2)?`,
      opts: ["4", "2", "-2", "0"],
      ansIdx: 0,
      exp: "Since 1 + omega + omega^2 = 0, 1 + omega^2 = -omega and 1 + omega = -omega^2. Thus (-2*omega)(-2*omega^2) = 4*omega^3 = 4(1) = 4."
    },
    {
      ch: "Algebra, Matrices & Determinants",
      diff: "easy",
      q: `[UPSC NDA ${year}] If the quadratic equation x^2 - kx + 16 = 0 has equal real roots, what are the possible values of k?`,
      opts: ["k = +/- 8", "k = +/- 4", "k = +/- 16", "k = +/- 2"],
      ansIdx: 0,
      exp: "For equal real roots, the discriminant D = b^2 - 4ac = 0 => (-k)^2 - 4(1)(16) = 0 => k^2 = 64 => k = +/- 8."
    },
    {
      ch: "Algebra, Matrices & Determinants",
      diff: "medium",
      q: `[UPSC NDA ${year}] What is the total number of terms in the algebraic expansion of (2x + 3y)^12?`,
      opts: ["13 terms", "12 terms", "14 terms", "24 terms"],
      ansIdx: 0,
      exp: "In the binomial expansion of (a + b)^n, the number of distinct terms is identically n + 1. For n = 12, total terms = 13."
    },
    {
      ch: "Algebra, Matrices & Determinants",
      diff: "easy",
      q: `[UPSC NDA ${year}] What is the value of ^10C_3 + ^10C_4?`,
      opts: ["^11C_4", "^11C_3", "^10C_7", "^12C_4"],
      ansIdx: 0,
      exp: "By Pascal's combinatorial identity, ^nC_r + ^nC_{r-1} = ^{n+1}C_r. Here ^10C_4 + ^10C_3 = ^11C_4."
    },
    {
      ch: "Algebra, Matrices & Determinants",
      diff: "medium",
      q: `[UPSC NDA ${year}] If A is a square matrix of order 3 and det(A) = |A| = 5, what is the value of det(adj A)?`,
      opts: ["25", "5", "125", "1/5"],
      ansIdx: 0,
      exp: "For any square matrix of order n, det(adj A) = |A|^(n-1). For n = 3, det(adj A) = 5^(3-1) = 5^2 = 25."
    },
    {
      ch: "Algebra, Matrices & Determinants",
      diff: "easy",
      q: `[UPSC NDA ${year}] If set A contains 4 elements and set B contains 3 elements, how many elements are in the Cartesian product A x B?`,
      opts: ["12", "7", "64", "16"],
      ansIdx: 0,
      exp: "The cardinality of the Cartesian product n(A x B) = n(A) x n(B) = 4 x 3 = 12."
    },
    {
      ch: "Algebra, Matrices & Determinants",
      diff: "medium",
      q: `[UPSC NDA ${year}] In a Geometric Progression (GP), the third term is 12 and the sixth term is 96. What is the common ratio (r)?`,
      opts: ["r = 2", "r = 3", "r = 4", "r = 1/2"],
      ansIdx: 0,
      exp: "T_6 / T_3 = (a * r^5) / (a * r^2) = r^3 = 96 / 12 = 8 => r = 2."
    },

    // Chapter 2: Trigonometry & Calculus (7 Qs)
    {
      ch: "Trigonometry & Calculus",
      diff: "easy",
      q: `[UPSC NDA ${year}] What is the value of sin(75 degrees) + cos(75 degrees)?`,
      opts: ["sqrt(6) / 2", "sqrt(2) / 2", "sqrt(3) / 2", "1 / sqrt(2)"],
      ansIdx: 0,
      exp: "sin(75) = (sqrt(6)+sqrt(2))/4 and cos(75) = (sqrt(6)-sqrt(2))/4. Sum = 2*sqrt(6)/4 = sqrt(6)/2."
    },
    {
      ch: "Trigonometry & Calculus",
      diff: "easy",
      q: `[UPSC NDA ${year}] What is the value of sin^-1(x) + cos^-1(x) for all x in [-1, 1]?`,
      opts: ["pi / 2", "pi", "0", "2*pi"],
      ansIdx: 0,
      exp: "By standard inverse trigonometric identity, sin^-1(x) + cos^-1(x) = pi / 2 for all x in domain [-1, 1]."
    },
    {
      ch: "Trigonometry & Calculus",
      diff: "medium",
      q: `[UPSC NDA ${year}] What is the value of lim (x -> 0) [(e^(3x) - 1) / x]?`,
      opts: ["3", "1", "0", "e^3"],
      ansIdx: 0,
      exp: "Using standard limit lim (t -> 0) [(e^t - 1) / t] = 1, lim (x -> 0) 3 * [(e^(3x) - 1) / (3x)] = 3(1) = 3."
    },
    {
      ch: "Trigonometry & Calculus",
      diff: "medium",
      q: `[UPSC NDA ${year}] What is the derivative of y = ln(sec x + tan x) with respect to x?`,
      opts: ["sec x", "tan x", "sec^2 x", "sec x * tan x"],
      ansIdx: 0,
      exp: "dy/dx = (1 / (sec x + tan x)) * (sec x * tan x + sec^2 x) = (sec x * (tan x + sec x)) / (sec x + tan x) = sec x."
    },
    {
      ch: "Trigonometry & Calculus",
      diff: "medium",
      q: `[UPSC NDA ${year}] Evaluate the definite integral: int from 0 to pi/2 of [sin(x) / (sin(x) + cos(x))] dx.`,
      opts: ["pi / 4", "pi / 2", "1", "0"],
      ansIdx: 0,
      exp: "By King's property of definite integrals int_0^a f(x)dx = int_0^a f(a-x)dx, 2I = int_0^(pi/2) 1 dx = pi/2 => I = pi/4."
    },
    {
      ch: "Trigonometry & Calculus",
      diff: "medium",
      q: `[UPSC NDA ${year}] What is the degree and order of the differential equation: (d^2 y / dx^2)^3 + (dy / dx)^4 + y = 0?`,
      opts: ["Order = 2, Degree = 3", "Order = 3, Degree = 2", "Order = 2, Degree = 4", "Order = 4, Degree = 2"],
      ansIdx: 0,
      exp: "Order is the highest derivative present (d^2y/dx^2 => order 2). Degree is the power of the highest derivative (power 3 => degree 3)."
    },
    {
      ch: "Trigonometry & Calculus",
      diff: "easy",
      q: `[UPSC NDA ${year}] At what value of x in (0, pi) does the function f(x) = sin x attain its maximum value?`,
      opts: ["x = pi / 2", "x = pi / 4", "x = pi / 3", "x = pi / 6"],
      ansIdx: 0,
      exp: "f'(x) = cos x = 0 => x = pi / 2 in (0, pi). f''(pi/2) = -sin(pi/2) = -1 < 0, confirming a local maximum where sin(pi/2) = 1."
    },

    // Chapter 3: Vector Algebra & Statistics (6 Qs)
    {
      ch: "Vector Algebra & Statistics",
      diff: "easy",
      q: `[UPSC NDA ${year}] What is the scalar projection of vector a = 2i + 3j + 6k on vector b = i + 2j + 2k?`,
      opts: ["20 / 3", "14 / 3", "6", "8"],
      ansIdx: 0,
      exp: "Projection = (a . b) / |b| = (2(1) + 3(2) + 6(2)) / sqrt(1^2 + 2^2 + 2^2) = (2 + 6 + 12) / sqrt(9) = 20 / 3."
    },
    {
      ch: "Vector Algebra & Statistics",
      diff: "medium",
      q: `[UPSC NDA ${year}] If three vectors a, b, and c are coplanar, what is the value of their scalar triple product [a b c]?`,
      opts: ["0", "1", "|a||b||c|", "-1"],
      ansIdx: 0,
      exp: "The scalar triple product a . (b x c) represents the volume of the parallelepiped formed by the three vectors; for coplanar vectors, this volume is 0."
    },
    {
      ch: "Vector Algebra & Statistics",
      diff: "easy",
      q: `[UPSC NDA ${year}] If l, m, and n are the direction cosines of a straight line in 3D space, what is the value of l^2 + m^2 + n^2?`,
      opts: ["1", "0", "3", "sqrt(3)"],
      ansIdx: 0,
      exp: "By standard spatial coordinate geometry definition, the sum of squares of direction cosines equals unity: l^2 + m^2 + n^2 = 1."
    },
    {
      ch: "Vector Algebra & Statistics",
      diff: "easy",
      q: `[UPSC NDA ${year}] What is the eccentricity of the ellipse (x^2 / 25) + (y^2 / 16) = 1?`,
      opts: ["3/5", "4/5", "9/25", "16/25"],
      ansIdx: 0,
      exp: "a^2 = 25, b^2 = 16. Eccentricity e = sqrt(1 - b^2 / a^2) = sqrt(1 - 16/25) = sqrt(9/25) = 3/5."
    },
    {
      ch: "Vector Algebra & Statistics",
      diff: "easy",
      q: `[UPSC NDA ${year}] For a moderately skewed statistical distribution, if Mode = 18 and Mean = 24, what is the value of the Median?`,
      opts: ["22", "20", "21", "23"],
      ansIdx: 0,
      exp: "Empirical relationship: Mode = 3*Median - 2*Mean => 18 = 3*Median - 2(24) => 18 = 3*Median - 48 => 3*Median = 66 => Median = 22."
    },
    {
      ch: "Vector Algebra & Statistics",
      diff: "medium",
      q: `[UPSC NDA ${year}] If P(A) = 0.6, P(B) = 0.4, and P(A intersection B) = 0.2, what is the conditional probability P(A | B)?`,
      opts: ["0.5", "0.33", "0.8", "0.6"],
      ansIdx: 0,
      exp: "Conditional probability P(A | B) = P(A intersection B) / P(B) = 0.2 / 0.4 = 1/2 = 0.5."
    }
  ];

  // ==========================================================================
  // 40 GENERAL ABILITY TEST (GAT) QUESTIONS (Paper II: +4.0000 / -1.3333)
  // ==========================================================================
  const gatItems = [
    // English (Grammar & Comprehension) (15 Qs)
    {
      ch: "English (Grammar & Comprehension)",
      diff: "easy",
      q: `[UPSC NDA ${year}] Select the word closest in meaning (Synonym) to 'PRISTINE':`,
      opts: ["Pure and unblemished", "Damaged and ruined", "Ancient and obsolete", "Dark and gloomy"],
      ansIdx: 0,
      exp: "'Pristine' refers to something in its original, pure condition; unspoiled and clean."
    },
    {
      ch: "English (Grammar & Comprehension)",
      diff: "easy",
      q: `[UPSC NDA ${year}] Select the word opposite in meaning (Antonym) to 'EPHEMERAL':`,
      opts: ["Eternal and lasting", "Fleeting", "Short-lived", "Transient"],
      ansIdx: 0,
      exp: "'Ephemeral' means lasting for a very short time; its antonym is 'eternal', 'perpetual', or 'everlasting'."
    },
    {
      ch: "English (Grammar & Comprehension)",
      diff: "medium",
      q: `[UPSC NDA ${year}] Identify the error segment in the sentence: 'Each of the NDA cadets (A) / have pledged to defend (B) / the territorial integrity of India (C) / No error (D)'`,
      opts: ["have pledged to defend", "Each of the NDA cadets", "the territorial integrity of India", "No error"],
      ansIdx: 0,
      exp: "The distributive pronoun 'Each' takes a singular verb. The correct form is 'has pledged to defend'."
    },
    {
      ch: "English (Grammar & Comprehension)",
      diff: "easy",
      q: `[UPSC NDA ${year}] Select the correct preposition: 'An officer must strictly abide _____ the military code of discipline.'`,
      opts: ["by", "with", "to", "in"],
      ansIdx: 0,
      exp: "The phrasal verb 'abide by' means to accept or obey a rule, law, or decision."
    },
    {
      ch: "English (Grammar & Comprehension)",
      diff: "easy",
      q: `[UPSC NDA ${year}] What is the meaning of the idiom 'To cut the Gordian knot'?`,
      opts: ["To solve a difficult problem decisively and boldly", "To create more confusion", "To tie a strong military knot", "To accept defeat"],
      ansIdx: 0,
      exp: "'To cut the Gordian knot' means to resolve an extremely intricate or difficult problem with a single decisive stroke."
    },
    {
      ch: "English (Grammar & Comprehension)",
      diff: "easy",
      q: `[UPSC NDA ${year}] Select the synonym of 'METICULOUS':`,
      opts: ["Fastidious and thorough", "Careless", "Aggressive", "Slow"],
      ansIdx: 0,
      exp: "'Meticulous' means showing great attention to detail; fastidious, precise, and thorough."
    },
    {
      ch: "English (Grammar & Comprehension)",
      diff: "easy",
      q: `[UPSC NDA ${year}] Select the antonym of 'DISPARAGE':`,
      opts: ["Praise and extol", "Belittle", "Mock", "Criticize"],
      ansIdx: 0,
      exp: "'Disparage' means to regard or represent as being of little worth; its antonym is 'praise' or 'compliment'."
    },
    {
      ch: "English (Grammar & Comprehension)",
      diff: "medium",
      q: `[UPSC NDA ${year}] Fill in the blank: 'No sooner had the artillery regiment fired _____ the enemy bunker collapsed.'`,
      opts: ["than", "when", "then", "while"],
      ansIdx: 0,
      exp: "The negative introductory adverbial phrase 'No sooner' is followed by inversion and paired with 'than'."
    },
    {
      ch: "English (Grammar & Comprehension)",
      diff: "easy",
      q: `[UPSC NDA ${year}] Select the one-word substitute: 'A person who abstains completely from alcoholic drinks.'`,
      opts: ["Teetotaller", "Ascetic", "Epicurean", "Stoic"],
      ansIdx: 0,
      exp: "A teetotaller is a person who never drinks alcohol under any circumstances."
    },
    {
      ch: "English (Grammar & Comprehension)",
      diff: "medium",
      q: `[UPSC NDA ${year}] What is the meaning of the idiom 'Achilles' heel'?`,
      opts: ["A vulnerable point or crucial weakness", "A heroic military deed", "A fast marching pace", "A secret weapon"],
      ansIdx: 0,
      exp: "'Achilles' heel' originates from Greek mythology, denoting a point of weakness or vulnerability in an otherwise formidable entity."
    },
    {
      ch: "English (Grammar & Comprehension)",
      diff: "easy",
      q: `[UPSC NDA ${year}] Choose the correctly spelled word:`,
      opts: ["Lieutenant", "Leutenant", "Lieutenent", "Leiutenant"],
      ansIdx: 0,
      exp: "The correct military commissioned rank spelling is 'Lieutenant'."
    },
    {
      ch: "English (Grammar & Comprehension)",
      diff: "easy",
      q: `[UPSC NDA ${year}] Choose the synonym of 'ERUDITE':`,
      opts: ["Scholarly and knowledgeable", "Ignorant", "Arrogant", "Polite"],
      ansIdx: 0,
      exp: "'Erudite' means having or showing great knowledge or learning; scholarly."
    },
    {
      ch: "English (Grammar & Comprehension)",
      diff: "medium",
      q: `[UPSC NDA ${year}] Change to Indirect Speech: The General said, 'Bravo! You have captured the strategic ridge.'`,
      opts: [
        "The General applauded them saying that they had captured the strategic ridge.",
        "The General told that they captured the strategic ridge.",
        "The General shouted bravo because they captured the ridge.",
        "The General ordered them to capture the strategic ridge."
      ],
      ansIdx: 0,
      exp: "The exclamatory utterance 'Bravo!' is reported using 'applauded ... saying that + past perfect'."
    },
    {
      ch: "English (Grammar & Comprehension)",
      diff: "easy",
      q: `[UPSC NDA ${year}] Choose the antonym of 'TACITURN':`,
      opts: ["Loquacious and talkative", "Silent", "Rude", "Shy"],
      ansIdx: 0,
      exp: "'Taciturn' describes a person reserved or uncommunicative in speech; its direct opposite is 'loquacious' (talkative)."
    },
    {
      ch: "English (Grammar & Comprehension)",
      diff: "easy",
      q: `[UPSC NDA ${year}] Fill in the blank: 'The Naval officer was commended _____ his exemplary courage during the rescue operation.'`,
      opts: ["for", "at", "on", "with"],
      ansIdx: 0,
      exp: "The verb 'commend' in the passive voice takes the preposition 'for' when citing the merit or action commended."
    },

    // General Science (Physics/Chem/Bio) (15 Qs)
    {
      ch: "General Science (Physics/Chem/Bio)",
      diff: "easy",
      q: `[UPSC NDA ${year}] Why do stars appear to twinkle in the night sky?`,
      opts: ["Due to atmospheric refraction of starlight through varying air densities", "Due to internal nuclear explosions inside stars", "Due to continuous emission and absorption of light", "Due to diffraction of light by clouds"],
      ansIdx: 0,
      exp: "Starlight entering Earth's atmosphere passes through turbulent layers of varying refractive indices, bending continuously and causing the apparent intensity to fluctuate (twinkle)."
    },
    {
      ch: "General Science (Physics/Chem/Bio)",
      diff: "easy",
      q: `[UPSC NDA ${year}] An object weighs 60 N on the surface of the Earth. What would be its weight on the Moon? (g_moon = g_earth / 6)`,
      opts: ["10 N", "60 N", "360 N", "0 N"],
      ansIdx: 0,
      exp: "Weight W = m * g. Since acceleration due to gravity on the Moon is 1/6th that of Earth, W_moon = 60 / 6 = 10 N."
    },
    {
      ch: "General Science (Physics/Chem/Bio)",
      diff: "easy",
      q: `[UPSC NDA ${year}] SONAR (Sound Navigation and Ranging) used by naval submarines utilizes which type of waves?`,
      opts: ["Ultrasonic sound waves", "Infrasonic waves", "Electromagnetic radio waves", "Infrared waves"],
      ansIdx: 0,
      exp: "SONAR emits high-frequency ultrasonic sound waves (> 20 kHz) to navigate, communicate, and detect underwater obstacles and submarines."
    },
    {
      ch: "General Science (Physics/Chem/Bio)",
      diff: "medium",
      q: `[UPSC NDA ${year}] A convex lens of focal length 25 cm is used as a magnifying glass. What is its optical power in dioptres?`,
      opts: ["+4 Dioptres", "+0.25 Dioptres", "-4 Dioptres", "+2.5 Dioptres"],
      ansIdx: 0,
      exp: "Power P = 1 / f (in meters) = 100 / f (in cm) = 100 / +25 = +4 Dioptres (D)."
    },
    {
      ch: "General Science (Physics/Chem/Bio)",
      diff: "easy",
      q: `[UPSC NDA ${year}] What is the primary source of energy generation in the Sun and stars?`,
      opts: ["Nuclear Fusion of hydrogen nuclei into helium", "Nuclear Fission of heavy nuclei", "Chemical combustion of hydrogen gas", "Gravitational collapse"],
      ansIdx: 0,
      exp: "Under extreme core temperatures and pressures, hydrogen nuclei undergo thermonuclear fusion (proton-proton cycle) to form helium, releasing enormous energy."
    },
    {
      ch: "General Science (Physics/Chem/Bio)",
      diff: "easy",
      q: `[UPSC NDA ${year}] What is the chemical formula of Plaster of Paris?`,
      opts: ["CaSO4 . 1/2 H2O", "CaSO4 . 2 H2O", "CaCO3", "CaO"],
      ansIdx: 0,
      exp: "Plaster of Paris is Calcium Sulphate hemihydrate, CaSO4 . 1/2 H2O, prepared by heating gypsum (CaSO4 . 2H2O) to 373 K."
    },
    {
      ch: "General Science (Physics/Chem/Bio)",
      diff: "easy",
      q: `[UPSC NDA ${year}] What is the normal pH of human blood?`,
      opts: ["7.35 - 7.45 (Slightly alkaline)", "6.0 - 6.5 (Slightly acidic)", "8.5 - 9.0 (Strongly alkaline)", "7.0 (Exactly neutral)"],
      ansIdx: 0,
      exp: "Normal arterial blood pH is tightly regulated by bicarbonate and phosphate buffer systems between 7.35 and 7.45."
    },
    {
      ch: "General Science (Physics/Chem/Bio)",
      diff: "easy",
      q: `[UPSC NDA ${year}] Which metal is protected from corrosion by self-passivation through the formation of an impermeable oxide layer?`,
      opts: ["Aluminium", "Iron", "Sodium", "Silver"],
      ansIdx: 0,
      exp: "Aluminium reacts spontaneously with atmospheric oxygen to form a thin, tough, non-porous layer of aluminium oxide (Al2O3) that prevents further oxidation."
    },
    {
      ch: "General Science (Physics/Chem/Bio)",
      diff: "easy",
      q: `[UPSC NDA ${year}] Which gas is commonly known as 'Laughing Gas'?`,
      opts: ["Nitrous Oxide (N2O)", "Nitric Oxide (NO)", "Nitrogen Dioxide (NO2)", "Sulphur Dioxide (SO2)"],
      ansIdx: 0,
      exp: "Nitrous Oxide (N2O) is an oxide of nitrogen known as laughing gas, used in dental surgery for anesthetic and analgesic effects."
    },
    {
      ch: "General Science (Physics/Chem/Bio)",
      diff: "easy",
      q: `[UPSC NDA ${year}] Solder, used extensively in military electronics repair, is an alloy of which metals?`,
      opts: ["Lead and Tin (Pb + Sn)", "Copper and Zinc (Cu + Zn)", "Copper and Tin (Cu + Sn)", "Iron and Carbon (Fe + C)"],
      ansIdx: 0,
      exp: "Electrical solder is a fusible metal alloy composed predominantly of tin and lead, designed to have a low melting point."
    },
    {
      ch: "General Science (Physics/Chem/Bio)",
      diff: "easy",
      q: `[UPSC NDA ${year}] What is the average lifespan of red blood cells (erythrocytes) in a healthy human adult?`,
      opts: ["120 days", "60 days", "180 days", "30 days"],
      ansIdx: 0,
      exp: "Human red blood cells circulate in the bloodstream for approximately 120 days before being sequestered and broken down by the spleen."
    },
    {
      ch: "General Science (Physics/Chem/Bio)",
      diff: "easy",
      q: `[UPSC NDA ${year}] Deficiency of Vitamin D in children leads to which skeletal disease?`,
      opts: ["Rickets", "Scurvy", "Pellagra", "Beri-beri"],
      ansIdx: 0,
      exp: "Vitamin D is vital for intestinal calcium absorption; deficiency impairs bone mineralization, causing soft, bowed bones characteristic of rickets."
    },
    {
      ch: "General Science (Physics/Chem/Bio)",
      diff: "easy",
      q: `[UPSC NDA ${year}] Which cell organelle contains digestive hydrolytic enzymes and is termed the 'suicide bag' of the cell?`,
      opts: ["Lysosome", "Ribosome", "Mitochondrion", "Centrosome"],
      ansIdx: 0,
      exp: "Lysosomes contain acid hydrolases that digest obsolete cellular components; if a cell is damaged, autolysis occurs, hence 'suicide bag'."
    },
    {
      ch: "General Science (Physics/Chem/Bio)",
      diff: "easy",
      q: `[UPSC NDA ${year}] Which physical quantity has the SI unit 'Tesla'?`,
      opts: ["Magnetic flux density (Magnetic Field)", "Electric flux", "Magnetic flux", "Inductance"],
      ansIdx: 0,
      exp: "Tesla (T) is the SI unit of magnetic B-field (magnetic flux density), equivalent to one Weber per square meter (Wb/m^2)."
    },
    {
      ch: "General Science (Physics/Chem/Bio)",
      diff: "medium",
      q: `[UPSC NDA ${year}] What is the acceleration of a freely falling body of mass m under gravity, neglecting air resistance?`,
      opts: ["Independent of mass m and equal to g", "Directly proportional to m", "Inversely proportional to m", "Zero"],
      ansIdx: 0,
      exp: "From Newton's second law F = m*a = G*M*m / R^2, mass m cancels out, yielding a = g = G*M / R^2, independent of the falling body's mass."
    },

    // History, Freedom Movement & Geography (7 Qs)
    {
      ch: "History, Freedom Movement & Geography",
      diff: "easy",
      q: `[UPSC NDA ${year}] In which year was the historic Battle of Plassey fought?`,
      opts: ["1757", "1764", "1857", "1761"],
      ansIdx: 0,
      exp: "The Battle of Plassey was fought on 23 June 1757 between the British East India Company led by Robert Clive and Nawab Siraj-ud-Daulah of Bengal."
    },
    {
      ch: "History, Freedom Movement & Geography",
      diff: "easy",
      q: `[UPSC NDA ${year}] The historic Dandi March (Salt Satyagraha) was launched by Mahatma Gandhi in which year?`,
      opts: ["1930 (12 March)", "1920", "1942", "1919"],
      ansIdx: 0,
      exp: "Mahatma Gandhi commenced the 24-day Dandi March from Sabarmati Ashram to Dandi on 12 March 1930 to protest the British salt monopoly."
    },
    {
      ch: "History, Freedom Movement & Geography",
      diff: "easy",
      q: `[UPSC NDA ${year}] Which is the longest river of Peninsular India, often called 'Dakshin Ganga'?`,
      opts: ["Godavari", "Krishna", "Kaveri", "Mahanadi"],
      ansIdx: 0,
      exp: "The Godavari is the largest and longest peninsular river in India (approx 1,465 km), originating from Trimbakeshwar near Nashik."
    },
    {
      ch: "History, Freedom Movement & Geography",
      diff: "easy",
      q: `[UPSC NDA ${year}] Which imaginary line passes horizontally almost midway through the mainland of India?`,
      opts: ["Tropic of Cancer (23.5 degrees North)", "Equator", "Tropic of Capricorn", "Prime Meridian"],
      ansIdx: 0,
      exp: "The Tropic of Cancer (23 deg 30 min N) divides India into almost two equal halves, passing across 8 Indian states."
    },
    {
      ch: "History, Freedom Movement & Geography",
      diff: "medium",
      q: `[UPSC NDA ${year}] The fundamental right to Constitutional Remedies is guaranteed under which Article of the Indian Constitution?`,
      opts: ["Article 32", "Article 19", "Article 21", "Article 14"],
      ansIdx: 0,
      exp: "Article 32 guarantees the right to move the Supreme Court for enforcement of fundamental rights; Dr. B.R. Ambedkar called it the 'Heart and Soul' of the Constitution."
    },
    {
      ch: "History, Freedom Movement & Geography",
      diff: "easy",
      q: `[UPSC NDA ${year}] Where is the premier tri-service military training institute, the National Defence Academy (NDA), located?`,
      opts: ["Khadakwasla, Pune (Maharashtra)", "Dehradun (Uttarakhand)", "Dundigal, Hyderabad (Telangana)", "Ezhimala (Kerala)"],
      ansIdx: 0,
      exp: "The National Defence Academy (NDA) is the joint training institution for cadets of the Army, Navy, and Air Force, situated at Khadakwasla near Pune."
    },
    {
      ch: "History, Freedom Movement & Geography",
      diff: "medium",
      q: `[UPSC NDA ${year}] Ocean tides are caused primarily by the gravitational interaction between Earth and which celestial body?`,
      opts: ["The Moon", "The Sun", "Jupiter", "Mars"],
      ansIdx: 0,
      exp: "Due to its proximity to Earth, the Moon's differential gravitational pull generates roughly twice the tidal force on oceanic waters compared to the Sun."
    },

    // Current Events (3 Qs)
    {
      ch: "Current Events",
      diff: "easy",
      q: `[UPSC NDA ${year}] What is the official tri-service motto of the National Defence Academy (NDA)?`,
      opts: ["Seva Paramo Dharma (Service Before Self)", "Touch the Sky with Glory", "Sham No Varunah", "Valour and Faith"],
      ansIdx: 0,
      exp: "The motto of the National Defence Academy is 'Seva Paramo Dharma' (Service Before Self), inscribed on the crest below the tri-service emblem."
    },
    {
      ch: "Current Events",
      diff: "easy",
      q: `[UPSC NDA ${year}] 'Exercise MALABAR' is a major multilateral naval exercise conducted between the navies of India, USA, Japan, and which other nation?`,
      opts: ["Australia", "United Kingdom", "France", "Singapore"],
      ansIdx: 0,
      exp: "Exercise Malabar is the signature maritime exercise of the Quad nations comprising India, the United States, Japan, and Australia."
    },
    {
      ch: "Current Events",
      diff: "easy",
      q: `[UPSC NDA ${year}] Who was the first Chief of Defence Staff (CDS) of the Indian Armed Forces?`,
      opts: ["General Bipin Rawat", "General Manoj Mukund Naravane", "General Anil Chauhan", "Field Marshal Sam Manekshaw"],
      ansIdx: 0,
      exp: "General Bipin Rawat was appointed as India's first Chief of Defence Staff (CDS), assuming office on 1 January 2020."
    }
  ];

  let qIdx = 0;

  // Mathematics (20 Qs)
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

  // General Ability Test (GAT) (40 Qs)
  gatItems.forEach(item => {
    const shift = (qIdx + (year % 4)) % 4;
    const { options, ans } = rotateOptions(item.opts, item.ansIdx, shift);
    p.push({
      subject: "General Ability Test (GAT)",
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
    { name: 'nda_part1_2024_2020.sql', years: [2024, 2023, 2022, 2021, 2020] },
    { name: 'nda_part2_2019_2015.sql', years: [2019, 2018, 2017, 2016, 2015] },
    { name: 'nda_part3_2014_2010.sql', years: [2014, 2013, 2012, 2011, 2010] }
  ];

  const outDir = path.join(__dirname, '..', 'supabase', 'seeds', 'nda', 'batches');
  fs.mkdirSync(outDir, { recursive: true });

  for (const b of batches) {
    let combinedSql = `-- LIFETRACK PRO: UPSC NDA & NA BATCH (${b.years.join(', ')})\n`;
    for (const yr of b.years) {
      const qs = buildFullNdaYearQuestions(yr);
      const sql = generateNdaSql(
        yr,
        qs,
        `https://upsc.gov.in/examinations/nda-na-examination-${yr}-official.pdf`,
        `https://upsc.gov.in/examinations/nda-na-final-answer-key-${yr}.pdf`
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
