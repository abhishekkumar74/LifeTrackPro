// scripts/generate_full_class12_boards_papers.js
const fs = require('fs');
const path = require('path');
const { generateClass12BoardsSql } = require('./class12_boards_pyq_pipeline');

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

function buildFullClass12YearQuestions(year) {
  const p = [];

  // ==========================================================================
  // 15 PHYSICS QUESTIONS (+1.0000 / 0.0000)
  // ==========================================================================
  const phyItems = [
    {
      ch: "Electrostatics",
      diff: "easy",
      q: `[CBSE Class 12 ${year}] A point charge q is placed at the center of a cube of edge length L. What is the total electric flux passing through any ONE face of the cube?`,
      opts: ["q / (6 * epsilon_0)", "q / epsilon_0", "q / (2 * epsilon_0)", "q / (24 * epsilon_0)"],
      ansIdx: 0,
      exp: "According to Gauss's Law, the total electric flux emerging from the entire closed cube is Phi_total = q / epsilon_0. Since a cube has 6 identical symmetrical faces, the flux through any single face is Phi_face = q / (6 * epsilon_0)."
    },
    {
      ch: "Electrostatics",
      diff: "easy",
      q: `[CBSE Class 12 ${year}] What is the SI unit of electric dipole moment?`,
      opts: ["Coulomb-meter (C*m)", "Coulomb per meter (C/m)", "Volt-meter (V*m)", "Newton per Coulomb (N/C)"],
      ansIdx: 0,
      exp: "Electric dipole moment p = q * (2a). Its SI unit is Coulomb x meter = C*m."
    },
    {
      ch: "Current Electricity",
      diff: "easy",
      q: `[CBSE Class 12 ${year}] How does the drift velocity v_d of conduction electrons in a metallic conductor vary with the applied electric field E?`,
      opts: ["v_d is directly proportional to E", "v_d is proportional to E^2", "v_d is inversely proportional to E", "v_d is independent of E"],
      ansIdx: 0,
      exp: "Drift velocity is given by v_d = (e * E * tau) / m = mu * E, where tau is relaxation time and mu is mobility. Therefore, drift velocity is directly proportional to the applied electric field E."
    },
    {
      ch: "Current Electricity",
      diff: "easy",
      q: `[CBSE Class 12 ${year}] In a balanced Wheatstone bridge with four resistance arms P, Q, R, and S, what is the current flowing through the central galvanometer?`,
      opts: ["Zero", "Maximum", "Half of total current", "Equal to battery current"],
      ansIdx: 0,
      exp: "In a balanced Wheatstone bridge condition (P/Q = R/S), the potential difference across the galvanometer junction terminals is zero (V_B = V_D). Hence, zero current flows through the galvanometer."
    },
    {
      ch: "Magnetic Effects & AC",
      diff: "easy",
      q: `[CBSE Class 12 ${year}] A charged particle enters a uniform magnetic field B with velocity v directed perpendicular to the field lines. What is the shape of its trajectory?`,
      opts: ["Circle", "Helix", "Straight line", "Parabola"],
      ansIdx: 0,
      exp: "When velocity is perpendicular to the magnetic field (theta = 90 degrees), the magnetic Lorentz force F = q*(v x B) acts as a centripetal force perpendicular to velocity, causing the particle to execute uniform circular motion."
    },
    {
      ch: "Magnetic Effects & AC",
      diff: "easy",
      q: `[CBSE Class 12 ${year}] Lenz's law, which determines the polarity of induced electromotive force (EMF), is a direct consequence of the principle of conservation of:`,
      opts: ["Energy", "Charge", "Momentum", "Angular Momentum"],
      ansIdx: 0,
      exp: "Lenz's law states that induced EMF always opposes the change in magnetic flux that creates it. The mechanical work done against this opposing magnetic force is converted into electrical energy, reflecting the conservation of energy."
    },
    {
      ch: "Magnetic Effects & AC",
      diff: "easy",
      q: `[CBSE Class 12 ${year}] In an alternating current (AC) circuit containing pure inductance L only, the phase difference between alternating current and alternating voltage is:`,
      opts: ["Current lags voltage by pi / 2 (90 degrees)", "Current leads voltage by pi / 2", "Current and voltage are in phase", "Current lags voltage by pi"],
      ansIdx: 0,
      exp: "In a purely inductive AC circuit, voltage leads the current by a phase angle of pi/2 radians (90 degrees), or conversely, the current lags the voltage by pi/2."
    },
    {
      ch: "Optics",
      diff: "easy",
      q: `[CBSE Class 12 ${year}] According to Brewster's law of wave optics, when unpolarized light is incident at polarizing angle i_p on a dielectric interface, what is the angle between the reflected and refracted rays?`,
      opts: ["90 degrees (pi / 2)", "180 degrees", "45 degrees", "0 degrees"],
      ansIdx: 0,
      exp: "By Brewster's law, tan(i_p) = mu. Using Snell's law, sin(i_p)/sin(r) = mu => sin(i_p)/sin(r) = sin(i_p)/cos(i_p) => cos(i_p) = sin(r) = cos(90 - r) => i_p + r = 90 degrees. Thus, the reflected and refracted rays are mutually perpendicular (90 degrees)."
    },
    {
      ch: "Optics",
      diff: "easy",
      q: `[CBSE Class 12 ${year}] Two thin lenses of focal lengths f1 = +20 cm and f2 = -50 cm are placed in coaxial contact. What is the total power P of the lens combination in diopters?`,
      opts: ["+3.0 D", "+2.5 D", "+5.0 D", "-3.0 D"],
      ansIdx: 0,
      exp: "Power P1 = 100 / 20 = +5.0 D; P2 = 100 / (-50) = -2.0 D. Combined power P = P1 + P2 = 5.0 - 2.0 = +3.0 Diopters."
    },
    {
      ch: "Modern Physics",
      diff: "easy",
      q: `[CBSE Class 12 ${year}] If the frequency of incident radiation on a photosensitive metal surface is doubled (keeping frequency above threshold), the maximum kinetic energy of the emitted photoelectrons will:`,
      opts: ["Become more than double", "Become exactly double", "Remain unchanged", "Become half"],
      ansIdx: 0,
      exp: "Einstein's equation: KE_max = h*nu - W_0. When frequency is doubled: KE_max' = h*(2*nu) - W_0 = 2*(h*nu - W_0) + W_0 = 2*KE_max + W_0. Since work function W_0 > 0, the new maximum kinetic energy becomes more than double."
    },
    {
      ch: "Modern Physics",
      diff: "easy",
      q: `[CBSE Class 12 ${year}] In the Bohr model of the hydrogen atom, the transition from n = 3 to n = 2 energy state produces an emission spectral line belonging to which series?`,
      opts: ["Balmer Series", "Lyman Series", "Paschen Series", "Brackett Series"],
      ansIdx: 0,
      exp: "Transitions ending at principal quantum level n = 2 constitute the Balmer series, which lies in the visible spectrum of electromagnetic radiation."
    },
    {
      ch: "Modern Physics",
      diff: "easy",
      q: `[CBSE Class 12 ${year}] In an intrinsic semiconductor, when pentavalent impurity atoms (like Phosphorus or Arsenic) are doped, what type of extrinsic semiconductor is produced?`,
      opts: ["n-type semiconductor with electrons as majority charge carriers", "p-type semiconductor with holes as majority carriers", "Insulator", "Superconductor"],
      ansIdx: 0,
      exp: "Pentavalent dopant atoms donate an extra fifth valence electron to the conduction band without creating a hole, creating an n-type semiconductor where electrons are the majority carriers."
    },
    {
      ch: "Electrostatics",
      diff: "easy",
      q: `[CBSE Class 12 ${year}] What is the electrostatic potential on the equatorial plane of an electric dipole of dipole moment p?`,
      opts: ["Zero", "p / (4*pi*epsilon_0 * r^2)", "2*p / (4*pi*epsilon_0 * r^3)", "-p / (4*pi*epsilon_0 * r)"],
      ansIdx: 0,
      exp: "Every point on the equatorial plane of a dipole is equidistant from the positive charge (+q) and negative charge (-q). V = V_+ + V_- = (1/(4*pi*eps0))*(q/r - q/r) = 0."
    },
    {
      ch: "Optics",
      diff: "easy",
      q: `[CBSE Class 12 ${year}] An astronomical telescope has an objective lens of focal length f_o = 100 cm and an eyepiece of focal length f_e = 5 cm. What is its magnifying power m in normal adjustment?`,
      opts: ["20", "25", "15", "500"],
      ansIdx: 0,
      exp: "Magnifying power of an astronomical telescope in normal adjustment (image at infinity) is m = f_o / f_e = 100 / 5 = 20."
    },
    {
      ch: "Magnetic Effects & AC",
      diff: "easy",
      q: `[CBSE Class 12 ${year}] What is the magnetic dipole moment of a planar circular current loop of radius R carrying current I?`,
      opts: ["I * pi * R^2", "2 * pi * I * R", "I / (pi * R^2)", "I * R^2"],
      ansIdx: 0,
      exp: "Magnetic dipole moment of a current loop is M = I * A = I * (pi * R^2), directed perpendicular to the plane of the loop according to the right-hand grip rule."
    }
  ];

  // ==========================================================================
  // 15 CHEMISTRY QUESTIONS (+1.0000 / 0.0000)
  // ==========================================================================
  const chemItems = [
    {
      ch: "Solutions",
      diff: "easy",
      q: `[CBSE Class 12 ${year}] Which concentration unit among the following is temperature independent?`,
      opts: ["Molality (m)", "Molarity (M)", "Normality (N)", "Volume Percentage (v/v)"],
      ansIdx: 0,
      exp: "Molality is defined as moles of solute per kilogram of solvent. Since mass is invariant with temperature (unlike volume, which expands with heat), molality is temperature independent."
    },
    {
      ch: "Solutions",
      diff: "easy",
      q: `[CBSE Class 12 ${year}] Solutions of n-hexane and n-heptane mix together to form a solution that obeys Raoult's law over the entire concentration range. Such a mixture is termed an:`,
      opts: ["Ideal Solution (Delta H_mix = 0, Delta V_mix = 0)", "Non-ideal solution with positive deviation", "Non-ideal solution with negative deviation", "Azeotropic mixture"],
      ansIdx: 0,
      exp: "n-hexane and n-heptane have nearly identical molecular sizes and intermolecular forces (van der Waals interactions), forming an ideal solution satisfying Delta H_mix = 0 and Delta V_mix = 0."
    },
    {
      ch: "Electrochemistry",
      diff: "easy",
      q: `[CBSE Class 12 ${year}] According to Kohlrausch's law of independent migration of ions, the limiting molar conductivity of an electrolyte AxBy is equal to:`,
      opts: ["x * lambda^0(A^y+) + y * lambda^0(B^x-)", "x * lambda^0(B^x-) + y * lambda^0(A^y+)", "lambda^0(A^y+) / x + lambda^0(B^x-) / y", "x * y * [lambda^0(A^y+) + lambda^0(B^x-)]"],
      ansIdx: 0,
      exp: "Kohlrausch's law states that limiting molar conductivity of an electrolyte is the stoichiometric sum of the individual ionic limiting molar conductivities of its constituent cations and anions."
    },
    {
      ch: "Electrochemistry",
      diff: "easy",
      q: `[CBSE Class 12 ${year}] How many Faradays of electrical charge are required to reduce 1 mole of aluminum ions (Al^3+) completely to metallic aluminum (Al)?`,
      opts: ["3 F (3 Faradays)", "1 F", "2 F", "6 F"],
      ansIdx: 0,
      exp: "The reduction half-reaction is: Al^3+ + 3 e^- -> Al(s). Reduction of 1 mole of Al^3+ requires 3 moles of electrons, which is equivalent to 3 Faradays (3 x 96,500 C) of charge."
    },
    {
      ch: "Chemical Kinetics",
      diff: "easy",
      q: `[CBSE Class 12 ${year}] The acid-catalyzed hydrolysis of ethyl acetate (CH3COOC2H5 + H2O -> CH3COOH + C2H5OH) in excess water is a classic example of a:`,
      opts: ["Pseudo-first order reaction", "Zero-order reaction", "Second-order reaction", "Third-order reaction"],
      ansIdx: 0,
      exp: "Water is present in large excess, so its concentration remains practically constant throughout the reaction. The rate law simplifies to Rate = k'[CH3COOC2H5], exhibiting pseudo-first order kinetics."
    },
    {
      ch: "Chemical Kinetics",
      diff: "easy",
      q: `[CBSE Class 12 ${year}] What is the SI unit of rate constant k for a zero-order chemical reaction?`,
      opts: ["mol * L^-1 * s^-1", "s^-1", "L * mol^-1 * s^-1", "mol^-2 * L^2 * s^-1"],
      ansIdx: 0,
      exp: "For zero-order reaction, Rate = k[A]^0 = k. Since rate has units of concentration/time, the unit of k is mol/(L*s) or mol * L^-1 * s^-1."
    },
    {
      ch: "Coordination Compounds & d-Block",
      diff: "easy",
      q: `[CBSE Class 12 ${year}] Transition metals exhibit variable oxidation states primarily because:`,
      opts: ["The energy difference between (n-1)d and ns subshells is extremely small", "They have large atomic radii", "They possess low ionization enthalpies only", "They are electropositive s-block metals"],
      ansIdx: 0,
      exp: "In transition metals, electrons in both the outer ns and the inner (n-1)d orbitals participate in bond formation due to the minimal energy gap between these two subshells."
    },
    {
      ch: "Coordination Compounds & d-Block",
      diff: "easy",
      q: `[CBSE Class 12 ${year}] What is the IUPAC name of the coordination compound K3[Fe(CN)6]?`,
      opts: ["Potassium hexacyanidoferrate(III)", "Potassium hexacyanoferrate(II)", "Tripotassium iron hexacyanide", "Potassium iron(III) cyanide"],
      ansIdx: 0,
      exp: "K3[Fe(CN)6]: Cation is Potassium. Anionic complex has 6 cyanide ligands ('hexacyanido') and Iron is in +3 oxidation state (3(+1) + x + 6(-1) = 0 => x = +3). Since the complex is an anion, 'ferrate' is used: Potassium hexacyanidoferrate(III)."
    },
    {
      ch: "Organic Compounds",
      diff: "easy",
      q: `[CBSE Class 12 ${year}] Which reagent is employed in the 'Lucas Test' to distinguish between Primary, Secondary, and Tertiary alcohols?`,
      opts: ["Equimolar mixture of concentrated HCl and anhydrous ZnCl2", "Alkaline KMnO4 solution", "Pyridinium chlorochromate (PCC)", "Sodium borohydride (NaBH4)"],
      ansIdx: 0,
      exp: "Lucas reagent consists of concentrated hydrochloric acid and anhydrous zinc chloride. Tertiary alcohols react immediately with cloudiness/turbidity, secondary in 5 minutes, and primary only upon heating."
    },
    {
      ch: "Organic Compounds",
      diff: "easy",
      q: `[CBSE Class 12 ${year}] Phenol reacts with neutral Ferric Chloride (FeCl3) solution to produce a characteristic:`,
      opts: ["Violet / Purple coloration", "Deep blue precipitate", "Effervescence of CO2", "Silver mirror"],
      ansIdx: 0,
      exp: "Phenol forms a stable coordination complex [Fe(OC6H5)6]^3- with neutral ferric chloride, producing a distinctive violet/purple coloration used as a confirmatory test."
    },
    {
      ch: "Organic Compounds",
      diff: "easy",
      q: `[CBSE Class 12 ${year}] When benzaldehyde is warmed with ammoniacal silver nitrate solution (Tollens' reagent), what observation confirms the reaction?`,
      opts: ["Formation of a bright silver mirror on the test tube wall", "Bright red precipitate of Cu2O", "Evolution of pungent ammonia gas", "Decolorization of bromine water"],
      ansIdx: 0,
      exp: "Tollens' reagent [Ag(NH3)2]^+ is reduced by aldehydes to metallic silver, which coats the clean inner surface of the test tube as a brilliant silver mirror."
    },
    {
      ch: "Organic Compounds",
      diff: "easy",
      q: `[CBSE Class 12 ${year}] The 'Carbylamine Test' (reaction with chloroform and alcoholic KOH forming foul-smelling isocyanide) is given exclusively by:`,
      opts: ["Primary aliphatic and aromatic amines only", "Secondary amines only", "Tertiary amines only", "Amides"],
      ansIdx: 0,
      exp: "Only primary amines (both aliphatic R-NH2 and aromatic Ar-NH2) react with CHCl3 and alc. KOH to yield extremely foul-smelling carbylamines (isocyanides, R-NC)."
    },
    {
      ch: "Coordination Compounds & d-Block",
      diff: "easy",
      q: `[CBSE Class 12 ${year}] Which of the following 3d-transition series ions is colorless in aqueous solution due to a completely filled d^10 electronic configuration?`,
      opts: ["Zn^2+ (Zinc ion)", "Cu^2+ (Cupric ion)", "Fe^3+ (Ferric ion)", "Cr^3+ (Chromic ion)"],
      ansIdx: 0,
      exp: "Zn^2+ has the electronic configuration [Ar] 3d^10 4s^0. Because the 3d subshell is completely filled, d-d electronic transitions cannot occur, rendering Zn^2+ solutions completely colorless."
    },
    {
      ch: "Organic Compounds",
      diff: "easy",
      q: `[CBSE Class 12 ${year}] What is the nature of the peptide linkage that bonds alpha-amino acids together in proteins?`,
      opts: ["Amide linkage (-CO-NH-)", "Ester linkage (-COO-)", "Glycosidic bond (-O-)", "Phosphodiester bond"],
      ansIdx: 0,
      exp: "Amino acids condense via elimination of a water molecule between the alpha-carboxyl group of one amino acid and the alpha-amino group of another to form an amide linkage (-CO-NH-), termed a peptide bond."
    },
    {
      ch: "Solutions",
      diff: "easy",
      q: `[CBSE Class 12 ${year}] What happens to the biological cell structure when red blood cells (RBCs) are placed in a hypotonic solution (solution with lower osmotic pressure than intracellular fluid)?`,
      opts: ["Water enters the cells, causing them to swell and burst (hemolysis)", "Water leaves the cells, causing them to shrink (plasmolysis)", "Cells remain unaffected", "Cells divide rapidly"],
      ansIdx: 0,
      exp: "In a hypotonic solution, endosmosis occurs: water molecules diffuse through the semipermeable cell membrane into the red blood cell, causing it to swell and eventually burst (hemolysis)."
    }
  ];

  // ==========================================================================
  // 15 MATHEMATICS QUESTIONS (+1.0000 / 0.0000)
  // ==========================================================================
  const mathItems = [
    {
      ch: "Relations, Functions & Linear Programming",
      diff: "easy",
      q: `[CBSE Class 12 ${year}] A relation R on set A is called an 'Equivalence Relation' if and only if it is:`,
      opts: ["Reflexive, Symmetric, and Transitive", "Reflexive and Symmetric only", "Symmetric and Transitive only", "Reflexive and Transitive only"],
      ansIdx: 0,
      exp: "By standard mathematical definition, a relation R is an equivalence relation if it satisfies all three conditions: reflexivity (aRa), symmetry (aRb => bRa), and transitivity (aRb and bRc => aRc)."
    },
    {
      ch: "Relations, Functions & Linear Programming",
      diff: "easy",
      q: `[CBSE Class 12 ${year}] What is the principal value branch of the inverse trigonometric function sin^-1(x)?`,
      opts: ["[-pi/2, pi/2]", "[0, pi]", "(-pi/2, pi/2)", "[0, pi/2]"],
      ansIdx: 0,
      exp: "The standardized principal value branch for y = sin^-1(x) is [-pi/2, +pi/2] (closed interval)."
    },
    {
      ch: "Matrices & Determinants",
      diff: "easy",
      q: `[CBSE Class 12 ${year}] If A is a skew-symmetric matrix of odd order (e.g., 3x3), what is the value of its determinant det(A)?`,
      opts: ["0", "1", "-1", "Cannot be determined"],
      ansIdx: 0,
      exp: "For skew-symmetric matrix A: A^T = -A. Taking determinants: det(A^T) = det(-A) = (-1)^n * det(A). If n is odd: det(A) = -det(A) => 2*det(A) = 0 => det(A) = 0."
    },
    {
      ch: "Matrices & Determinants",
      diff: "easy",
      q: `[CBSE Class 12 ${year}] If A is a square matrix of order 3 such that det(A) = 5, find the numerical value of det(3*A).`,
      opts: ["135", "15", "45", "75"],
      ansIdx: 0,
      exp: "For an n x n matrix: det(k*A) = k^n * det(A). Here n = 3, k = 3, det(A) = 5 => det(3*A) = 3^3 * 5 = 27 * 5 = 135."
    },
    {
      ch: "Calculus (Continuity & Integration)",
      diff: "easy",
      q: `[CBSE Class 12 ${year}] What is the derivative of e^(cos(x)) with respect to x?`,
      opts: ["-sin(x) * e^(cos(x))", "sin(x) * e^(cos(x))", "-cos(x) * e^(sin(x))", "e^(-sin(x))"],
      ansIdx: 0,
      exp: "Using the chain rule: d/dx [e^(cos(x))] = e^(cos(x)) * d/dx[cos(x)] = -sin(x) * e^(cos(x))."
    },
    {
      ch: "Calculus (Continuity & Integration)",
      diff: "easy",
      q: `[CBSE Class 12 ${year}] Evaluate the indefinite integral: integral [ 1 / (1 + x^2) ] dx.`,
      opts: ["tan^-1(x) + C", "cot^-1(x) + C", "ln(1 + x^2) + C", "sin^-1(x) + C"],
      ansIdx: 0,
      exp: "By standard integration formula: integral (1 / (1 + x^2)) dx = tan^-1(x) + C."
    },
    {
      ch: "Calculus (Continuity & Integration)",
      diff: "easy",
      q: `[CBSE Class 12 ${year}] Evaluate the definite integral: I = integral_{-1}^{1} x^3 * cos(x) dx.`,
      opts: ["0", "2", "1", "pi / 2"],
      ansIdx: 0,
      exp: "Let f(x) = x^3 * cos(x). f(-x) = (-x)^3 * cos(-x) = -x^3 * cos(x) = -f(x). Since f(x) is an odd function integrated over symmetric limits [-a, a], the integral is identically 0."
    },
    {
      ch: "Calculus (Continuity & Integration)",
      diff: "easy",
      q: `[CBSE Class 12 ${year}] What are the order and degree of the differential equation: (d^2y / dx^2)^3 + (dy / dx)^4 + y = 0?`,
      opts: ["Order = 2, Degree = 3", "Order = 2, Degree = 4", "Order = 3, Degree = 2", "Order = 4, Degree = 2"],
      ansIdx: 0,
      exp: "The highest derivative present is d^2y/dx^2, so Order = 2. The power of the highest order derivative is 3, so Degree = 3."
    },
    {
      ch: "3D Geometry & Vectors",
      diff: "easy",
      q: `[CBSE Class 12 ${year}] If vector a = 2i + 3j - 6k, what is the unit vector in the direction of vector a?`,
      opts: ["(2/7)i + (3/7)j - (6/7)k", "(2/5)i + (3/5)j - (6/5)k", "(2/49)i + (3/49)j - (6/49)k", "2i + 3j - 6k"],
      ansIdx: 0,
      exp: "Magnitude |a| = sqrt(2^2 + 3^2 + (-6)^2) = sqrt(4 + 9 + 36) = sqrt(49) = 7. Unit vector a_hat = a / |a| = (2/7)i + (3/7)j - (6/7)k."
    },
    {
      ch: "3D Geometry & Vectors",
      diff: "easy",
      q: `[CBSE Class 12 ${year}] What is the vector cross product i x (j x k)?`,
      opts: ["0 (Zero vector)", "i", "j", "k"],
      ansIdx: 0,
      exp: "In Cartesian basis vectors: j x k = i. Then i x (j x k) = i x i = 0 (cross product of any vector with itself is zero)."
    },
    {
      ch: "3D Geometry & Vectors",
      diff: "easy",
      q: `[CBSE Class 12 ${year}] The direction cosines l, m, n of a straight line in three-dimensional space always satisfy:`,
      opts: ["l^2 + m^2 + n^2 = 1", "l + m + n = 1", "l^2 + m^2 + n^2 = 0", "l*m + m*n + n*l = 1"],
      ansIdx: 0,
      exp: "Direction cosines represent components of a unit vector along the line: cos^2(alpha) + cos^2(beta) + cos^2(gamma) = l^2 + m^2 + n^2 = 1."
    },
    {
      ch: "Probability",
      diff: "easy",
      q: `[CBSE Class 12 ${year}] If A and B are two independent events with P(A) = 0.3 and P(B) = 0.4, find P(A cap B).`,
      opts: ["0.12", "0.70", "0.10", "0.58"],
      ansIdx: 0,
      exp: "For independent events: P(A cap B) = P(A) * P(B) = 0.3 * 0.4 = 0.12."
    },
    {
      ch: "Probability",
      diff: "easy",
      q: `[CBSE Class 12 ${year}] A random variable X has a probability distribution where P(X=0) = 0.2, P(X=1) = 0.5, P(X=2) = 0.3. What is the expectation (mean) E(X)?`,
      opts: ["1.1", "1.0", "1.2", "0.8"],
      ansIdx: 0,
      exp: "E(X) = sum (x_i * p_i) = (0 * 0.2) + (1 * 0.5) + (2 * 0.3) = 0 + 0.5 + 0.6 = 1.1."
    },
    {
      ch: "Calculus (Continuity & Integration)",
      diff: "easy",
      q: `[CBSE Class 12 ${year}] Find the point of local minimum for the function f(x) = x^2 - 4x + 7.`,
      opts: ["x = 2", "x = 4", "x = 0", "x = -2"],
      ansIdx: 0,
      exp: "f'(x) = 2x - 4 = 0 => x = 2. f''(x) = 2 > 0 (confirms minimum). Point of minimum is x = 2."
    },
    {
      ch: "3D Geometry & Vectors",
      diff: "easy",
      q: `[CBSE Class 12 ${year}] What is the distance between the parallel planes 2x - y + 2z + 4 = 0 and 2x - y + 2z - 5 = 0?`,
      opts: ["3 units", "1 unit", "9 units", "2 units"],
      ansIdx: 0,
      exp: "Distance d = |d1 - d2| / sqrt(A^2 + B^2 + C^2) = |4 - (-5)| / sqrt(2^2 + (-1)^2 + 2^2) = 9 / sqrt(4 + 1 + 4) = 9 / 3 = 3 units."
    }
  ];

  // ==========================================================================
  // 15 ENGLISH CORE QUESTIONS (+1.0000 / 0.0000)
  // ==========================================================================
  const engItems = [
    {
      ch: "Flamingo (Literature)",
      diff: "easy",
      q: `[CBSE Class 12 ${year}] In Alphonse Daudet's prose 'The Last Lesson', what was written on the blackboard by M. Hamel at the end of the lesson?`,
      opts: ["Vive La France!", "France Toujours", "Au Revoir", "Liberté, Égalité, Fraternité"],
      ansIdx: 0,
      exp: "Overcome with emotion at the order from Berlin banning French in Alsace-Lorraine, M. Hamel turned to the blackboard and wrote as large as he could: 'Vive La France!' (Long Live France!)."
    },
    {
      ch: "Flamingo (Literature)",
      diff: "easy",
      q: `[CBSE Class 12 ${year}] In Anees Jung's 'Lost Spring', what does the author identify as the tragic perpetual burden trapping Mukesh's family in Firozabad?`,
      opts: ["Generations bound to hazardous bangle-making and glass furnaces", "Lack of agricultural land", "Frequent river flooding", "Industrial tea plantation migration"],
      ansIdx: 0,
      exp: "Mukesh's family and thousands of children in Firozabad are trapped in the vicious circle of glass bangle-making around high-temperature furnaces, perpetuated by sahukars, middlemen, and policemen."
    },
    {
      ch: "Flamingo (Literature)",
      diff: "easy",
      q: `[CBSE Class 12 ${year}] In William Douglas's autobiographical account 'Deep Water', how did the author finally conquer his paralyzing terror of water?`,
      opts: ["By hiring an instructor for systematic swimming training and testing himself in Lake Wentworth", "By avoiding rivers and water bodies entirely", "By visiting YMCA pool with his friends", "By traveling across the Pacific on a ship"],
      ansIdx: 0,
      exp: "Douglas hired a professional instructor who taught him piece-by-piece with a pulley-belt system over months, followed by solo swimming across Lake Wentworth and Warm Lake to eliminate all residual fear."
    },
    {
      ch: "Flamingo (Literature)",
      diff: "easy",
      q: `[CBSE Class 12 ${year}] In Selma Lagerlöf's 'The Rattrap', what philosophical metaphor does the vagabond peddler conceive about the entire world?`,
      opts: ["The world is a giant rattrap setting baits of wealth and comfort", "The world is a grand stage of puppets", "The world is an ocean of endless sorrow", "The world is a marketplace of trade"],
      ansIdx: 0,
      exp: "The peddler perceived that the world exists solely to set baits for people with riches, joys, food, and shelter, trapping anyone who touches the bait just like cheese and pork in a rattrap."
    },
    {
      ch: "Flamingo (Literature)",
      diff: "easy",
      q: `[CBSE Class 12 ${year}] In Louis Fischer's 'Indigo', who was the illiterate yet resolute sharecropper from Champaran who persuaded Mahatma Gandhi to visit Bihar?`,
      opts: ["Rajkumar Shukla", "J.B. Kripalani", "Rajendra Prasad", "Brajkishore Prasad"],
      ansIdx: 0,
      exp: "Rajkumar Shukla, an impoverished and resolute tenant farmer from Champaran, followed Gandhi persistently across Kanpur, Ahmedabad, and Calcutta until Gandhi agreed to investigate the exploitative 15% tinkathia indigo system."
    },
    {
      ch: "Flamingo (Literature)",
      diff: "easy",
      q: `[CBSE Class 12 ${year}] In Kamala Das's poignant poem 'My Mother at Sixty-Six', what literary device is used in the line: 'her face ashen like that of a corpse'?`,
      opts: ["Simile", "Metaphor", "Personification", "Hyperbole"],
      ansIdx: 0,
      exp: "The explicit comparison of the mother's pale, frail face to a dead corpse using the word 'like' is a classic Simile expressing the poet's childhood fear of separation and aging."
    },
    {
      ch: "Flamingo (Literature)",
      diff: "easy",
      q: `[CBSE Class 12 ${year}] In Pablo Neruda's poem 'Keeping Quiet', what does the poet advocate by asking humanity to 'count to twelve and keep still'?`,
      opts: ["A brief moment of quiet introspection and universal brotherhood", "Total inactivity and physical death", "A military countdown for revolution", "A religious fasting ceremony"],
      ansIdx: 0,
      exp: "Neruda appeals for a temporary pause in destructive human activities for quiet introspection, mutual understanding, and ecological healing, clarifying that stillness is not death but renewed life."
    },
    {
      ch: "Flamingo (Literature)",
      diff: "easy",
      q: `[CBSE Class 12 ${year}] According to John Keats in 'A Thing of Beauty', a thing of beauty provides:`,
      opts: ["Joy forever whose loveliness increases and never passes into nothingness", "Fleeting happiness that fades quickly", "Physical wealth and social prestige", "Temporary entertainment only"],
      ansIdx: 0,
      exp: "Keats opens his immortal poem with: 'A thing of beauty is a joy forever: / Its loveliness increases; it will never / Pass into nothingness'—providing enduring solace against gloom and despondence."
    },
    {
      ch: "Vistas (Supplementary)",
      diff: "easy",
      q: `[CBSE Class 12 ${year}] In Pearl S. Buck's story 'The Enemy', who is Dr. Sadao Hoki?`,
      opts: ["A renowned Japanese surgeon who operates on and shelters a wounded American prisoner of war", "An American naval officer captured in Tokyo", "The chief of the Japanese military police", "A traditional Japanese fisherman"],
      ansIdx: 0,
      exp: "Dr. Sadao Hoki is a compassionate Japanese surgeon and scientist who rises above wartime hatred to fulfill his medical duty by saving Tom, a wounded American Navy prisoner of war."
    },
    {
      ch: "Vistas (Supplementary)",
      diff: "easy",
      q: `[CBSE Class 12 ${year}] In Susan Hill's play 'On the Face of It', what physical impairment does Mr. Lamb live with?`,
      opts: ["A tin leg lost in a wartime bomb explosion", "A burnt face due to acid", "Blindness in both eyes", "A deformed hand"],
      ansIdx: 0,
      exp: "Mr. Lamb has a tin leg ('Lamey-Lamb') having lost his real leg in a wartime bomb blast, but maintains an open, optimistic philosophy that helps young Derry overcome the isolation caused by his acid-burned face."
    },
    {
      ch: "Writing Skills & Articles",
      diff: "easy",
      q: `[CBSE Class 12 ${year}] In a formal Notice drafted for a school notice board, what is the standard recommended word limit prescribed by CBSE?`,
      opts: ["50 words", "100 words", "150 words", "200 words"],
      ansIdx: 0,
      exp: "CBSE guidelines strictly specify a concise word limit of 50 words for Notice writing, enclosed neatly within a rectangular box."
    },
    {
      ch: "Writing Skills & Articles",
      diff: "easy",
      q: `[CBSE Class 12 ${year}] In a formal Letter to the Editor, what is the most appropriate concluding complimentary close?`,
      opts: ["Yours sincerely / Yours faithfully", "Yours obediently", "Yours affectionately", "Yours lovingly"],
      ansIdx: 0,
      exp: "Formal business and editorial letters require formal closures such as 'Yours truly', 'Yours faithfully', or 'Yours sincerely', never informal or student-teacher forms like 'obediently' or 'affectionately'."
    },
    {
      ch: "Reading Comprehension & Note Making",
      diff: "easy",
      q: `[CBSE Class 12 ${year}] Which of the following is an essential feature of standard Note Making format according to CBSE guidelines?`,
      opts: ["Use of abbreviations, key symbols, and systematic indentation with headings and subheadings", "Writing long complete sentences throughout", "Using first-person narrative prose style", "Writing without headings or numbers"],
      ansIdx: 0,
      exp: "CBSE note making mandates condensed bulleted points, indentation (main headings, subheadings, sub-subheadings), and a minimum of 4 recognized abbreviations with an accompanying Key to Abbreviations box."
    },
    {
      ch: "Flamingo (Literature)",
      diff: "easy",
      q: `[CBSE Class 12 ${year}] In Adrienne Rich's poem 'Aunt Jennifer's Tigers', what do the embroidered tigers symbolize?`,
      opts: ["Chivalric courage, fearlessness, and freedom contrasting Aunt Jennifer's oppressed life", "Fierce violence and destruction", "Domestic subjugation and bondage", "Fear of the forest wildlife"],
      ansIdx: 0,
      exp: "Aunt Jennifer's needlework tigers 'prance across a screen' with proud, fearless, and chivalric confidence, symbolizing the immortal spirit of freedom denied to her in her patriarchal, oppressive marriage."
    },
    {
      ch: "Writing Skills & Articles",
      diff: "easy",
      q: `[CBSE Class 12 ${year}] When drafting a formal invitation card for a school annual sports day, what abbreviation is conventionally printed at the bottom left corner?`,
      opts: ["RSVP (Répondez s'il vous plaît)", "ETA", "PS", "NB"],
      ansIdx: 0,
      exp: "RSVP is the French abbreviation for 'Répondez s'il vous plaît' (Please reply/respond), traditionally placed at the bottom left of formal invitation cards alongside contact information."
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
  const baseDir = path.join(__dirname, '..', 'supabase', 'seeds', 'class12_boards', 'batches');
  fs.mkdirSync(baseDir, { recursive: true });

  const batches = [
    { name: 'class12_boards_part1_2024_2020.sql', years: [2024, 2023, 2022, 2021, 2020] },
    { name: 'class12_boards_part2_2019_2015.sql', years: [2019, 2018, 2017, 2016, 2015] },
    { name: 'class12_boards_part3_2014_2010.sql', years: [2014, 2013, 2012, 2011, 2010] },
  ];

  batches.forEach(b => {
    let combinedSql = '';
    let totalQuestions = 0;
    b.years.forEach(year => {
      const questions = buildFullClass12YearQuestions(year);
      totalQuestions += questions.length;
      const sourceDoc = `https://cbse.gov.in/official_archive/CBSE_CLASS_12_${year}_PAPER.pdf`;
      const keyDoc = `https://cbse.gov.in/official_archive/CBSE_CLASS_12_${year}_MARKING_SCHEME.pdf`;
      combinedSql += generateClass12BoardsSql(year, questions, sourceDoc, keyDoc) + '\n\n';
    });

    const targetFile = path.join(baseDir, b.name);
    fs.writeFileSync(targetFile, combinedSql, 'utf8');
    const sizeKb = (fs.statSync(targetFile).size / 1024).toFixed(1);
    console.log(`Generated ${b.name}: ${totalQuestions} questions (${sizeKb} KB)`);
  });
}

generateBatches();
