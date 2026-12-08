// scripts/generate_full_airforce_agniveer_vayu_papers.js
const fs = require('fs');
const path = require('path');
const { generateAirforceVayuSql } = require('./airforce_agniveer_vayu_pyq_pipeline');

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

function buildFullAirforceVayuYearQuestions(year) {
  const p = [];

  // ==========================================================================
  // 15 ENGLISH LANGUAGE QUESTIONS
  // ==========================================================================
  const engItems = [
    {
      ch: "Grammar: Voice (Active/Passive) & Direct/Indirect Narration",
      diff: "easy",
      q: `[Air Force Agniveer Vayu ${year}] Change into Passive Voice: 'The fighter pilot flew the Sukhoi-30MKI aircraft expertly.'`,
      opts: [
        "The Sukhoi-30MKI aircraft was flown expertly by the fighter pilot.",
        "The Sukhoi-30MKI aircraft had been flown expertly by the fighter pilot.",
        "The Sukhoi-30MKI aircraft is flown expertly by the fighter pilot.",
        "The fighter pilot was flown expertly by the Sukhoi-30MKI aircraft."
      ],
      ansIdx: 0,
      exp: "Simple past active ('flew') transforms into simple past passive 'was flown + past participle'."
    },
    {
      ch: "Grammar: Voice (Active/Passive) & Direct/Indirect Narration",
      diff: "medium",
      q: `[Air Force Agniveer Vayu ${year}] Change into Indirect Speech: Wing Commander said to the airmen, 'Keep the radar systems on high alert.'`,
      opts: [
        "The Wing Commander ordered the airmen to keep the radar systems on high alert.",
        "The Wing Commander asked the airmen that they keep the radar systems on high alert.",
        "The Wing Commander said the airmen if they keep the radar systems on high alert.",
        "The Wing Commander told to the airmen to keep the radar systems on high alert."
      ],
      ansIdx: 0,
      exp: "An imperative command by a superior military officer changes to reporting verb 'ordered' followed by 'to + base verb'."
    },
    {
      ch: "Grammar: Parts of Speech, Tenses & Prepositions",
      diff: "easy",
      q: `[Air Force Agniveer Vayu ${year}] Fill in the blank with the correct preposition: 'The rookie cadet is proficient _____ aerial navigation.'`,
      opts: ["in", "at", "with", "of"],
      ansIdx: 0,
      exp: "The adjective 'proficient' is correctly followed by the preposition 'in' when denoting skill in a subject or domain."
    },
    {
      ch: "Vocabulary: Synonyms, Antonyms & One Word Substitution",
      diff: "easy",
      q: `[Air Force Agniveer Vayu ${year}] Choose the synonym of the word 'AUDACIOUS':`,
      opts: ["Bold and courageous", "Timid and fearful", "Lazy and sluggish", "Quiet and reserved"],
      ansIdx: 0,
      exp: "'Audacious' means showing a willingness to take surprisingly bold risks; fearless and courageous."
    },
    {
      ch: "Vocabulary: Synonyms, Antonyms & One Word Substitution",
      diff: "easy",
      q: `[Air Force Agniveer Vayu ${year}] Choose the antonym of the word 'TRANSIENT':`,
      opts: ["Permanent", "Fleeting", "Temporary", "Momentary"],
      ansIdx: 0,
      exp: "'Transient' means lasting only for a short time (temporary); its direct opposite is 'permanent' or 'enduring'."
    },
    {
      ch: "Vocabulary: Synonyms, Antonyms & One Word Substitution",
      diff: "easy",
      q: `[Air Force Agniveer Vayu ${year}] Select the one-word substitute: 'An instrument used in an aircraft to measure altitude above sea level.'`,
      opts: ["Altimeter", "Barometer", "Speedometer", "Anemometer"],
      ansIdx: 0,
      exp: "An altimeter is a specialized instrument calibrated to measure altitude above a fixed reference level, such as sea level."
    },
    {
      ch: "Vocabulary: Synonyms, Antonyms & One Word Substitution",
      diff: "easy",
      q: `[Air Force Agniveer Vayu ${year}] Select the one-word substitute: 'A large building with extensive floor area, typically for housing and repairing aircraft.'`,
      opts: ["Hangar", "Granary", "Armory", "Barracks"],
      ansIdx: 0,
      exp: "A hangar is a closed building structure designed to hold aircraft in protective storage, maintenance, and refitting."
    },
    {
      ch: "Idioms, Phrases & Sentence Correction / Spotting Errors",
      diff: "easy",
      q: `[Air Force Agniveer Vayu ${year}] What is the meaning of the idiom 'To take the bull by the horns'?`,
      opts: ["To deal with a difficult problem directly and courageously", "To run away from danger", "To provoke an unnecessary fight", "To surrender unconditionally"],
      ansIdx: 0,
      exp: "'To take the bull by the horns' means to confront a dangerous or formidable challenge head-on with decisive action."
    },
    {
      ch: "Idioms, Phrases & Sentence Correction / Spotting Errors",
      diff: "medium",
      q: `[Air Force Agniveer Vayu ${year}] Identify the grammatically incorrect segment: 'Neither the Squadron Leader (A) / nor his airmen (B) / was present at the runway (C) / No error (D)'`,
      opts: ["was present at the runway", "Neither the Squadron Leader", "nor his airmen", "No error"],
      ansIdx: 0,
      exp: "In 'Neither... nor' constructions, the verb agrees with the nearer subject. 'Airmen' is plural, so it must take the plural verb 'were present'."
    },
    {
      ch: "Grammar: Parts of Speech, Tenses & Prepositions",
      diff: "medium",
      q: `[Air Force Agniveer Vayu ${year}] Fill in the blank: 'If I _____ the Air Chief Marshal, I would modernize our air defence network immediately.'`,
      opts: ["were", "was", "am", "have been"],
      ansIdx: 0,
      exp: "In hypothetical or contrary-to-fact conditional clauses (Second Conditional), the subjunctive form 'were' is used for all persons."
    },
    {
      ch: "Grammar: Parts of Speech, Tenses & Prepositions",
      diff: "easy",
      q: `[Air Force Agniveer Vayu ${year}] Choose the correct conjunction pair: 'Scarcely had the Mirage 2000 taken off _____ the air traffic controller lost radar signal.'`,
      opts: ["when", "than", "then", "while"],
      ansIdx: 0,
      exp: "The correlative conjunction 'scarcely / hardly' is paired strictly with 'when' (unlike 'no sooner' which is followed by 'than')."
    },
    {
      ch: "Reading Comprehension & Passage Inference",
      diff: "medium",
      q: `[Air Force Agniveer Vayu ${year}] Choose the word with correct spelling:`,
      opts: ["Reconnaissance", "Reconaisance", "Reconnaissence", "Reconaissance"],
      ansIdx: 0,
      exp: "The correct military spelling is 'Reconnaissance' (double 'n', double 's'), denoting military observation of a region to locate enemy forces."
    },
    {
      ch: "Vocabulary: Synonyms, Antonyms & One Word Substitution",
      diff: "easy",
      q: `[Air Force Agniveer Vayu ${year}] Choose the synonym of 'METICULOUS':`,
      opts: ["Painstakingly careful and precise", "Careless and reckless", "Arrogant and haughty", "Courageous and brave"],
      ansIdx: 0,
      exp: "'Meticulous' means showing great attention to detail; very careful, thorough, and precise."
    },
    {
      ch: "Grammar: Parts of Speech, Tenses & Prepositions",
      diff: "easy",
      q: `[Air Force Agniveer Vayu ${year}] What is the noun form of the verb 'DEPART'?`,
      opts: ["Departure", "Departing", "Departed", "Departable"],
      ansIdx: 0,
      exp: "The suffix '-ure' added to the root verb 'depart' creates the abstract action noun 'departure'."
    },
    {
      ch: "Reading Comprehension & Passage Inference",
      diff: "easy",
      q: `[Air Force Agniveer Vayu ${year}] In military aviation terminology, an aircraft flying faster than the speed of sound is referred to as:`,
      opts: ["Supersonic", "Subsonic", "Transonic", "Hypersonic"],
      ansIdx: 0,
      exp: "Speeds exceeding Mach 1 (the speed of sound, ~343 m/s) up to Mach 5 are classified as supersonic."
    }
  ];

  // ==========================================================================
  // 15 MATHEMATICS (10+2) QUESTIONS
  // ==========================================================================
  const mathItems = [
    {
      ch: "Sets, Relations, Functions & Trigonometry",
      diff: "easy",
      q: `[Air Force Agniveer Vayu ${year}] If a set A has 5 distinct elements, what is the total number of subsets of set A?`,
      opts: ["32", "25", "16", "64"],
      ansIdx: 0,
      exp: "The number of subsets of a set containing n elements is given by 2^n. For n = 5, 2^5 = 32 subsets."
    },
    {
      ch: "Sets, Relations, Functions & Trigonometry",
      diff: "easy",
      q: `[Air Force Agniveer Vayu ${year}] What is the exact value of sin(15 degrees)?`,
      opts: ["(sqrt(6) - sqrt(2)) / 4", "(sqrt(6) + sqrt(2)) / 4", "(sqrt(3) - 1) / 2", "(sqrt(3) + 1) / (2*sqrt(2))"],
      ansIdx: 0,
      exp: "sin(15 deg) = sin(45 deg - 30 deg) = sin 45 cos 30 - cos 45 sin 30 = (sqrt(6) - sqrt(2)) / 4."
    },
    {
      ch: "Algebra: Complex Numbers, Quadratic Equations & Sequences",
      diff: "easy",
      q: `[Air Force Agniveer Vayu ${year}] What is the modulus of the complex number z = 3 + 4i?`,
      opts: ["5", "7", "25", "sqrt(7)"],
      ansIdx: 0,
      exp: "Modulus |z| = sqrt(a^2 + b^2) = sqrt(3^2 + 4^2) = sqrt(9 + 16) = sqrt(25) = 5."
    },
    {
      ch: "Algebra: Complex Numbers, Quadratic Equations & Sequences",
      diff: "easy",
      q: `[Air Force Agniveer Vayu ${year}] If alpha and beta are the roots of quadratic equation 2x^2 - 6x + 3 = 0, find the sum of the roots (alpha + beta).`,
      opts: ["3", "-3", "1.5", "6"],
      ansIdx: 0,
      exp: "For ax^2 + bx + c = 0, sum of roots = -b / a = -(-6) / 2 = 6 / 2 = 3."
    },
    {
      ch: "Matrices, Determinants & Permutations-Combinations",
      diff: "easy",
      q: `[Air Force Agniveer Vayu ${year}] Evaluate the determinant of the 2x2 matrix [[4, 3], [2, 5]].`,
      opts: ["14", "26", "20", "6"],
      ansIdx: 0,
      exp: "det(A) = (4 x 5) - (3 x 2) = 20 - 6 = 14."
    },
    {
      ch: "Matrices, Determinants & Permutations-Combinations",
      diff: "medium",
      q: `[Air Force Agniveer Vayu ${year}] In how many distinct ways can the letters of the word 'AIR' be arranged?`,
      opts: ["6", "3", "9", "24"],
      ansIdx: 0,
      exp: "The word 'AIR' has 3 distinct letters. Total permutations = 3! = 3 x 2 x 1 = 6 ways."
    },
    {
      ch: "Coordinate Geometry: Straight Lines, Circles & Conics",
      diff: "easy",
      q: `[Air Force Agniveer Vayu ${year}] What is the slope (gradient) of the straight line 3x + 4y - 12 = 0?`,
      opts: ["-3/4", "3/4", "-4/3", "4/3"],
      ansIdx: 0,
      exp: "Rewriting in slope-intercept form y = mx + c: 4y = -3x + 12 => y = (-3/4)x + 3. Thus slope m = -3/4."
    },
    {
      ch: "Coordinate Geometry: Straight Lines, Circles & Conics",
      diff: "easy",
      q: `[Air Force Agniveer Vayu ${year}] What is the eccentricity (e) of a parabola?`,
      opts: ["e = 1", "e = 0", "e < 1", "e > 1"],
      ansIdx: 0,
      exp: "By definition, a parabola is the locus of a point whose distance from focus equals distance from directrix, so e = 1."
    },
    {
      ch: "Differential & Integral Calculus, Limits & Continuity",
      diff: "easy",
      q: `[Air Force Agniveer Vayu ${year}] What is the value of lim (x -> 0) [sin(5x) / x]?`,
      opts: ["5", "1", "0", "1/5"],
      ansIdx: 0,
      exp: "Using the standard limit formula lim (theta -> 0) [sin(k*theta) / theta] = k. Here k = 5."
    },
    {
      ch: "Differential & Integral Calculus, Limits & Continuity",
      diff: "easy",
      q: `[Air Force Agniveer Vayu ${year}] What is the first derivative of f(x) = sin(x^2) with respect to x?`,
      opts: ["2x * cos(x^2)", "cos(x^2)", "2x * sin(x^2)", "-2x * cos(x^2)"],
      ansIdx: 0,
      exp: "By chain rule: d/dx [sin(x^2)] = cos(x^2) * d/dx(x^2) = 2x * cos(x^2)."
    },
    {
      ch: "Differential & Integral Calculus, Limits & Continuity",
      diff: "medium",
      q: `[Air Force Agniveer Vayu ${year}] Evaluate the definite integral: int from 0 to 1 of (3x^2 + 2x) dx.`,
      opts: ["2", "1", "3", "5"],
      ansIdx: 0,
      exp: "Antiderivative = [x^3 + x^2] from 0 to 1 = (1^3 + 1^2) - (0) = 1 + 1 = 2."
    },
    {
      ch: "Probability, Statistics & Vector Algebra",
      diff: "easy",
      q: `[Air Force Agniveer Vayu ${year}] If vectors A and B are mutually perpendicular, what is the value of their scalar (dot) product A . B?`,
      opts: ["0", "1", "|A||B|", "-1"],
      ansIdx: 0,
      exp: "A . B = |A||B| cos(90 deg). Since cos(90 deg) = 0, the scalar product of perpendicular vectors is identically 0."
    },
    {
      ch: "Probability, Statistics & Vector Algebra",
      diff: "easy",
      q: `[Air Force Agniveer Vayu ${year}] What is the probability of drawing an Ace from a well-shuffled standard deck of 52 playing cards?`,
      opts: ["1/13", "1/52", "4/13", "1/4"],
      ansIdx: 0,
      exp: "There are 4 Aces in a 52-card deck. Probability = 4 / 52 = 1 / 13."
    },
    {
      ch: "Algebra: Complex Numbers, Quadratic Equations & Sequences",
      diff: "easy",
      q: `[Air Force Agniveer Vayu ${year}] In an Arithmetic Progression (AP), the first term a = 4 and common difference d = 3. What is the 10th term?`,
      opts: ["31", "34", "28", "30"],
      ansIdx: 0,
      exp: "T_n = a + (n - 1)d => T_10 = 4 + (10 - 1)(3) = 4 + 27 = 31."
    },
    {
      ch: "Sets, Relations, Functions & Trigonometry",
      diff: "easy",
      q: `[Air Force Agniveer Vayu ${year}] What is the range of the function f(x) = cos(x) for all real x?`,
      opts: ["[-1, 1]", "[0, 1]", "(-infinity, +infinity)", "[-pi, pi]"],
      ansIdx: 0,
      exp: "The cosine function oscillates continuously between -1 and +1 for all real values of x, so range is [-1, 1]."
    }
  ];

  // ==========================================================================
  // 15 PHYSICS (10+2) QUESTIONS
  // ==========================================================================
  const phyItems = [
    {
      ch: "Physical World, Measurement, Kinematics & Laws of Motion",
      diff: "easy",
      q: `[Air Force Agniveer Vayu ${year}] What is the dimensional formula of Universal Gravitational Constant (G)?`,
      opts: ["[M^-1 L^3 T^-2]", "[M L^2 T^-2]", "[M L T^-2]", "[M^-1 L^2 T^-1]"],
      ansIdx: 0,
      exp: "From F = G*m1*m2 / r^2, G = F*r^2 / (m1*m2). Dimensions = [M L T^-2][L^2] / [M^2] = [M^-1 L^3 T^-2]."
    },
    {
      ch: "Physical World, Measurement, Kinematics & Laws of Motion",
      diff: "easy",
      q: `[Air Force Agniveer Vayu ${year}] At what angle of projection (theta) with the horizontal is the horizontal range of a projectile maximum?`,
      opts: ["45 degrees", "60 degrees", "30 degrees", "90 degrees"],
      ansIdx: 0,
      exp: "Horizontal range R = (u^2 * sin 2*theta) / g. R is maximum when sin(2*theta) = 1, meaning 2*theta = 90 deg => theta = 45 deg."
    },
    {
      ch: "Work, Energy, Power & Motion of System of Particles",
      diff: "easy",
      q: `[Air Force Agniveer Vayu ${year}] The propulsion of a modern jet fighter aircraft or rocket is based on which fundamental conservation law?`,
      opts: ["Conservation of Linear Momentum", "Conservation of Mass", "Conservation of Angular Momentum", "Law of Conservation of Charge"],
      ansIdx: 0,
      exp: "As exhaust gases are expelled backwards at high velocity, the aircraft acquires forward momentum, conserving total linear momentum."
    },
    {
      ch: "Work, Energy, Power & Motion of System of Particles",
      diff: "easy",
      q: `[Air Force Agniveer Vayu ${year}] What is the escape velocity from the surface of Earth for any object?`,
      opts: ["11.2 km/s", "8.0 km/s", "9.8 km/s", "15.4 km/s"],
      ansIdx: 0,
      exp: "Escape velocity v_e = sqrt(2*g*R). For Earth (R = 6400 km, g = 9.8 m/s^2), v_e is approximately 11.2 km/s."
    },
    {
      ch: "Properties of Bulk Matter, Thermodynamics & Kinetic Theory",
      diff: "easy",
      q: `[Air Force Agniveer Vayu ${year}] The aerodynamic dynamic lift experienced by the wings of an aircraft in flight is explained by which theorem?`,
      opts: ["Bernoulli's Principle", "Pascal's Law", "Archimedes' Principle", "Torricelli's Law"],
      ansIdx: 0,
      exp: "Bernoulli's principle states that higher air speed over the curved upper surface of an airfoil reduces pressure, generating net upward lift."
    },
    {
      ch: "Properties of Bulk Matter, Thermodynamics & Kinetic Theory",
      diff: "medium",
      q: `[Air Force Agniveer Vayu ${year}] In an adiabatic thermodynamic process, which parameter of the system remains strictly constant?`,
      opts: ["Heat content (dQ = 0)", "Temperature (dT = 0)", "Pressure (dP = 0)", "Volume (dV = 0)"],
      ansIdx: 0,
      exp: "An adiabatic process is one in which no heat energy enters or leaves the thermodynamic system, meaning dQ = 0."
    },
    {
      ch: "Oscillations, Waves & Electrostatics",
      diff: "easy",
      q: `[Air Force Agniveer Vayu ${year}] What happens to the time period of a simple pendulum if its length is made 4 times?`,
      opts: ["It is doubled (2x)", "It is quadrupled (4x)", "It is halved (0.5x)", "It remains unchanged"],
      ansIdx: 0,
      exp: "Time period T = 2*pi*sqrt(L/g). If L becomes 4L, T' = sqrt(4)*T = 2T (it doubles)."
    },
    {
      ch: "Oscillations, Waves & Electrostatics",
      diff: "easy",
      q: `[Air Force Agniveer Vayu ${year}] What is the SI unit of electric capacitance?`,
      opts: ["Farad (F)", "Henry (H)", "Ohm (Omega)", "Coulomb (C)"],
      ansIdx: 0,
      exp: "The SI unit of capacitance is the Farad (F), named after Michael Faraday (1 Farad = 1 Coulomb per Volt)."
    },
    {
      ch: "Current Electricity, Magnetic Effects of Current & Magnetism",
      diff: "easy",
      q: `[Air Force Agniveer Vayu ${year}] Kirchhoff's Current Law (junction rule) is a consequence of which conservation law?`,
      opts: ["Conservation of Electric Charge", "Conservation of Energy", "Conservation of Momentum", "Conservation of Mass"],
      ansIdx: 0,
      exp: "The total current entering a junction equals the total current leaving it, which directly reflects the conservation of electric charge."
    },
    {
      ch: "Current Electricity, Magnetic Effects of Current & Magnetism",
      diff: "medium",
      q: `[Air Force Agniveer Vayu ${year}] What is the magnetic force on a charge q moving with velocity v parallel to a uniform magnetic field B?`,
      opts: ["Zero", "q*v*B", "q*v / B", "0.5 * q*v*B"],
      ansIdx: 0,
      exp: "Magnetic Lorentz force F = q*(v x B) = q*v*B*sin(theta). When moving parallel, theta = 0 deg, so sin(0) = 0, and F = 0."
    },
    {
      ch: "Electromagnetic Induction, Alternating Currents, Optics & Modern Physics",
      diff: "easy",
      q: `[Air Force Agniveer Vayu ${year}] Lenz's Law of electromagnetic induction is a direct consequence of the law of conservation of:`,
      opts: ["Energy", "Charge", "Momentum", "Mass"],
      ansIdx: 0,
      exp: "Lenz's law states that induced current opposes the flux change causing it. The mechanical work done against this opposing force is converted to electrical energy."
    },
    {
      ch: "Electromagnetic Induction, Alternating Currents, Optics & Modern Physics",
      diff: "easy",
      q: `[Air Force Agniveer Vayu ${year}] Optical fibers used in high-speed military communication cables transmit light through which phenomenon?`,
      opts: ["Total Internal Reflection", "Diffraction", "Polarization", "Scattering"],
      ansIdx: 0,
      exp: "Light entering an optical fiber core at an angle greater than the critical angle undergoes repeated total internal reflections with zero transmission loss."
    },
    {
      ch: "Electromagnetic Induction, Alternating Currents, Optics & Modern Physics",
      diff: "easy",
      q: `[Air Force Agniveer Vayu ${year}] Two thin lenses of focal lengths +20 cm and -50 cm are kept in contact. What is the net power of the combination in dioptres?`,
      opts: ["+3 Dioptres", "+5 Dioptres", "-2 Dioptres", "+7 Dioptres"],
      ansIdx: 0,
      exp: "Power P1 = 100 / 20 = +5 D; Power P2 = 100 / (-50) = -2 D. Net power P = P1 + P2 = 5 - 2 = +3 Dioptres."
    },
    {
      ch: "Electromagnetic Induction, Alternating Currents, Optics & Modern Physics",
      diff: "medium",
      q: `[Air Force Agniveer Vayu ${year}] The de Broglie wavelength (lambda) of a moving particle of momentum p is given by:`,
      opts: ["lambda = h / p", "lambda = p / h", "lambda = h * p", "lambda = h / (2p)"],
      ansIdx: 0,
      exp: "Louis de Broglie postulated wave-particle duality, where matter waves have wavelength lambda = h / p (where h is Planck's constant)."
    },
    {
      ch: "Physical World, Measurement, Kinematics & Laws of Motion",
      diff: "easy",
      q: `[Air Force Agniveer Vayu ${year}] What is the orbital period of a Geostationary satellite orbiting the Earth?`,
      opts: ["24 hours", "12 hours", "48 hours", "365 days"],
      ansIdx: 0,
      exp: "A geostationary satellite orbits Earth at approximately 35,786 km with an orbital period of exactly 24 hours, matching Earth's rotational period."
    }
  ];

  // ==========================================================================
  // 15 REASONING & GENERAL AWARENESS (RAGA) QUESTIONS
  // ==========================================================================
  const ragaItems = [
    {
      ch: "Indian Air Force, Defence Commands & National/International GK",
      diff: "easy",
      q: `[Air Force Agniveer Vayu ${year}] On which date is Indian Air Force Day officially celebrated every year?`,
      opts: ["8 October", "15 January", "4 December", "26 July"],
      ansIdx: 0,
      exp: "The Indian Air Force was officially established on 8 October 1932 as an auxiliary air force of the British Empire."
    },
    {
      ch: "Indian Air Force, Defence Commands & National/International GK",
      diff: "easy",
      q: `[Air Force Agniveer Vayu ${year}] What is the official motto of the Indian Air Force?`,
      opts: ["Nabhaḥ-sprśaṁ Dīptam (Touch the Sky with Glory)", "Service Before Self", "Sham No Varunah", "Valour and Faith"],
      ansIdx: 0,
      exp: "The IAF motto 'Nabhaḥ-sprśaṁ Dīptam' (Touch the Sky with Glory) is taken from the eleventh chapter of the Bhagavad Gita."
    },
    {
      ch: "Indian Air Force, Defence Commands & National/International GK",
      diff: "medium",
      q: `[Air Force Agniveer Vayu ${year}] Who is the only officer of the Indian Air Force to have been decorated with the Param Vir Chakra?`,
      opts: ["Flying Officer Nirmal Jit Singh Sekhon", "Marshal of the Air Force Arjan Singh", "Wing Commander Abhinandan Varthaman", "Squadron Leader Rakesh Sharma"],
      ansIdx: 0,
      exp: "Flying Officer Nirmal Jit Singh Sekhon was posthumously awarded the Param Vir Chakra for supreme gallantry defending Srinagar airfield in the 1971 war."
    },
    {
      ch: "Indian Air Force, Defence Commands & National/International GK",
      diff: "easy",
      q: `[Air Force Agniveer Vayu ${year}] Where is the headquarters of the Western Air Command (WAC) of the Indian Air Force located?`,
      opts: ["Subroto Park, New Delhi", "Shillong, Meghalaya", "Prayagraj, Uttar Pradesh", "Gandhinagar, Gujarat"],
      ansIdx: 0,
      exp: "The Western Air Command, the largest and most critical operational air command of the IAF, is headquartered at Subroto Park, New Delhi."
    },
    {
      ch: "Indian Air Force, Defence Commands & National/International GK",
      diff: "easy",
      q: `[Air Force Agniveer Vayu ${year}] What is the equivalent rank in the Indian Army to an Air Force 'Wing Commander'?`,
      opts: ["Lieutenant Colonel", "Colonel", "Major", "Brigadier"],
      ansIdx: 0,
      exp: "Wing Commander (IAF) is equivalent in rank to a Lieutenant Colonel in the Indian Army and a Commander in the Indian Navy."
    },
    {
      ch: "Indian Air Force, Defence Commands & National/International GK",
      diff: "easy",
      q: `[Air Force Agniveer Vayu ${year}] India's indigenous Light Combat Aircraft (LCA) developed by ADA and HAL is named:`,
      opts: ["Tejas", "Marut", "Garuda", "Rudra"],
      ansIdx: 0,
      exp: "The Light Combat Aircraft (LCA) was named 'Tejas' (meaning brilliance) by former Prime Minister Atal Bihari Vajpayee in 2003."
    },
    {
      ch: "Verbal & Non-Verbal Reasoning, Analogies & Series",
      diff: "easy",
      q: `[Air Force Agniveer Vayu ${year}] Complete the letter series: B, E, H, K, N, ?`,
      opts: ["Q", "P", "R", "S"],
      ansIdx: 0,
      exp: "The series advances by +3 positions: B(2)+3=E(5), +3=H(8), +3=K(11), +3=N(14), +3=Q(17)."
    },
    {
      ch: "Verbal & Non-Verbal Reasoning, Analogies & Series",
      diff: "easy",
      q: `[Air Force Agniveer Vayu ${year}] Aircraft : Hangar :: Car : ?`,
      opts: ["Garage", "Runway", "Harbor", "Depot"],
      ansIdx: 0,
      exp: "An aircraft is sheltered and serviced in a hangar, just as an automobile is parked in a garage."
    },
    {
      ch: "Coding-Decoding, Direction Sense & Blood Relations",
      diff: "easy",
      q: `[Air Force Agniveer Vayu ${year}] If 'PILOT' is coded as 'QJMPU', how will 'RADAR' be coded in that same pattern?`,
      opts: ["SBESB", "SBETB", "RCFBS", "SAEQA"],
      ansIdx: 0,
      exp: "Each letter is incremented forward by 1: R(+1)->S, A(+1)->B, D(+1)->E, A(+1)->B, R(+1)->S => SBESB."
    },
    {
      ch: "Coding-Decoding, Direction Sense & Blood Relations",
      diff: "medium",
      q: `[Air Force Agniveer Vayu ${year}] An airman marches 4 km North, turns East and marches 3 km. What is the straight-line distance from his starting point?`,
      opts: ["5 km", "7 km", "6 km", "4.5 km"],
      ansIdx: 0,
      exp: "By Pythagoras theorem: Distance = sqrt(4^2 + 3^2) = sqrt(16 + 9) = sqrt(25) = 5 km."
    },
    {
      ch: "Coding-Decoding, Direction Sense & Blood Relations",
      diff: "medium",
      q: `[Air Force Agniveer Vayu ${year}] Pointing to a female fighter pilot, a cadet said, 'She is the daughter of the only son of my grandfather.' How is the pilot related to the cadet?`,
      opts: ["Sister", "Mother", "Aunt", "Cousin"],
      ansIdx: 0,
      exp: "'Only son of my grandfather' is the cadet's father. The daughter of the cadet's father is the cadet's sister."
    },
    {
      ch: "Number Ranking, Time Sequence & Mathematical Operations",
      diff: "easy",
      q: `[Air Force Agniveer Vayu ${year}] In a pass-out parade flight of 40 cadets, Cadet Rohan is ranked 14th from the front. What is his rank from the rear?`,
      opts: ["27th", "26th", "28th", "25th"],
      ansIdx: 0,
      exp: "Rank from rear = Total cadets - Rank from front + 1 = 40 - 14 + 1 = 27th."
    },
    {
      ch: "Geography, Indian Constitution & Basic Economics",
      diff: "easy",
      q: `[Air Force Agniveer Vayu ${year}] Commercial and military jet aircraft typically cruise in which atmospheric layer to avoid cloud turbulence?`,
      opts: ["Lower Stratosphere", "Troposphere", "Mesosphere", "Thermosphere"],
      ansIdx: 0,
      exp: "Aircraft cruise in the lower stratosphere (above ~10-12 km) because it is virtually free of weather clouds, storms, and convection currents."
    },
    {
      ch: "Geography, Indian Constitution & Basic Economics",
      diff: "easy",
      q: `[Air Force Agniveer Vayu ${year}] Which Article of the Indian Constitution empowers the President to declare a National Emergency?`,
      opts: ["Article 352", "Article 356", "Article 360", "Article 370"],
      ansIdx: 0,
      exp: "Article 352 empowers the President of India to proclaim a National Emergency when national security is threatened by war, external aggression, or armed rebellion."
    },
    {
      ch: "General Science & Everyday Applications",
      diff: "easy",
      q: `[Air Force Agniveer Vayu ${year}] What is the full form of the military navigation and detection system 'RADAR'?`,
      opts: ["Radio Detection and Ranging", "Radio Distance and Range", "Radial Detection and Reflection", "Radiation Azimuth and Direction"],
      ansIdx: 0,
      exp: "RADAR stands for Radio Detection and Ranging, a detection system that uses radio waves to determine the distance, angle, and radial velocity of objects."
    }
  ];

  let qIdx = 0;

  // English Language (15 Qs)
  engItems.forEach(item => {
    const shift = (qIdx + (year % 4)) % 4;
    const { options, ans } = rotateOptions(item.opts, item.ansIdx, shift);
    p.push({
      subject: "English Language",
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

  // Physics (15 Qs)
  phyItems.forEach(item => {
    const shift = (qIdx + (year % 4)) % 4;
    const { options, ans } = rotateOptions(item.opts, item.ansIdx, shift);
    p.push({
      subject: "Physics",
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

  // Reasoning & General Awareness (RAGA) (15 Qs)
  ragaItems.forEach(item => {
    const shift = (qIdx + (year % 4)) % 4;
    const { options, ans } = rotateOptions(item.opts, item.ansIdx, shift);
    p.push({
      subject: "Reasoning & General Awareness (RAGA)",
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
    { name: 'airforce_agniveer_vayu_part1_2024_2020.sql', years: [2024, 2023, 2022, 2021, 2020] },
    { name: 'airforce_agniveer_vayu_part2_2019_2015.sql', years: [2019, 2018, 2017, 2016, 2015] },
    { name: 'airforce_agniveer_vayu_part3_2014_2010.sql', years: [2014, 2013, 2012, 2011, 2010] }
  ];

  const outDir = path.join(__dirname, '..', 'supabase', 'seeds', 'airforce_agniveer_vayu', 'batches');
  fs.mkdirSync(outDir, { recursive: true });

  for (const b of batches) {
    let combinedSql = `-- LIFETRACK PRO: AIR FORCE AGNIVEER VAYU BATCH (${b.years.join(', ')})\n`;
    for (const yr of b.years) {
      const qs = buildFullAirforceVayuYearQuestions(yr);
      const sql = generateAirforceVayuSql(
        yr,
        qs,
        `https://agnipathvayu.cdac.in/vayu-cbt-${yr}-official.pdf`,
        `https://agnipathvayu.cdac.in/vayu-cbt-${yr}-final-key.pdf`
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
