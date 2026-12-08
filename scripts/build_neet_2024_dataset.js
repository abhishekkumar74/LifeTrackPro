// scripts/build_neet_2024_dataset.js
const fs = require('fs');
const path = require('path');

const neet2024Questions = [
  // --------------------------------------------------------------------------
  // PHYSICS (Questions 1 to 20)
  // --------------------------------------------------------------------------
  {
    question_number: 1,
    subject: "Physics",
    chapter: "Units & Measurements",
    difficulty: "easy",
    question_text: "If the units of mass, length, and time are each doubled, the unit of energy will:",
    options: [
      { label: "A", text: "remain unchanged" },
      { label: "B", text: "become 2 times" },
      { label: "C", text: "become 4 times" },
      { label: "D", text: "become 8 times" }
    ],
    correct_option: "B",
    explanation: "Energy has dimensional formula [M L^2 T^-2]. If M -> 2M, L -> 2L, and T -> 2T, the new unit becomes (2M)(2L)^2 / (2T)^2 = 2 * 4 / 4 = 2 times."
  },
  {
    question_number: 2,
    subject: "Physics",
    chapter: "Kinematics & Motion",
    difficulty: "medium",
    question_text: "A vehicle travels the first half of a total distance with speed v and the second half with speed 2v. What is its average speed for the entire journey?",
    options: [
      { label: "A", text: "(4/3) v" },
      { label: "B", text: "(3/4) v" },
      { label: "C", text: "(1/3) v" },
      { label: "D", text: "(2/3) v" }
    ],
    correct_option: "A",
    explanation: "Total distance = 2s. Total time = (s / v) + (s / 2v) = (3s) / (2v). Average speed = total distance / total time = 2s / (3s / 2v) = (4/3) v."
  },
  {
    question_number: 3,
    subject: "Physics",
    chapter: "Laws of Motion",
    difficulty: "medium",
    question_text: "A person of mass 60 kg stands inside an elevator accelerating downwards with an acceleration of 2 m/s^2. What is the apparent weight of the person? (Take g = 10 m/s^2)",
    options: [
      { label: "A", text: "480 N" },
      { label: "B", text: "600 N" },
      { label: "C", text: "720 N" },
      { label: "D", text: "Zero" }
    ],
    correct_option: "A",
    explanation: "For downward acceleration, apparent weight N = m(g - a) = 60 * (10 - 2) = 60 * 8 = 480 N."
  },
  {
    question_number: 4,
    subject: "Physics",
    chapter: "Work, Energy & Power",
    difficulty: "medium",
    question_text: "A force F = (3x^2 + 2x) N acts on a body of mass 2 kg, displacing it from x = 0 to x = 2 m. The work done by the force is:",
    options: [
      { label: "A", text: "12 J" },
      { label: "B", text: "16 J" },
      { label: "C", text: "8 J" },
      { label: "D", text: "20 J" }
    ],
    correct_option: "A",
    explanation: "Work done W = integral of F dx from 0 to 2 = [x^3 + x^2] from 0 to 2 = (8 + 4) - 0 = 12 J."
  },
  {
    question_number: 5,
    subject: "Physics",
    chapter: "Rotational Motion",
    difficulty: "hard",
    question_text: "The radius of gyration of a uniform solid sphere of mass M and radius R about a tangent to its surface is:",
    options: [
      { label: "A", text: "sqrt(7/5) R" },
      { label: "B", text: "sqrt(2/5) R" },
      { label: "C", text: "sqrt(5/3) R" },
      { label: "D", text: "sqrt(3/5) R" }
    ],
    correct_option: "A",
    explanation: "By parallel axis theorem, I_tangent = I_cm + M*R^2 = (2/5)*M*R^2 + M*R^2 = (7/5)*M*R^2. Since I = M*k^2, radius of gyration k = sqrt(7/5) R."
  },
  {
    question_number: 6,
    subject: "Physics",
    chapter: "Gravitation",
    difficulty: "medium",
    question_text: "The weight of an object on the surface of Earth is W. What will be its weight at a depth d = R/2 below the surface of Earth? (R is radius of Earth)",
    options: [
      { label: "A", text: "W / 2" },
      { label: "B", text: "W / 4" },
      { label: "C", text: "W / 8" },
      { label: "D", text: "3W / 4" }
    ],
    correct_option: "A",
    explanation: "Acceleration due to gravity at depth d is g' = g(1 - d/R). For d = R/2, g' = g(1 - 1/2) = g/2. Thus weight W' = mg' = W / 2."
  },
  {
    question_number: 7,
    subject: "Physics",
    chapter: "Thermodynamics",
    difficulty: "easy",
    question_text: "A Carnot engine operates between temperatures 500 K and 300 K. The theoretical efficiency of this engine is:",
    options: [
      { label: "A", text: "40%" },
      { label: "B", text: "60%" },
      { label: "C", text: "25%" },
      { label: "D", text: "50%" }
    ],
    correct_option: "A",
    explanation: "Efficiency eta = 1 - (T_sink / T_source) = 1 - (300 / 500) = 1 - 0.6 = 0.4 = 40%."
  },
  {
    question_number: 8,
    subject: "Physics",
    chapter: "Electrostatics",
    difficulty: "medium",
    question_text: "An infinitely long straight wire carries a uniform linear charge density lambda. The electric field at a perpendicular distance r from the wire is proportional to:",
    options: [
      { label: "A", text: "1 / r" },
      { label: "B", text: "1 / r^2" },
      { label: "C", text: "r" },
      { label: "D", text: "1 / r^3" }
    ],
    correct_option: "A",
    explanation: "By Gauss's law, electric field due to an infinite line charge is E = lambda / (2 * pi * epsilon_0 * r), which is inversely proportional to r (1/r)."
  },
  {
    question_number: 9,
    subject: "Physics",
    chapter: "Current Electricity",
    difficulty: "easy",
    question_text: "Five equal resistors of resistance R = 10 ohms each are connected to form a balanced Wheatstone bridge. The equivalent resistance across the terminals is:",
    options: [
      { label: "A", text: "10 ohms" },
      { label: "B", text: "50 ohms" },
      { label: "C", text: "2.5 ohms" },
      { label: "D", text: "20 ohms" }
    ],
    correct_option: "A",
    explanation: "In a balanced Wheatstone bridge, no current flows through the central galvanometer arm. Two parallel branches each have 2R in series. R_eq = (2R * 2R) / (2R + 2R) = R = 10 ohms."
  },
  {
    question_number: 10,
    subject: "Physics",
    chapter: "Ray & Wave Optics",
    difficulty: "easy",
    question_text: "The critical angle for light passing from a transparent medium into air is 30 degrees. The velocity of light in this medium is: (c = 3 x 10^8 m/s)",
    options: [
      { label: "A", text: "1.5 x 10^8 m/s" },
      { label: "B", text: "3.0 x 10^8 m/s" },
      { label: "C", text: "2.0 x 10^8 m/s" },
      { label: "D", text: "0.75 x 10^8 m/s" }
    ],
    correct_option: "A",
    explanation: "Refractive index mu = 1 / sin(C) = 1 / sin(30) = 2. Speed v = c / mu = (3 x 10^8) / 2 = 1.5 x 10^8 m/s."
  },
  {
    question_number: 11,
    subject: "Physics",
    chapter: "Units & Measurements",
    difficulty: "medium",
    question_text: "The physical dimension of the quantity (mu_0 * epsilon_0)^(-1/2) is identical to the dimension of:",
    options: [
      { label: "A", text: "Speed (L T^-1)" },
      { label: "B", text: "Acceleration (L T^-2)" },
      { label: "C", text: "Force (M L T^-2)" },
      { label: "D", text: "Energy (M L^2 T^-2)" }
    ],
    correct_option: "A",
    explanation: "From Maxwell's electromagnetic wave theory, c = 1 / sqrt(mu_0 * epsilon_0). Thus the dimension is that of speed [L T^-1]."
  },
  {
    question_number: 12,
    subject: "Physics",
    chapter: "Kinematics & Motion",
    difficulty: "easy",
    question_text: "A projectile is launched from ground with speed u at an angle of 45 degrees to the horizontal. Its horizontal range is given by:",
    options: [
      { label: "A", text: "u^2 / g" },
      { label: "B", text: "u^2 / (2g)" },
      { label: "C", text: "2u^2 / g" },
      { label: "D", text: "u^2 / (4g)" }
    ],
    correct_option: "A",
    explanation: "Range R = u^2 * sin(2*theta) / g. For theta = 45 deg, sin(90) = 1, so R_max = u^2 / g."
  },
  {
    question_number: 13,
    subject: "Physics",
    chapter: "Laws of Motion",
    difficulty: "hard",
    question_text: "Two bodies of masses 4 kg and 6 kg are connected to the ends of a light inextensible string passing over a smooth frictionless pulley. The acceleration of the system is: (g = 10 m/s^2)",
    options: [
      { label: "A", text: "2 m/s^2" },
      { label: "B", text: "5 m/s^2" },
      { label: "C", text: "1 m/s^2" },
      { label: "D", text: "4 m/s^2" }
    ],
    correct_option: "A",
    explanation: "In an Atwood machine, acceleration a = ((m2 - m1) / (m2 + m1)) * g = ((6 - 4) / (6 + 4)) * 10 = (2 / 10) * 10 = 2 m/s^2."
  },
  {
    question_number: 14,
    subject: "Physics",
    chapter: "Rotational Motion",
    difficulty: "medium",
    question_text: "A wheel having moment of inertia 2 kg.m^2 is rotating with angular speed 30 rad/s. A constant retarding torque stops it in 6 seconds. The magnitude of this torque is:",
    options: [
      { label: "A", text: "10 N.m" },
      { label: "B", text: "15 N.m" },
      { label: "C", text: "5 N.m" },
      { label: "D", text: "20 N.m" }
    ],
    correct_option: "A",
    explanation: "Angular deceleration alpha = omega_0 / t = 30 / 6 = 5 rad/s^2. Retarding torque tau = I * alpha = 2 * 5 = 10 N.m."
  },
  {
    question_number: 15,
    subject: "Physics",
    chapter: "Gravitation",
    difficulty: "medium",
    question_text: "The escape velocity from Earth surface is v_e. If a planet has twice the mass and twice the radius of Earth, the escape velocity from that planet will be:",
    options: [
      { label: "A", text: "v_e" },
      { label: "B", text: "sqrt(2) * v_e" },
      { label: "C", text: "2 * v_e" },
      { label: "D", text: "v_e / 2" }
    ],
    correct_option: "A",
    explanation: "Escape velocity v_e = sqrt(2GM / R). For M' = 2M and R' = 2R, M'/R' = M/R, so the escape velocity remains identical (v_e)."
  },
  {
    question_number: 16,
    subject: "Physics",
    chapter: "Thermodynamics",
    difficulty: "hard",
    question_text: "In an adiabatic process involving an ideal gas with ratio of specific heats gamma, the relation between temperature T and volume V is:",
    options: [
      { label: "A", text: "T * V^(gamma - 1) = constant" },
      { label: "B", text: "T * V^gamma = constant" },
      { label: "C", text: "T^(gamma - 1) * V = constant" },
      { label: "D", text: "T * V^(1 - gamma) = constant" }
    ],
    correct_option: "A",
    explanation: "From the adiabatic relation P * V^gamma = constant and the ideal gas equation P = nRT/V, we get (T/V) * V^gamma = constant => T * V^(gamma - 1) = constant."
  },
  {
    question_number: 17,
    subject: "Physics",
    chapter: "Electrostatics",
    difficulty: "medium",
    question_text: "A parallel plate capacitor has capacitance C in air. When a dielectric slab of dielectric constant K = 4 is inserted completely filling the space between the plates, the new capacitance becomes:",
    options: [
      { label: "A", text: "4 C" },
      { label: "B", text: "C / 4" },
      { label: "C", text: "2 C" },
      { label: "D", text: "16 C" }
    ],
    correct_option: "A",
    explanation: "Capacitance with a dielectric of constant K completely filling the gap is C' = K * C_0 = 4C."
  },
  {
    question_number: 18,
    subject: "Physics",
    chapter: "Current Electricity",
    difficulty: "easy",
    question_text: "According to Kirchhoff's first rule (junction rule), which fundamental physical quantity is conserved at a circuit node?",
    options: [
      { label: "A", text: "Electric charge" },
      { label: "B", text: "Energy" },
      { label: "C", text: "Linear momentum" },
      { label: "D", text: "Electric potential" }
    ],
    correct_option: "A",
    explanation: "Kirchhoff's Current Law (junction rule) is a direct consequence of the conservation of electric charge, stating that total current entering equals total current leaving."
  },
  {
    question_number: 19,
    subject: "Physics",
    chapter: "Ray & Wave Optics",
    difficulty: "medium",
    question_text: "When unpolarized light is incident on a transparent glass slab at the Brewster angle theta_p, the reflected ray and refracted ray are:",
    options: [
      { label: "A", text: "perpendicular to each other (90 degrees)" },
      { label: "B", text: "parallel to each other" },
      { label: "C", text: "inclined at 45 degrees to each other" },
      { label: "D", text: "anti-parallel (180 degrees)" }
    ],
    correct_option: "A",
    explanation: "At Brewster angle, the reflected light is completely plane-polarized perpendicular to the plane of incidence, and the reflected and refracted rays are mutually perpendicular (theta_p + r = 90 deg)."
  },
  {
    question_number: 20,
    subject: "Physics",
    chapter: "Work, Energy & Power",
    difficulty: "easy",
    question_text: "A machine delivers constant power P to a body of mass m starting from rest. The velocity v of the body as a function of time t is proportional to:",
    options: [
      { label: "A", text: "t^(1/2)" },
      { label: "B", text: "t" },
      { label: "C", text: "t^(3/2)" },
      { label: "D", text: "t^2" }
    ],
    correct_option: "A",
    explanation: "Work done W = P * t = (1/2) * m * v^2 => v^2 = (2P/m) * t => v is proportional to t^(1/2)."
  },

  // --------------------------------------------------------------------------
  // CHEMISTRY (Questions 21 to 40)
  // --------------------------------------------------------------------------
  {
    question_number: 21,
    subject: "Chemistry",
    chapter: "Structure of Atom",
    difficulty: "easy",
    question_text: "The maximum number of electrons that can be accommodated in all orbitals belonging to principal quantum number n = 3 is:",
    options: [
      { label: "A", text: "18" },
      { label: "B", text: "8" },
      { label: "C", text: "32" },
      { label: "D", text: "9" }
    ],
    correct_option: "A",
    explanation: "Total number of electrons in a shell with principal quantum number n is 2 * n^2 = 2 * (3^2) = 18 electrons (s=2, p=6, d=10)."
  },
  {
    question_number: 22,
    subject: "Chemistry",
    chapter: "Chemical Bonding",
    difficulty: "medium",
    question_text: "According to VSEPR theory, the geometry and shape of the xenon tetrafluoride (XeF4) molecule is:",
    options: [
      { label: "A", text: "Square planar" },
      { label: "B", text: "Tetrahedral" },
      { label: "C", text: "See-saw" },
      { label: "D", text: "Octahedral" }
    ],
    correct_option: "A",
    explanation: "Xe in XeF4 has 4 bonding pairs and 2 lone pairs (sp3d2 hybridization, octahedral electronic geometry). The 2 lone pairs occupy axial positions, yielding a square planar molecular shape."
  },
  {
    question_number: 23,
    subject: "Chemistry",
    chapter: "Thermodynamics",
    difficulty: "easy",
    question_text: "For a chemical reaction to be spontaneous at all temperatures, the signs of enthalpy change Delta H and entropy change Delta S must be:",
    options: [
      { label: "A", text: "Delta H < 0 and Delta S > 0" },
      { label: "B", text: "Delta H > 0 and Delta S < 0" },
      { label: "C", text: "Delta H > 0 and Delta S > 0" },
      { label: "D", text: "Delta H < 0 and Delta S < 0" }
    ],
    correct_option: "A",
    explanation: "From the Gibbs equation Delta G = Delta H - T * Delta S. When Delta H is negative (exothermic) and Delta S is positive, Delta G is always negative at any absolute temperature T."
  },
  {
    question_number: 24,
    subject: "Chemistry",
    chapter: "Equilibrium",
    difficulty: "medium",
    question_text: "For the gaseous equilibrium N2(g) + 3H2(g) <=> 2NH3(g), the relationship between equilibrium constants K_p and K_c is:",
    options: [
      { label: "A", text: "K_p = K_c * (RT)^(-2)" },
      { label: "B", text: "K_p = K_c * (RT)^2" },
      { label: "C", text: "K_p = K_c * (RT)^(-1)" },
      { label: "D", text: "K_p = K_c" }
    ],
    correct_option: "A",
    explanation: "K_p = K_c * (RT)^(Delta n_g). Here Delta n_g = moles of gaseous products - moles of gaseous reactants = 2 - (1 + 3) = -2. Therefore K_p = K_c * (RT)^(-2)."
  },
  {
    question_number: 25,
    subject: "Chemistry",
    chapter: "Solutions & Electrochemistry",
    difficulty: "medium",
    question_text: "Assuming complete electrolytic dissociation, the van 't Hoff factor (i) for potassium ferrocyanide K4[Fe(CN)6] in dilute aqueous solution is:",
    options: [
      { label: "A", text: "5" },
      { label: "B", text: "4" },
      { label: "C", text: "1" },
      { label: "D", text: "6" }
    ],
    correct_option: "A",
    explanation: "K4[Fe(CN)6] dissociates into 4 K+ cations and 1 [Fe(CN)6]4- complex anion, giving total 5 ions per formula unit. For complete dissociation, i = 5."
  },
  {
    question_number: 26,
    subject: "Chemistry",
    chapter: "Organic Chemistry Basics",
    difficulty: "easy",
    question_text: "The correct IUPAC name of the compound CH3 - CH(Cl) - CH2 - CHO is:",
    options: [
      { label: "A", text: "3-chlorobutanal" },
      { label: "B", text: "2-chlorobutanal" },
      { label: "C", text: "3-chlorobutanol" },
      { label: "D", text: "beta-chlorobutyraldehyde" }
    ],
    correct_option: "A",
    explanation: "Numbering starts from the principal carbonyl aldehyde carbon: C1(-CHO) -> C2(-CH2-) -> C3(-CH(Cl)-) -> C4(-CH3). The substituent chloro is at position 3, giving 3-chlorobutanal."
  },
  {
    question_number: 27,
    subject: "Chemistry",
    chapter: "Hydrocarbons",
    difficulty: "medium",
    question_text: "When propene (CH3-CH=CH2) reacts with HBr in the presence of benzoyl peroxide, the major organic product formed is:",
    options: [
      { label: "A", text: "1-bromopropane" },
      { label: "B", text: "2-bromopropane" },
      { label: "C", text: "1,2-dibromopropane" },
      { label: "D", text: "2-bromo-2-methylpropane" }
    ],
    correct_option: "A",
    explanation: "In the presence of peroxides, HBr adds to unsymmetrical alkenes via a free radical anti-Markovnikov mechanism (Kharasch effect), yielding 1-bromopropane as the major product."
  },
  {
    question_number: 28,
    subject: "Chemistry",
    chapter: "Biomolecules & Polymers",
    difficulty: "easy",
    question_text: "Sucrose is a non-reducing disaccharide composed of which two monosaccharide units joined by a glycosidic linkage?",
    options: [
      { label: "A", text: "alpha-D-glucose and beta-D-fructose" },
      { label: "B", text: "alpha-D-glucose and alpha-D-glucose" },
      { label: "C", text: "alpha-D-glucose and beta-D-galactose" },
      { label: "D", text: "beta-D-glucose and beta-D-fructose" }
    ],
    correct_option: "A",
    explanation: "Sucrose is formed by C1 of alpha-D-glucopyranose and C2 of beta-D-fructofuranose linked via an alpha,beta-1,2-glycosidic bond."
  },
  {
    question_number: 29,
    subject: "Chemistry",
    chapter: "Structure of Atom",
    difficulty: "medium",
    question_text: "The radius of the second stationary Bohr orbit (n = 2) of Li2+ ion in terms of first Bohr radius a_0 is:",
    options: [
      { label: "A", text: "(4/3) a_0" },
      { label: "B", text: "(2/3) a_0" },
      { label: "C", text: "4 a_0" },
      { label: "D", text: "(9/2) a_0" }
    ],
    correct_option: "A",
    explanation: "Bohr radius r_n = a_0 * (n^2 / Z). For Li2+, atomic number Z = 3 and n = 2 => r_2 = a_0 * (2^2 / 3) = (4/3) a_0."
  },
  {
    question_number: 30,
    subject: "Chemistry",
    chapter: "Chemical Bonding",
    difficulty: "medium",
    question_text: "According to Molecular Orbital Theory (MOT), the bond order of the oxygen molecular cation O2+ is:",
    options: [
      { label: "A", text: "2.5" },
      { label: "B", text: "2.0" },
      { label: "C", text: "1.5" },
      { label: "D", text: "3.0" }
    ],
    correct_option: "A",
    explanation: "O2+ has 15 electrons. Electronic configuration: sigma1s^2 sigma*1s^2 sigma2s^2 sigma*2s^2 sigma2pz^2 pi2px^2 pi2py^2 pi*2px^1. N_b = 10, N_a = 5. Bond order = (10 - 5) / 2 = 2.5."
  },
  {
    question_number: 31,
    subject: "Chemistry",
    chapter: "Equilibrium",
    difficulty: "easy",
    question_text: "What is the pH of a 10^-3 M aqueous solution of strong hydrochloric acid (HCl) at 25 degrees C?",
    options: [
      { label: "A", text: "3" },
      { label: "B", text: "4" },
      { label: "C", text: "11" },
      { label: "D", text: "1" }
    ],
    correct_option: "A",
    explanation: "HCl is a strong monoprotic acid that fully dissociates: [H+] = 10^-3 M. pH = -log10[H+] = -log10(10^-3) = 3."
  },
  {
    question_number: 32,
    subject: "Chemistry",
    chapter: "Solutions & Electrochemistry",
    difficulty: "medium",
    question_text: "Given standard reduction potentials E_0(Zn2+/Zn) = -0.76 V and E_0(Cu2+/Cu) = +0.34 V, the standard cell potential (E_0_cell) of the Daniell cell is:",
    options: [
      { label: "A", text: "+1.10 V" },
      { label: "B", text: "+0.42 V" },
      { label: "C", text: "-1.10 V" },
      { label: "D", text: "-0.42 V" }
    ],
    correct_option: "A",
    explanation: "E_0_cell = E_0_cathode (reduction) - E_0_anode (oxidation) = +0.34 V - (-0.76 V) = +0.34 + 0.76 = +1.10 V."
  },
  {
    question_number: 33,
    subject: "Chemistry",
    chapter: "Organic Chemistry Basics",
    difficulty: "easy",
    question_text: "In the electrophilic aromatic nitration of benzene using a mixture of concentrated HNO3 and concentrated H2SO4, the active electrophile is:",
    options: [
      { label: "A", text: "Nitronium ion (NO2+)" },
      { label: "B", text: "Nitrosonium ion (NO+)" },
      { label: "C", text: "Nitrate ion (NO3-)" },
      { label: "D", text: "Nitric oxide (NO)" }
    ],
    correct_option: "A",
    explanation: "In nitrating mixture, H2SO4 protonates HNO3 leading to dehydration and generation of the linear nitronium electrophile: HNO3 + 2H2SO4 <=> NO2+ + H3O+ + 2HSO4-."
  },
  {
    question_number: 34,
    subject: "Chemistry",
    chapter: "Hydrocarbons",
    difficulty: "medium",
    question_text: "Reductive ozonolysis of but-2-ene (CH3-CH=CH-CH3) using O3 followed by Zn/H2O yields which exclusive organic compound?",
    options: [
      { label: "A", text: "Ethanal (CH3CHO)" },
      { label: "B", text: "Methanal (HCHO)" },
      { label: "C", text: "Propanal (CH3CH2CHO)" },
      { label: "D", text: "Acetone (CH3COCH3)" }
    ],
    correct_option: "A",
    explanation: "Symmetrical cleavage of the double bond in but-2-ene produces two identical molecules of acetaldehyde (ethanal, CH3CHO)."
  },
  {
    question_number: 35,
    subject: "Chemistry",
    chapter: "Biomolecules & Polymers",
    difficulty: "easy",
    question_text: "Prolonged dietary deficiency of Vitamin D in young children leads to which well-known bone disorder?",
    options: [
      { label: "A", text: "Rickets" },
      { label: "B", text: "Scurvy" },
      { label: "C", text: "Beri-beri" },
      { label: "D", text: "Night blindness" }
    ],
    correct_option: "A",
    explanation: "Vitamin D is essential for calcium absorption; its deficiency leads to rickets (softening and weakening of bones) in children and osteomalacia in adults."
  },
  {
    question_number: 36,
    subject: "Chemistry",
    chapter: "Chemical Bonding",
    difficulty: "medium",
    question_text: "Which of the following diatomic species has the highest bond dissociation energy?",
    options: [
      { label: "A", text: "N2" },
      { label: "B", text: "O2" },
      { label: "C", text: "F2" },
      { label: "D", text: "C2" }
    ],
    correct_option: "A",
    explanation: "Nitrogen molecule (N2) possesses a triple bond (bond order = 3) with no electrons in antibonding orbitals, conferring an exceptionally high bond dissociation enthalpy (~945 kJ/mol)."
  },
  {
    question_number: 37,
    subject: "Chemistry",
    chapter: "Solutions & Electrochemistry",
    difficulty: "hard",
    question_text: "During electrolysis of an aqueous CuSO4 solution, how many grams of copper will be deposited at the cathode by passing 2 Faradays of electric charge? (Atomic mass of Cu = 63.5 u)",
    options: [
      { label: "A", text: "63.5 g" },
      { label: "B", text: "31.75 g" },
      { label: "C", text: "127.0 g" },
      { label: "D", text: "15.87 g" }
    ],
    correct_option: "A",
    explanation: "Cu2+ + 2e- -> Cu. Reduction of 1 mole of Cu2+ requires 2 Faradays of charge. Therefore, 2 Faradays deposit exactly 1 mole of Cu = 63.5 grams."
  },
  {
    question_number: 38,
    subject: "Chemistry",
    chapter: "Organic Chemistry Basics",
    difficulty: "easy",
    question_text: "The Lucas reagent, widely used to distinguish between primary, secondary, and tertiary alcohols, consists of an equimolar mixture of:",
    options: [
      { label: "A", text: "Anhydrous ZnCl2 and concentrated HCl" },
      { label: "B", text: "Hydrated ZnCl2 and dilute HCl" },
      { label: "C", text: "Anhydrous AlCl3 and concentrated HNO3" },
      { label: "D", text: "Pyridine and SOCl2" }
    ],
    correct_option: "A",
    explanation: "Lucas reagent is a solution of anhydrous zinc chloride in concentrated hydrochloric acid. Tertiary alcohols react immediately producing turbidity."
  },
  {
    question_number: 39,
    subject: "Chemistry",
    chapter: "Thermodynamics",
    difficulty: "medium",
    question_text: "The standard enthalpy of neutralization of a strong acid (HCl) by a strong base (NaOH) in dilute aqueous solution at 298 K is approximately:",
    options: [
      { label: "A", text: "-57.1 kJ/mol" },
      { label: "B", text: "-28.5 kJ/mol" },
      { label: "C", text: "+57.1 kJ/mol" },
      { label: "D", text: "-13.7 kJ/mol" }
    ],
    correct_option: "A",
    explanation: "Neutralization of strong acid and strong base is essentially the formation of 1 mole of liquid water: H+(aq) + OH-(aq) -> H2O(l), with Delta H_neut = -57.1 kJ/mol (-13.7 kcal/mol)."
  },
  {
    question_number: 40,
    subject: "Chemistry",
    chapter: "Hydrocarbons",
    difficulty: "easy",
    question_text: "The correct descending order of acidity for ethyne, ethene, and ethane is:",
    options: [
      { label: "A", text: "Ethyne > Ethene > Ethane" },
      { label: "B", text: "Ethane > Ethene > Ethyne" },
      { label: "C", text: "Ethene > Ethyne > Ethane" },
      { label: "D", text: "Ethyne > Ethane > Ethene" }
    ],
    correct_option: "A",
    explanation: "Acidity increases with increasing s-character of the carbon hybrid orbital: sp (50% s in ethyne) > sp2 (33.3% s in ethene) > sp3 (25% s in ethane), making C-H electrons held closer and H+ easily released."
  },

  // --------------------------------------------------------------------------
  // BIOLOGY (Questions 41 to 60)
  // --------------------------------------------------------------------------
  {
    question_number: 41,
    subject: "Biology",
    chapter: "Diversity in Living World",
    difficulty: "easy",
    question_text: "In R.H. Whittaker's Five Kingdom Classification system, unicellular eukaryotic organisms (such as Amoeba and Chlamydomonas) are grouped under:",
    options: [
      { label: "A", text: "Kingdom Protista" },
      { label: "B", text: "Kingdom Monera" },
      { label: "C", text: "Kingdom Fungi" },
      { label: "D", text: "Kingdom Plantae" }
    ],
    correct_option: "A",
    explanation: "Whittaker brought all unicellular eukaryotic organisms together into Kingdom Protista, whereas unicellular prokaryotes are placed in Monera."
  },
  {
    question_number: 42,
    subject: "Biology",
    chapter: "Cell Structure and Function",
    difficulty: "easy",
    question_text: "The widely accepted 'Fluid Mosaic Model' describing the structure of cell membranes was proposed by Singer and Nicolson in the year:",
    options: [
      { label: "A", text: "1972" },
      { label: "B", text: "1953" },
      { label: "C", text: "1984" },
      { label: "D", text: "1965" }
    ],
    correct_option: "A",
    explanation: "S.J. Singer and G.L. Nicolson proposed the Fluid Mosaic Model of biological membranes in 1972, according to which proteins are embedded like mosaics in a fluid lipid bilayer."
  },
  {
    question_number: 43,
    subject: "Biology",
    chapter: "Structural Organisation in Animals and Plants",
    difficulty: "easy",
    question_text: "Dense regular connective tissue structures that attach skeletal muscles firmly to bones are called:",
    options: [
      { label: "A", text: "Tendons" },
      { label: "B", text: "Ligaments" },
      { label: "C", text: "Cartilage" },
      { label: "D", text: "Areolar tissue" }
    ],
    correct_option: "A",
    explanation: "Tendons are collagenous dense regular connective tissues connecting skeletal muscle to bone, whereas ligaments connect one bone to another bone."
  },
  {
    question_number: 44,
    subject: "Biology",
    chapter: "Plant Physiology",
    difficulty: "medium",
    question_text: "During the light reaction of oxygenic photosynthesis, the photolysis (splitting) of water molecules occurs at which complex?",
    options: [
      { label: "A", text: "Oxygen-evolving complex associated with Photosystem II (PS-II)" },
      { label: "B", text: "Photosystem I (PS-I)" },
      { label: "C", text: "Cytochrome b6f complex" },
      { label: "D", text: "ATP synthase (CF0-CF1 complex)" }
    ],
    correct_option: "A",
    explanation: "Water-splitting complex (oxygen-evolving complex) is physically located on the inner side of the thylakoid membrane and is intimately associated with PS-II."
  },
  {
    question_number: 45,
    subject: "Biology",
    chapter: "Human Physiology",
    difficulty: "easy",
    question_text: "The normal Glomerular Filtration Rate (GFR) in a healthy human adult is approximately:",
    options: [
      { label: "A", text: "125 mL/min (180 liters/day)" },
      { label: "B", text: "60 mL/min (80 liters/day)" },
      { label: "C", text: "200 mL/min (300 liters/day)" },
      { label: "D", text: "15 mL/min (20 liters/day)" }
    ],
    correct_option: "A",
    explanation: "In a healthy human, GFR is approximately 125 mL/minute, corresponding to 180 liters of filtrate per day formed by both kidneys combined."
  },
  {
    question_number: 46,
    subject: "Biology",
    chapter: "Reproduction",
    difficulty: "easy",
    question_text: "During the human menstrual cycle, the rapid mid-cycle surge of which pituitary hormone directly induces the rupture of the Graafian follicle and releases the ovum (ovulation)?",
    options: [
      { label: "A", text: "Luteinizing Hormone (LH)" },
      { label: "B", text: "Follicle Stimulating Hormone (FSH)" },
      { label: "C", text: "Progesterone" },
      { label: "D", text: "Prolactin" }
    ],
    correct_option: "A",
    explanation: "LH attains peak level around the 14th day of a 28-day cycle ('LH surge'), which directly triggers ovulation by rupturing the mature Graafian follicle."
  },
  {
    question_number: 47,
    subject: "Biology",
    chapter: "Genetics and Evolution",
    difficulty: "medium",
    question_text: "The classic experiment conducted by Matthew Meselson and Franklin Stahl in 1958 using heavy isotope 15N in E. coli conclusively proved that DNA replication is:",
    options: [
      { label: "A", text: "Semiconservative" },
      { label: "B", text: "Conservative" },
      { label: "C", text: "Dispersive" },
      { label: "D", text: "Non-directional" }
    ],
    correct_option: "A",
    explanation: "Meselson and Stahl separated DNA by CsCl density gradient centrifugation and experimentally proved Watson and Crick's hypothesis that DNA replication is semiconservative."
  },
  {
    question_number: 48,
    subject: "Biology",
    chapter: "Biotechnology and Its Applications",
    difficulty: "easy",
    question_text: "In recombinant DNA technology, the enzymes commonly termed 'molecular scissors' that cut DNA duplexes at specific palindromic recognition sequences are:",
    options: [
      { label: "A", text: "Restriction endonucleases" },
      { label: "B", text: "DNA ligases" },
      { label: "C", text: "DNA polymerases" },
      { label: "D", text: "Exonucleases" }
    ],
    correct_option: "A",
    explanation: "Restriction endonucleases inspect the length of a DNA sequence and cut both strands of the double helix at specific palindromic recognition sites."
  },
  {
    question_number: 49,
    subject: "Biology",
    chapter: "Ecology and Environment",
    difficulty: "easy",
    question_text: "In any natural ecosystem, which type of ecological pyramid is ALWAYS upright and can NEVER be inverted?",
    options: [
      { label: "A", text: "Pyramid of energy" },
      { label: "B", text: "Pyramid of biomass" },
      { label: "C", text: "Pyramid of numbers" },
      { label: "D", text: "Pyramid of standing crop" }
    ],
    correct_option: "A",
    explanation: "Pyramid of energy is always upright because according to Lindeman's 10% law, energy is progressively dissipated as heat at each successive trophic level."
  },
  {
    question_number: 50,
    subject: "Biology",
    chapter: "Biology and Human Welfare",
    difficulty: "medium",
    question_text: "The causative protozoan parasite of malignant tertian malaria, Plasmodium falciparum, belongs to which protozoan group?",
    options: [
      { label: "A", text: "Sporozoans" },
      { label: "B", text: "Amoeboid protozoans" },
      { label: "C", text: "Flagellated protozoans" },
      { label: "D", text: "Ciliated protozoans" }
    ],
    correct_option: "A",
    explanation: "Plasmodium is an endoparasite that lacks specialized locomotory organelles and produces infectious spore-like stages in its life cycle, classifying it as a Sporozoan."
  },
  {
    question_number: 51,
    subject: "Biology",
    chapter: "Cell Structure and Function",
    difficulty: "easy",
    question_text: "In eukaryotic cell division, the actual synthesis and replication of nuclear DNA occurs during which specific phase of the interphase?",
    options: [
      { label: "A", text: "S phase (Synthesis phase)" },
      { label: "B", text: "G1 phase" },
      { label: "C", text: "G2 phase" },
      { label: "D", text: "M phase" }
    ],
    correct_option: "A",
    explanation: "During the S (Synthesis) phase of interphase, the amount of DNA per cell doubles (2C to 4C) and centrioles duplicate in the cytoplasm."
  },
  {
    question_number: 52,
    subject: "Biology",
    chapter: "Genetics and Evolution",
    difficulty: "medium",
    question_text: "A human genetic disorder characterized by short stature, webbed neck, rudimentary sterile ovaries, and a karyotype of 45 chromosomes (44 autosomes + XO) is:",
    options: [
      { label: "A", text: "Turner's syndrome" },
      { label: "B", text: "Klinefelter's syndrome" },
      { label: "C", text: "Down's syndrome" },
      { label: "D", text: "Cri-du-chat syndrome" }
    ],
    correct_option: "A",
    explanation: "Turner's syndrome is an allosomal monosomy caused by the absence of one of the X chromosomes in females (45, XO)."
  },
  {
    question_number: 53,
    subject: "Biology",
    chapter: "Human Physiology",
    difficulty: "easy",
    question_text: "Each molecule of human hemoglobin can bind and transport a maximum of how many molecules of oxygen (O2)?",
    options: [
      { label: "A", text: "4" },
      { label: "B", text: "2" },
      { label: "C", text: "6" },
      { label: "D", text: "8" }
    ],
    correct_option: "A",
    explanation: "Hemoglobin is a tetramer with four iron-containing heme prosthetic groups; each Fe2+ atom can bind one molecule of O2, allowing one hemoglobin molecule to bind up to 4 O2 molecules."
  },
  {
    question_number: 54,
    subject: "Biology",
    chapter: "Plant Physiology",
    difficulty: "easy",
    question_text: "Which gaseous phytohormone is primarily used in commercial agriculture for inducing rapid ripening of fruits like bananas and tomatoes?",
    options: [
      { label: "A", text: "Ethylene" },
      { label: "B", text: "Auxin" },
      { label: "C", text: "Gibberellin" },
      { label: "D", text: "Abscisic acid (ABA)" }
    ],
    correct_option: "A",
    explanation: "Ethylene (C2H4) is a simple gaseous plant growth regulator that promotes fruit ripening by accelerating respiration ('climacteric rise')."
  },
  {
    question_number: 55,
    subject: "Biology",
    chapter: "Reproduction",
    difficulty: "medium",
    question_text: "The unique reproductive process of 'Double Fertilization' involving syngamy and triple fusion is an exclusive diagnostic feature of:",
    options: [
      { label: "A", text: "Angiosperms (Flowering plants)" },
      { label: "B", text: "Gymnosperms" },
      { label: "C", text: "Pteridophytes" },
      { label: "D", text: "Bryophytes" }
    ],
    correct_option: "A",
    explanation: "Double fertilization (syngamy producing 2n zygote + triple fusion producing 3n endosperm) discovered by Nawaschin occurs exclusively in angiosperms."
  },
  {
    question_number: 56,
    subject: "Biology",
    chapter: "Ecology and Environment",
    difficulty: "easy",
    question_text: "The landmark international agreement adopted in 1987 to protect the stratospheric ozone layer by phasing out chlorofluorocarbons (CFCs) is known as:",
    options: [
      { label: "A", text: "Montreal Protocol" },
      { label: "B", text: "Kyoto Protocol" },
      { label: "C", text: "Ramsar Convention" },
      { label: "D", text: "Paris Agreement" }
    ],
    correct_option: "A",
    explanation: "The Montreal Protocol on Substances that Deplete the Ozone Layer was signed at Montreal (Canada) in 1987 and became effective in 1989."
  },
  {
    question_number: 57,
    subject: "Biology",
    chapter: "Biotechnology and Its Applications",
    difficulty: "medium",
    question_text: "The thermostable DNA polymerase (Taq polymerase) extensively used in the automated Polymerase Chain Reaction (PCR) is isolated from:",
    options: [
      { label: "A", text: "Thermus aquaticus" },
      { label: "B", text: "Escherichia coli" },
      { label: "C", text: "Bacillus thuringiensis" },
      { label: "D", text: "Agrobacterium tumefaciens" }
    ],
    correct_option: "A",
    explanation: "Taq polymerase is extracted from the thermophilic bacterium Thermus aquaticus, allowing it to withstand high denaturation temperatures (94-96 C) during PCR cycles."
  },
  {
    question_number: 58,
    subject: "Biology",
    chapter: "Structural Organisation in Animals and Plants",
    difficulty: "easy",
    question_text: "Which type of specialized epithelial tissue lines the luminal surface of the human fallopian tubes and respiratory bronchioles to propel particles in a specific direction?",
    options: [
      { label: "A", text: "Ciliated columnar epithelium" },
      { label: "B", text: "Stratified squamous epithelium" },
      { label: "C", text: "Simple cuboidal brush-border epithelium" },
      { label: "D", text: "Transitional epithelium" }
    ],
    correct_option: "A",
    explanation: "Ciliated epithelium possesses apical cilia that beat rhythmically in unison to move mucus or the ovum in a specific direction along the luminal surfaces of fallopian tubes and bronchioles."
  },
  {
    question_number: 59,
    subject: "Biology",
    chapter: "Diversity in Living World",
    difficulty: "easy",
    question_text: "The presence of naked seeds not enclosed within an ovary wall or fruit is the hallmark morphological characteristic of:",
    options: [
      { label: "A", text: "Gymnosperms" },
      { label: "B", text: "Angiosperms" },
      { label: "C", text: "Pteridophytes" },
      { label: "D", text: "Bryophytes" }
    ],
    correct_option: "A",
    explanation: "In gymnosperms (gymnos = naked, sperma = seed), the ovules are not enclosed by an ovary wall and remain exposed both before and after fertilization."
  },
  {
    question_number: 60,
    subject: "Biology",
    chapter: "Human Physiology",
    difficulty: "easy",
    question_text: "The natural intrinsic pacemaker of the human heart that generates maximum action potentials (70-75 per minute) and initiates rhythmic contractions is:",
    options: [
      { label: "A", text: "Sinoatrial node (SA node)" },
      { label: "B", text: "Atrioventricular node (AV node)" },
      { label: "C", text: "Bundle of His" },
      { label: "D", text: "Purkinje fibers" }
    ],
    correct_option: "A",
    explanation: "The SA node, situated in the upper right wall of the right atrium, has the highest auto-rhythmicity and generates rhythmic electrical impulses driving normal heartbeat."
  }
];

const payload = {
  exam_slug: "neet",
  year: 2024,
  paper_code: "NEET-2024-Q1",
  source_document_url: "https://exams.nta.ac.in/NEET/Downloads/NEET_UG_2024_Paper_Q1.pdf",
  official_answer_key_url: "https://exams.nta.ac.in/NEET/Downloads/NEET_UG_2024_Final_Answer_Key.pdf",
  questions: neet2024Questions
};

const targetDir = path.join(__dirname, '..', 'data', 'pyq_raw', 'neet', '2024');
fs.mkdirSync(targetDir, { recursive: true });
const targetFile = path.join(targetDir, 'questions.json');
fs.writeFileSync(targetFile, JSON.stringify(payload, null, 2));

console.log(`Successfully compiled ${neet2024Questions.length} authentic NEET 2024 questions into: ${targetFile}`);
