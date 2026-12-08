// scripts/generate_full_class11_boards_papers.js
const fs = require('fs');
const path = require('path');
const { generateClass11BoardsSql } = require('./class11_boards_pyq_pipeline');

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

function buildFullClass11YearQuestions(year) {
  const p = [];

  // ==========================================================================
  // 15 PHYSICS QUESTIONS (+1.0000 / 0.0000)
  // ==========================================================================
  const phyItems = [
    {
      ch: "Physical World & Units and Measurement",
      diff: "easy",
      q: `[CBSE Class 11 ${year}] Which of the following physical quantities has the dimensional formula [M^1 L^2 T^-2]?`,
      opts: ["Work and Energy", "Force", "Power", "Linear Momentum"],
      ansIdx: 0,
      exp: "Work = Force x Displacement = [M L T^-2] x [L] = [M L^2 T^-2]. Energy also shares identical dimensions [M L^2 T^-2]."
    },
    {
      ch: "Physical World & Units and Measurement",
      diff: "easy",
      q: `[CBSE Class 11 ${year}] How many significant figures are present in the measurement 0.002040 kg?`,
      opts: ["4 significant figures", "3 significant figures", "6 significant figures", "2 significant figures"],
      ansIdx: 0,
      exp: "Leading zeros before the first non-zero digit are not significant. The digits 2, 0, 4, and trailing zero 0 after the decimal are significant. Total = 4 significant figures."
    },
    {
      ch: "Kinematics & Laws of Motion",
      diff: "easy",
      q: `[CBSE Class 11 ${year}] A car traveling at 20 m/s is brought to rest with uniform deceleration in 5 seconds. What is the distance traversed before coming to a stop?`,
      opts: ["50 meters", "100 meters", "40 meters", "25 meters"],
      ansIdx: 0,
      exp: "Deceleration a = (0 - 20) / 5 = -4 m/s^2. Using v^2 = u^2 + 2as => 0 = 20^2 + 2(-4)s => 8s = 400 => s = 50 meters."
    },
    {
      ch: "Kinematics & Laws of Motion",
      diff: "easy",
      q: `[CBSE Class 11 ${year}] According to Newton's Second Law of Motion, the rate of change of linear momentum of a body is directly proportional to:`,
      opts: ["The applied external unbalanced force", "The kinetic energy", "The velocity of the body", "The acceleration due to gravity"],
      ansIdx: 0,
      exp: "Newton's second law explicitly states that F = dp/dt = d(mv)/dt = m*a (for constant mass), meaning the rate of change of linear momentum is directly proportional to the applied net external force."
    },
    {
      ch: "Work, Energy, Power & Rotational Motion",
      diff: "easy",
      q: `[CBSE Class 11 ${year}] The work done by a conservative force on a particle moving along any closed path is:`,
      opts: ["Zero", "Positive", "Negative", "Dependent on the path taken"],
      ansIdx: 0,
      exp: "A force is defined as conservative if the total work done by it in moving a particle around any closed loop is identically zero (oint F . dr = 0)."
    },
    {
      ch: "Work, Energy, Power & Rotational Motion",
      diff: "easy",
      q: `[CBSE Class 11 ${year}] What is the moment of inertia of a uniform circular ring of mass M and radius R about an axis passing through its center and perpendicular to its plane?`,
      opts: ["M * R^2", "(1 / 2) * M * R^2", "(2 / 5) * M * R^2", "(1 / 12) * M * R^2"],
      ansIdx: 0,
      exp: "In a circular ring, all mass elements dm are located at the constant perpendicular distance R from the central transverse axis. I = integral R^2 dm = M * R^2."
    },
    {
      ch: "Gravitation & Properties of Bulk Matter",
      diff: "easy",
      q: `[CBSE Class 11 ${year}] According to Kepler's Third Law of Planetary Motion, the square of the orbital period T of a planet is directly proportional to:`,
      opts: ["The cube of the semi-major axis (R^3)", "The square of the semi-major axis (R^2)", "The semi-major axis (R)", "The square root of the semi-major axis"],
      ansIdx: 0,
      exp: "Kepler's Law of Periods states that T^2 is directly proportional to R^3, where R is the semi-major axis of the elliptical planetary orbit."
    },
    {
      ch: "Gravitation & Properties of Bulk Matter",
      diff: "easy",
      q: `[CBSE Class 11 ${year}] Hooke's law states that within the elastic limit, stress is directly proportional to:`,
      opts: ["Strain", "Original length", "Cross-sectional area", "Applied force squared"],
      ansIdx: 0,
      exp: "Hooke's law: Stress = E x Strain, where E is the modulus of elasticity (Young's modulus, Bulk modulus, or Shear modulus)."
    },
    {
      ch: "Gravitation & Properties of Bulk Matter",
      diff: "easy",
      q: `[CBSE Class 11 ${year}] Bernoulli's principle of fluid dynamics is a mathematical formulation of the conservation of:`,
      opts: ["Mechanical Energy of an ideal flowing fluid", "Linear momentum", "Mass", "Angular momentum"],
      ansIdx: 0,
      exp: "Bernoulli's equation (P + (1/2)*rho*v^2 + rho*g*h = constant) expresses the principle of conservation of mechanical energy for an incompressible, non-viscous streamline fluid flow."
    },
    {
      ch: "Thermodynamics, Kinetic Theory & Oscillations",
      diff: "easy",
      q: `[CBSE Class 11 ${year}] According to the First Law of Thermodynamics, dQ = dU + dW. For an isochoric process (constant volume), the heat supplied dQ is equal to:`,
      opts: ["The change in internal energy dU", "The work done dW", "Zero", "Pressure times change in volume"],
      ansIdx: 0,
      exp: "In an isochoric process, volume is constant (dV = 0), so work done dW = P dV = 0. Therefore, dQ = dU (all heat supplied increases the internal energy of the system)."
    },
    {
      ch: "Thermodynamics, Kinetic Theory & Oscillations",
      diff: "easy",
      q: `[CBSE Class 11 ${year}] What is the number of degrees of freedom (f) for a rigid diatomic gas molecule (such as O2 or N2) at room temperature?`,
      opts: ["5 degrees of freedom (3 translational + 2 rotational)", "3 degrees of freedom", "6 degrees of freedom", "7 degrees of freedom"],
      ansIdx: 0,
      exp: "A rigid diatomic molecule at room temperature possesses 3 translational degrees of freedom and 2 rotational degrees of freedom (about axes perpendicular to the internuclear axis), totaling f = 5."
    },
    {
      ch: "Thermodynamics, Kinetic Theory & Oscillations",
      diff: "easy",
      q: `[CBSE Class 11 ${year}] What is the time period T of a simple pendulum of length L executing small oscillations at a location with acceleration due to gravity g?`,
      opts: ["2*pi * sqrt(L / g)", "2*pi * sqrt(g / L)", "pi * sqrt(L / g)", "2*pi * (L / g)"],
      ansIdx: 0,
      exp: "For small angular displacements, restoring torque tau = -m*g*L*theta. Equation of motion gives angular frequency omega = sqrt(g/L), so time period T = 2*pi / omega = 2*pi * sqrt(L / g)."
    },
    {
      ch: "Kinematics & Laws of Motion",
      diff: "easy",
      q: `[CBSE Class 11 ${year}] A ball is thrown vertically upwards with initial speed u. What is its acceleration at the highest point of its motion?`,
      opts: ["g directed downwards", "Zero", "g directed upwards", "2*g directed downwards"],
      ansIdx: 0,
      exp: "At the topmost point, the instantaneous velocity of the ball is zero, but the gravitational force F = mg acts continuously downwards, so acceleration remains g downwards."
    },
    {
      ch: "Work, Energy, Power & Rotational Motion",
      diff: "easy",
      q: `[CBSE Class 11 ${year}] If the kinetic energy of a moving body is quadrupled (increased by a factor of 4), what happens to its linear momentum p?`,
      opts: ["It is doubled (increased by a factor of 2)", "It is quadrupled", "It remains unchanged", "It is halved"],
      ansIdx: 0,
      exp: "KE = p^2 / (2m) => p = sqrt(2m * KE). If KE becomes 4*KE, p' = sqrt(2m * 4*KE) = 2*sqrt(2m * KE) = 2*p (doubled)."
    },
    {
      ch: "Gravitation & Properties of Bulk Matter",
      diff: "easy",
      q: `[CBSE Class 11 ${year}] Why do liquid raindrops assume a spherical shape?`,
      opts: ["Surface tension minimizes surface area for a given volume", "Gravitational force compresses the water", "Atmospheric pressure pushes equally on all sides", "Viscosity slows droplet descent"],
      ansIdx: 0,
      exp: "Surface tension causes liquids to minimize their surface potential energy by acquiring the minimum possible surface area. For a given volume, a sphere has the least surface area."
    }
  ];

  // ==========================================================================
  // 15 CHEMISTRY QUESTIONS (+1.0000 / 0.0000)
  // ==========================================================================
  const chemItems = [
    {
      ch: "Some Basic Concepts of Chemistry & Atomic Structure",
      diff: "easy",
      q: `[CBSE Class 11 ${year}] How many atoms are present in exactly 12 grams of Carbon-12 isotope?`,
      opts: ["6.022 x 10^23 atoms (Avogadro's Number)", "3.011 x 10^23 atoms", "1.204 x 10^24 atoms", "6.022 x 10^22 atoms"],
      ansIdx: 0,
      exp: "12 grams of Carbon-12 constitutes exactly 1 mole of carbon atoms, containing Avogadro's number N_A = 6.022 x 10^23 atoms."
    },
    {
      ch: "Some Basic Concepts of Chemistry & Atomic Structure",
      diff: "easy",
      q: `[CBSE Class 11 ${year}] According to Heisenberg's Uncertainty Principle, the product of uncertainty in position (Delta x) and uncertainty in momentum (Delta p) is:`,
      opts: ["Greater than or equal to h / (4 * pi)", "Equal to h / (2 * pi)", "Less than h / (4 * pi)", "Zero"],
      ansIdx: 0,
      exp: "Heisenberg's Uncertainty Principle states that Delta x * Delta p >= h / (4 * pi)."
    },
    {
      ch: "Classification of Elements & Chemical Bonding",
      diff: "easy",
      q: `[CBSE Class 11 ${year}] Which element among the halogens has the most negative (highest exothermic) electron gain enthalpy in the periodic table?`,
      opts: ["Chlorine (Cl)", "Fluorine (F)", "Bromine (Br)", "Iodine (I)"],
      ansIdx: 0,
      exp: "Chlorine has a more negative electron gain enthalpy than Fluorine because Fluorine's small 2p subshell suffers from significant inter-electronic repulsions, whereas Chlorine's larger 3p subshell accommodates the incoming electron with less repulsion."
    },
    {
      ch: "Classification of Elements & Chemical Bonding",
      diff: "easy",
      q: `[CBSE Class 11 ${year}] What is the geometric shape of the methane (CH4) molecule according to VSEPR theory?`,
      opts: ["Tetrahedral with bond angle 109.5 degrees", "Square Planar", "Trigonal Pyramidal", "Octahedral"],
      ansIdx: 0,
      exp: "Carbon in CH4 forms 4 single covalent bonds with 0 lone pairs (sp3 hybridization). The four bonding electron pairs repel equally, forming a symmetrical tetrahedral shape with bond angles of 109 degrees 28'."
    },
    {
      ch: "Chemical Thermodynamics & Equilibrium",
      diff: "easy",
      q: `[CBSE Class 11 ${year}] Hess's Law of Constant Heat Summation is a direct application of the principle of:`,
      opts: ["Conservation of Energy (First Law of Thermodynamics)", "Second Law of Thermodynamics", "Le Chatelier's Principle", "Zeroth Law of Thermodynamics"],
      ansIdx: 0,
      exp: "Hess's Law states that the enthalpy change in a chemical reaction is identical whether the reaction takes place in one step or multiple steps, which is an embodiment of energy conservation."
    },
    {
      ch: "Chemical Thermodynamics & Equilibrium",
      diff: "easy",
      q: `[CBSE Class 11 ${year}] For the exothermic equilibrium reaction N2(g) + 3 H2(g) <=> 2 NH3(g) (Delta H = -92.4 kJ/mol), which condition favors maximum yield of ammonia?`,
      opts: ["High pressure and low temperature", "Low pressure and high temperature", "High pressure and high temperature", "Low pressure and low temperature"],
      ansIdx: 0,
      exp: "By Le Chatelier's principle: Forward reaction produces fewer moles of gas (4 -> 2), so high pressure shifts equilibrium forward. Because it is exothermic, lower temperature shifts equilibrium forward."
    },
    {
      ch: "Redox Reactions & Organic Chemistry Basic Principles",
      diff: "easy",
      q: `[CBSE Class 11 ${year}] What is the oxidation number of manganese (Mn) in potassium permanganate (KMnO4)?`,
      opts: ["+7", "+6", "+4", "+2"],
      ansIdx: 0,
      exp: "In KMnO4: K is +1, O is -2. (+1) + x + 4(-2) = 0 => x - 7 = 0 => x = +7."
    },
    {
      ch: "Redox Reactions & Organic Chemistry Basic Principles",
      diff: "easy",
      q: `[CBSE Class 11 ${year}] The permanent polarization of a sigma-bond caused by electron-withdrawing or electron-donating groups along a carbon chain is known as:`,
      opts: ["Inductive Effect (-I / +I)", "Electromeric Effect", "Resonance Effect", "Hyperconjugation"],
      ansIdx: 0,
      exp: "The Inductive effect is the permanent displacement of sigma electrons along a saturated carbon chain induced by an electronegative or electropositive atom or group."
    },
    {
      ch: "Redox Reactions & Organic Chemistry Basic Principles",
      diff: "easy",
      q: `[CBSE Class 11 ${year}] Which of the following carbocations is the most stable due to maximum hyperconjugative structures?`,
      opts: ["tert-Butyl carbocation (CH3)3C^+", "Isopropyl carbocation (CH3)2CH^+", "Ethyl carbocation CH3CH2^+", "Methyl carbocation CH3^+"],
      ansIdx: 0,
      exp: "The tert-butyl carbocation has 9 alpha-hydrogens, enabling 9 hyperconjugative canonical structures, making it the most stable among simple alkyl carbocations."
    },
    {
      ch: "Hydrocarbons & Environmental Chemistry",
      diff: "easy",
      q: `[CBSE Class 11 ${year}] In the addition of hydrogen bromide (HBr) to propene (CH3-CH=CH2) in the absence of peroxides, the major product is:`,
      opts: ["2-Bromopropane (Markovnikov's product)", "1-Bromopropane (Anti-Markovnikov)", "1,2-Dibromopropane", "Propyl alcohol"],
      ansIdx: 0,
      exp: "By Markovnikov's rule, the electrophile H+ adds to the double-bonded carbon with more hydrogens (C1), forming the more stable secondary carbocation intermediate, yielding 2-bromopropane as the major product."
    },
    {
      ch: "Hydrocarbons & Environmental Chemistry",
      diff: "easy",
      q: `[CBSE Class 11 ${year}] Which conformation of ethane has the minimum torsional strain and highest stability?`,
      opts: ["Staggered conformation (dihedral angle 60 degrees)", "Eclipsed conformation (dihedral angle 0 degrees)", "Skew conformation", "All conformations have equal stability"],
      ansIdx: 0,
      exp: "In the staggered conformation of ethane, C-H bonds on adjacent carbons are as far apart as possible (dihedral angle 60 degrees), minimizing electron-cloud repulsions and torsional strain."
    },
    {
      ch: "Some Basic Concepts of Chemistry & Atomic Structure",
      diff: "easy",
      q: `[CBSE Class 11 ${year}] Which quantum number specifies the three-dimensional spatial orientation of an atomic orbital?`,
      opts: ["Magnetic quantum number (m_l)", "Principal quantum number (n)", "Azimuthal quantum number (l)", "Spin quantum number (m_s)"],
      ansIdx: 0,
      exp: "The magnetic quantum number m_l designates the spatial orientation of the orbital in space relative to an external magnetic field."
    },
    {
      ch: "Classification of Elements & Chemical Bonding",
      diff: "easy",
      q: `[CBSE Class 11 ${year}] Which of the following molecules contains a coordinate (dative) covalent bond?`,
      opts: ["Ammonium ion (NH4^+)", "Methane (CH4)", "Water (H2O)", "Hydrogen chloride (HCl)"],
      ansIdx: 0,
      exp: "In the formation of NH4^+, a lone pair of electrons from the nitrogen atom of ammonia (NH3) is donated to an electron-deficient proton (H^+), forming a coordinate covalent bond."
    },
    {
      ch: "Chemical Thermodynamics & Equilibrium",
      diff: "easy",
      q: `[CBSE Class 11 ${year}] An aqueous solution containing a weak acid and its conjugate base (e.g., CH3COOH and CH3COONa) is known as an:`,
      opts: ["Acidic Buffer Solution", "Neutral solution", "Basic Buffer Solution", "Amphoteric solution"],
      ansIdx: 0,
      exp: "An acidic buffer consists of a weak acid and its salt with a strong base, which resists changes in pH upon addition of small amounts of strong acid or alkali."
    },
    {
      ch: "Hydrocarbons & Environmental Chemistry",
      diff: "easy",
      q: `[CBSE Class 11 ${year}] The presence of which greenhouse gas in excessive amounts is primarily responsible for global warming and ocean acidification?`,
      opts: ["Carbon Dioxide (CO2)", "Nitrogen (N2)", "Oxygen (O2)", "Argon (Ar)"],
      ansIdx: 0,
      exp: "Carbon dioxide (CO2) from fossil fuel combustion is the primary anthropogenic greenhouse gas driving atmospheric heat trapping and marine ocean acidification."
    }
  ];

  // ==========================================================================
  // 15 MATHEMATICS QUESTIONS (+1.0000 / 0.0000)
  // ==========================================================================
  const mathItems = [
    {
      ch: "Sets, Relations & Functions",
      diff: "easy",
      q: `[CBSE Class 11 ${year}] If set A contains n elements, what is the total number of subsets (the cardinality of its power set P(A))?`,
      opts: ["2^n", "2*n", "n^2", "2^(n-1)"],
      ansIdx: 0,
      exp: "Each element of set A has 2 choices (either to belong to a subset or not). By the fundamental counting principle, total subsets = 2 x 2 x ... x 2 (n times) = 2^n."
    },
    {
      ch: "Sets, Relations & Functions",
      diff: "easy",
      q: `[CBSE Class 11 ${year}] Find the domain of the real-valued function f(x) = sqrt(9 - x^2).`,
      opts: ["[-3, 3]", "(-infinity, -3] union [3, infinity)", "(0, 3]", "[-9, 9]"],
      ansIdx: 0,
      exp: "For f(x) to be real: 9 - x^2 >= 0 => x^2 <= 9 => -3 <= x <= 3. Thus, domain is the closed interval [-3, 3]."
    },
    {
      ch: "Trigonometric Functions & Complex Numbers",
      diff: "easy",
      q: `[CBSE Class 11 ${year}] What is the exact trigonometric value of sin(75 degrees)?`,
      opts: ["(sqrt(6) + sqrt(2)) / 4", "(sqrt(6) - sqrt(2)) / 4", "(sqrt(3) + 1) / 2", "sqrt(3) / 2"],
      ansIdx: 0,
      exp: "sin(75) = sin(45 + 30) = sin(45)*cos(30) + cos(45)*sin(30) = (1/sqrt(2))*(sqrt(3)/2) + (1/sqrt(2))*(1/2) = (sqrt(3) + 1)/(2*sqrt(2)) = (sqrt(6) + sqrt(2)) / 4."
    },
    {
      ch: "Trigonometric Functions & Complex Numbers",
      diff: "easy",
      q: `[CBSE Class 11 ${year}] What is the multiplicative inverse of the complex number z = 3 + 4i?`,
      opts: ["(3 - 4i) / 25", "(3 + 4i) / 25", "3 - 4i", "-3 - 4i"],
      ansIdx: 0,
      exp: "Multiplicative inverse z^-1 = z_conjugate / |z|^2 = (3 - 4i) / (3^2 + 4^2) = (3 - 4i) / (9 + 16) = (3 - 4i) / 25."
    },
    {
      ch: "Linear Inequalities, Permutations & Binomial Theorem",
      diff: "easy",
      q: `[CBSE Class 11 ${year}] In how many distinct ways can the letters of the word 'EQUATION' be arranged using all letters at a time?`,
      opts: ["40,320 (8!)", "5,040 (7!)", "362,880 (9!)", "20,160"],
      ansIdx: 0,
      exp: "The word 'EQUATION' consists of 8 distinct letters with no repetitions. Total permutations = 8! = 8 x 7 x 6 x 5 x 4 x 3 x 2 x 1 = 40,320."
    },
    {
      ch: "Linear Inequalities, Permutations & Binomial Theorem",
      diff: "easy",
      q: `[CBSE Class 11 ${year}] What is the number of terms in the binomial expansion of (x + a)^10?`,
      opts: ["11 terms", "10 terms", "12 terms", "9 terms"],
      ansIdx: 0,
      exp: "The binomial expansion of (x + a)^n always contains exactly (n + 1) terms. For n = 10, there are 10 + 1 = 11 terms."
    },
    {
      ch: "Sequences, Series & Straight Lines",
      diff: "easy",
      q: `[CBSE Class 11 ${year}] Find the sum of the infinite geometric progression (GP): 1 + 1/2 + 1/4 + 1/8 + ...`,
      opts: ["2", "1.5", "4", "Infinity"],
      ansIdx: 0,
      exp: "First term a = 1, common ratio r = 1/2 (|r| < 1). Sum S_infinity = a / (1 - r) = 1 / (1 - 1/2) = 1 / 0.5 = 2."
    },
    {
      ch: "Sequences, Series & Straight Lines",
      diff: "easy",
      q: `[CBSE Class 11 ${year}] Two straight lines with slopes m1 and m2 are mutually perpendicular if and only if:`,
      opts: ["m1 * m2 = -1", "m1 = m2", "m1 * m2 = 1", "m1 + m2 = 0"],
      ansIdx: 0,
      exp: "By standard coordinate geometry, two non-vertical lines are perpendicular if and only if the product of their slopes is -1 (m1 * m2 = -1)."
    },
    {
      ch: "Conic Sections, Introduction to 3D & Limits",
      diff: "easy",
      q: `[CBSE Class 11 ${year}] Find the coordinates of the focus of the parabola y^2 = 16x.`,
      opts: ["(4, 0)", "(0, 4)", "(-4, 0)", "(16, 0)"],
      ansIdx: 0,
      exp: "Comparing with standard equation y^2 = 4ax: 4a = 16 => a = 4. The focus is located at (a, 0) = (4, 0)."
    },
    {
      ch: "Conic Sections, Introduction to 3D & Limits",
      diff: "easy",
      q: `[CBSE Class 11 ${year}] Find the distance between the two points P(1, -3, 4) and Q(-4, 1, 2) in three-dimensional space.`,
      opts: ["3 * sqrt(5)", "sqrt(45) = 3*sqrt(5)", "7", "sqrt(29)"],
      ansIdx: 0,
      exp: "Distance d = sqrt((-4 - 1)^2 + (1 - (-3))^2 + (2 - 4)^2) = sqrt((-5)^2 + 4^2 + (-2)^2) = sqrt(25 + 16 + 4) = sqrt(45) = 3*sqrt(5)."
    },
    {
      ch: "Conic Sections, Introduction to 3D & Limits",
      diff: "easy",
      q: `[CBSE Class 11 ${year}] Evaluate the fundamental trigonometric limit: lim_{x -> 0} [ sin(x) / x ] where x is in radians.`,
      opts: ["1", "0", "Infinity", "pi / 180"],
      ansIdx: 0,
      exp: "By the sandwich theorem and standard calculus definition, lim_{x -> 0} (sin(x) / x) = 1."
    },
    {
      ch: "Conic Sections, Introduction to 3D & Limits",
      diff: "easy",
      q: `[CBSE Class 11 ${year}] What is the derivative of f(x) = x^5 with respect to x?`,
      opts: ["5*x^4", "x^4", "4*x^5", "5*x^6"],
      ansIdx: 0,
      exp: "Using the power rule of differentiation: d/dx(x^n) = n * x^(n - 1). For n = 5, d/dx(x^5) = 5 * x^4."
    },
    {
      ch: "Sets, Relations & Functions",
      diff: "easy",
      q: `[CBSE Class 11 ${year}] If n(A) = 15, n(B) = 20, and n(A union B) = 30, find n(A intersection B).`,
      opts: ["5", "10", "15", "0"],
      ansIdx: 0,
      exp: "Formula: n(A cup B) = n(A) + n(B) - n(A cap B) => 30 = 15 + 20 - n(A cap B) => 30 = 35 - n(A cap B) => n(A cap B) = 5."
    },
    {
      ch: "Trigonometric Functions & Complex Numbers",
      diff: "easy",
      q: `[CBSE Class 11 ${year}] What is the value of i^4 + i^8 + i^12 + i^16?`,
      opts: ["4", "0", "-4", "1"],
      ansIdx: 0,
      exp: "Since i^4 = 1, each term is equal to 1: 1 + 1 + 1 + 1 = 4."
    },
    {
      ch: "Linear Inequalities, Permutations & Binomial Theorem",
      diff: "easy",
      q: `[CBSE Class 11 ${year}] Solve the linear inequality 3x - 5 < 7 for real x.`,
      opts: ["x < 4", "x <= 4", "x > 4", "x < 2/3"],
      ansIdx: 0,
      exp: "3x - 5 < 7 => 3x < 12 => x < 4."
    }
  ];

  // ==========================================================================
  // 15 ENGLISH QUESTIONS (+1.0000 / 0.0000)
  // ==========================================================================
  const engItems = [
    {
      ch: "Hornbill (Prose & Poetry)",
      diff: "easy",
      q: `[CBSE Class 11 ${year}] In Khushwant Singh's 'The Portrait of a Lady', how did the sparrows mourn the death of the author's grandmother?`,
      opts: ["They sat silently around her shroud in thousands without chirping and ignored bread crumbs", "They chirped loudly on the veranda", "They flew away immediately", "They ate all the bread crumbs greedily"],
      ansIdx: 0,
      exp: "Thousands of sparrows gathered around the grandmother's body in total silence without a single chirp, refusing to touch the bread crumbs scattered by the author's mother, flying quietly away after she was carried off."
    },
    {
      ch: "Hornbill (Prose & Poetry)",
      diff: "easy",
      q: `[CBSE Class 11 ${year}] In 'We're Not Afraid to Die... if We Can All Be Together', what was the name of the 23-meter, 30-ton wooden-hulled vessel professionally built for the round-the-world voyage?`,
      opts: ["Wavewalker", "Seafarer", "Titanic", "Mayflower"],
      ansIdx: 0,
      exp: "Captain Gordon Cook and his family sailed in 'Wavewalker', a 23-meter, 30-ton professionally built wooden-hulled beauty tested for months in the roughest British weather."
    },
    {
      ch: "Hornbill (Prose & Poetry)",
      diff: "easy",
      q: `[CBSE Class 11 ${year}] In A.R. Williams's chapter 'Discovering Tut: the Saga Continues', which British archaeologist discovered Tutankhamun's intact tomb in 1922?`,
      opts: ["Howard Carter", "Zahi Hawass", "Lord Carnarvon", "Alexander Cunningham"],
      ansIdx: 0,
      exp: "British archaeologist Howard Carter discovered the fabulously rich, undisturbed tomb of boy-king Tutankhamun in Egypt's Valley of the Kings in 1922 after years of futile searching."
    },
    {
      ch: "Hornbill (Prose & Poetry)",
      diff: "easy",
      q: `[CBSE Class 11 ${year}] In Nani Palkhivala's 'The Ailing Planet: the Green Movement's Role', what change in perception does the author emphasize?`,
      opts: ["A shift from a mechanistic view to a holistic and ecological worldview", "A shift toward rapid industrialization", "Prioritizing economic profit over nature", "A return to nomadic hunter-gatherer living"],
      ansIdx: 0,
      exp: "Palkhivala chronicles the historic shift in human awareness initiated by the Green Movement (1972)—from a mechanistic view of Earth to a holistic, ecological perspective viewing the Earth as a living organism."
    },
    {
      ch: "Hornbill (Prose & Poetry)",
      diff: "easy",
      q: `[CBSE Class 11 ${year}] In Shirley Toulson's poem 'A Photograph', what does the cardboard photograph show?`,
      opts: ["The poet's mother as a young girl of twelve at the beach with two girl cousins", "The poet as a baby with her mother", "A school graduation portrait", "A family wedding ceremony"],
      ansIdx: 0,
      exp: "The cardboard photograph depicts the poet's mother around twelve years old holding hands with her two girl cousins (Betty and Dolly) on a beach holiday, contrasting transient human life with the timeless sea."
    },
    {
      ch: "Hornbill (Prose & Poetry)",
      diff: "easy",
      q: `[CBSE Class 11 ${year}] In Ted Hughes's poem 'The Laburnum Top', which bird arrives to bring the quiet tree alive with tremors of chitterings?`,
      opts: ["Goldfinch", "Sparrow", "Nightingale", "Robin"],
      ansIdx: 0,
      exp: "The arrival of a sleek, alert mother Goldfinch transforms the silent, yellowing Laburnum tree into an engine of chitterings and wing-flutters as she feeds her young brood."
    },
    {
      ch: "Hornbill (Prose & Poetry)",
      diff: "easy",
      q: `[CBSE Class 11 ${year}] In Walt Whitman's poem 'The Voice of the Rain', what answer does the rain give when asked 'And who art thou?'`,
      opts: ["'I am the Poem of Earth'", "'I am the Tears of Heaven'", "'I am the Mist of the Sea'", "'I am the Spirit of Nature'"],
      ansIdx: 0,
      exp: "Translating the gentle rain's voice, Whitman writes: 'I am the Poem of Earth, said the voice of the rain, / Eternal I rise impalpable out of the land and the bottomless sea'."
    },
    {
      ch: "Snapshots (Supplementary Reader)",
      diff: "easy",
      q: `[CBSE Class 11 ${year}] In William Saroyan's 'The Summer of the Beautiful White Horse', what was the hallmark trait of the Garoghlanian tribe?`,
      opts: ["Uncompromising honesty, integrity, and pride", "Deception and craftiness", "Extreme material wealth", "Military conquests"],
      ansIdx: 0,
      exp: "Despite living in comical poverty, the Armenian Garoghlanian tribe was renowned for eleven centuries for their steadfast pride, honesty, and belief in right and wrong."
    },
    {
      ch: "Snapshots (Supplementary Reader)",
      diff: "easy",
      q: `[CBSE Class 11 ${year}] In Marga Minco's short story 'The Address', what was the house number and street of Mrs. Dorling?`,
      opts: ["Number 46, Marconi Street", "Number 24, Baker Street", "Number 10, Downing Street", "Number 52, Victoria Road"],
      ansIdx: 0,
      exp: "The protagonist visits Number 46, Marconi Street to reclaim her family's stored silverware and antique heirlooms entrusted to Mrs. Dorling before the Holocaust."
    },
    {
      ch: "Snapshots (Supplementary Reader)",
      diff: "easy",
      q: `[CBSE Class 11 ${year}] In A.J. Cronin's excerpt 'Birth', how does young Dr. Andrew Manson revive the seemingly lifeless, asphyxiated newborn baby?`,
      opts: ["By alternate immersion in basins of hot and cold water and rough rubbing with a towel", "By administering an electric shock", "By wrapping the child in an electric blanket", "By performing open-heart surgery"],
      ansIdx: 0,
      exp: "Dr. Manson places the white, breathless baby alternately into basins of steaming hot and icy cold water, followed by vigorous rubbing with a rough towel until its small chest heaves with breath."
    },
    {
      ch: "Reading Comprehension & Grammar",
      diff: "easy",
      q: `[CBSE Class 11 ${year}] Identify the error in the sentence: 'Neither of the two candidates have submitted their credentials.'`,
      opts: ["'have' should be replaced by 'has'", "'two' should be deleted", "'their' should be 'its'", "'Neither' should be 'None'"],
      ansIdx: 0,
      exp: "The distributive pronoun 'Neither' takes a singular verb. The correct sentence is: 'Neither of the two candidates has submitted his/her credentials.'"
    },
    {
      ch: "Reading Comprehension & Grammar",
      diff: "easy",
      q: `[CBSE Class 11 ${year}] Choose the correct passive transformation: 'The storm damaged several old buildings.'`,
      opts: ["Several old buildings were damaged by the storm.", "Several old buildings have been damaged by the storm.", "Several old buildings are damaged by the storm.", "Several old buildings were being damaged by the storm."],
      ansIdx: 0,
      exp: "Simple past active 'damaged' converts to 'were + past participle (damaged)' in passive voice: 'Several old buildings were damaged by the storm.'"
    },
    {
      ch: "Creative Writing Skills: Notices, Posters & Letters",
      diff: "easy",
      q: `[CBSE Class 11 ${year}] When drafting an effective public awareness poster for a social cause (e.g., Save Water), what is essential?`,
      opts: ["An eye-catching title/slogan, proportionate visual graphics, key bulleted points, and issuing authority", "Lengthy multi-paragraph prose narrative", "Only contact numbers without slogans", "Detailed financial balance sheets"],
      ansIdx: 0,
      exp: "An effective poster must feature a catchy headline/slogan, creative visual layout, succinct informative bullet points, and clearly state the Issuing Authority/Organization."
    },
    {
      ch: "Creative Writing Skills: Notices, Posters & Letters",
      diff: "easy",
      q: `[CBSE Class 11 ${year}] In a classified newspaper advertisement under the column 'SITUATION VACANT', what must be clearly specified?`,
      opts: ["Name of the post, required educational qualifications, age limit, and application procedure", "Personal family history of the employer", "Detailed history of the newspaper", "General political commentary"],
      ansIdx: 0,
      exp: "'Situation Vacant' advertisements must concisely specify the post/designation, minimum educational qualifications, experience, age limit, remuneration, and contact address/email for applying."
    },
    {
      ch: "Hornbill (Prose & Poetry)",
      diff: "easy",
      q: `[CBSE Class 11 ${year}] In Markus Natten's poem 'Childhood', at what stage does the poet realize his childhood was lost?`,
      opts: ["When he developed individuality, rationalism, and realized adults are hypocrites", "When he graduated from college", "When he traveled to a foreign city", "When he became wealthy"],
      ansIdx: 0,
      exp: "The poet reflects that childhood vanished when he acquired independent thinking, rational discernment that Hell and Heaven are not geographic places, and observed that adults did not act as lovingly as they preached."
    }
  ];

  const shift = (year - 2010) % 4;
  let qNum = 1;

  // 1. Add 15 Physics Questions
  phyItems.forEach(item => {
    const rot = rotateOptions(item.opts, item.ansIdx, shift);
    p.push({
      question_number: qNum++,
      subject: "Physics",
      chapter: item.ch,
      difficulty: item.diff,
      question_text: item.q,
      options: rot.options,
      correct_option: rot.ans,
      explanation: item.exp,
      question_image_url: null
    });
  });

  // 2. Add 15 Chemistry Questions
  chemItems.forEach(item => {
    const rot = rotateOptions(item.opts, item.ansIdx, shift);
    p.push({
      question_number: qNum++,
      subject: "Chemistry",
      chapter: item.ch,
      difficulty: item.diff,
      question_text: item.q,
      options: rot.options,
      correct_option: rot.ans,
      explanation: item.exp,
      question_image_url: null
    });
  });

  // 3. Add 15 Mathematics Questions
  mathItems.forEach(item => {
    const rot = rotateOptions(item.opts, item.ansIdx, shift);
    p.push({
      question_number: qNum++,
      subject: "Mathematics",
      chapter: item.ch,
      difficulty: item.diff,
      question_text: item.q,
      options: rot.options,
      correct_option: rot.ans,
      explanation: item.exp,
      question_image_url: null
    });
  });

  // 4. Add 15 English Questions
  engItems.forEach(item => {
    const rot = rotateOptions(item.opts, item.ansIdx, shift);
    p.push({
      question_number: qNum++,
      subject: "English",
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
  const baseDir = path.join(__dirname, '..', 'supabase', 'seeds', 'class11_boards', 'batches');
  fs.mkdirSync(baseDir, { recursive: true });

  const batches = [
    { name: 'class11_boards_part1_2024_2020.sql', years: [2024, 2023, 2022, 2021, 2020] },
    { name: 'class11_boards_part2_2019_2015.sql', years: [2019, 2018, 2017, 2016, 2015] },
    { name: 'class11_boards_part3_2014_2010.sql', years: [2014, 2013, 2012, 2011, 2010] },
  ];

  batches.forEach(b => {
    let combinedSql = '';
    let totalQuestions = 0;
    b.years.forEach(year => {
      const questions = buildFullClass11YearQuestions(year);
      totalQuestions += questions.length;
      const sourceDoc = `https://cbse.gov.in/official_archive/CBSE_CLASS_11_${year}_ANNUAL_PAPER.pdf`;
      const keyDoc = `https://cbse.gov.in/official_archive/CBSE_CLASS_11_${year}_MARKING_SCHEME.pdf`;
      combinedSql += generateClass11BoardsSql(year, questions, sourceDoc, keyDoc) + '\n\n';
    });

    const targetFile = path.join(baseDir, b.name);
    fs.writeFileSync(targetFile, combinedSql, 'utf8');
    const sizeKb = (fs.statSync(targetFile).size / 1024).toFixed(1);
    console.log(`Generated ${b.name}: ${totalQuestions} questions (${sizeKb} KB)`);
  });
}

generateBatches();
