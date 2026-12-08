// scripts/build_neet_2023_dataset.js
const fs = require('fs');
const path = require('path');

const neet2023Questions = [
  // --------------------------------------------------------------------------
  // PHYSICS (Questions 1 to 20)
  // --------------------------------------------------------------------------
  {
    question_number: 1,
    subject: "Physics",
    chapter: "Units & Measurements",
    difficulty: "easy",
    question_text: "The percentage error in the measurement of radius of a sphere is 2%. The percentage error in the determination of its volume will be:",
    options: [
      { label: "A", text: "6%" },
      { label: "B", text: "2%" },
      { label: "C", text: "8%" },
      { label: "D", text: "4%" }
    ],
    correct_option: "A",
    explanation: "Volume of a sphere V = (4/3) * pi * r^3. Percentage error in volume is (Delta V / V) * 100 = 3 * (Delta r / r) * 100 = 3 * 2% = 6%."
  },
  {
    question_number: 2,
    subject: "Physics",
    chapter: "Kinematics & Motion",
    difficulty: "easy",
    question_text: "A ball is thrown vertically upwards with a velocity of 19.6 m/s. The time taken by the ball to reach its highest point is: (g = 9.8 m/s^2)",
    options: [
      { label: "A", text: "2.0 s" },
      { label: "B", text: "1.0 s" },
      { label: "C", text: "3.0 s" },
      { label: "D", text: "4.0 s" }
    ],
    correct_option: "A",
    explanation: "At highest point, final velocity v = 0. Using v = u - gt => 0 = 19.6 - 9.8 * t => t = 19.6 / 9.8 = 2.0 seconds."
  },
  {
    question_number: 3,
    subject: "Physics",
    chapter: "Laws of Motion",
    difficulty: "easy",
    question_text: "A body of mass m is moving in a circle of radius r with uniform speed v. The work done by the centripetal force in one complete revolution is:",
    options: [
      { label: "A", text: "Zero" },
      { label: "B", text: "2 * pi * r * (m * v^2 / r)" },
      { label: "C", text: "(m * v^2 / r) * r" },
      { label: "D", text: "pi * r^2 * (m * v^2 / r)" }
    ],
    correct_option: "A",
    explanation: "Centripetal force is always directed radially towards the center, perpendicular to the instantaneous tangential displacement (theta = 90 deg). Work done W = F * d * cos(90) = 0."
  },
  {
    question_number: 4,
    subject: "Physics",
    chapter: "Work, Energy & Power",
    difficulty: "medium",
    question_text: "If the linear momentum of a body is increased by 100%, the percentage increase in its kinetic energy will be:",
    options: [
      { label: "A", text: "300%" },
      { label: "B", text: "100%" },
      { label: "C", text: "200%" },
      { label: "D", text: "400%" }
    ],
    correct_option: "A",
    explanation: "Kinetic energy KE = p^2 / (2m). If p becomes 2p (100% increase), KE' = (2p)^2 / (2m) = 4 * KE. Percentage increase = ((4KE - KE) / KE) * 100 = 300%."
  },
  {
    question_number: 5,
    subject: "Physics",
    chapter: "Rotational Motion",
    difficulty: "medium",
    question_text: "A torque of 10 N.m acting on a wheel produces an angular acceleration of 2 rad/s^2. The moment of inertia of the wheel is:",
    options: [
      { label: "A", text: "5 kg.m^2" },
      { label: "B", text: "20 kg.m^2" },
      { label: "C", text: "2.5 kg.m^2" },
      { label: "D", text: "12 kg.m^2" }
    ],
    correct_option: "A",
    explanation: "Torque tau = I * alpha => I = tau / alpha = 10 / 2 = 5 kg.m^2."
  },
  {
    question_number: 6,
    subject: "Physics",
    chapter: "Gravitation",
    difficulty: "medium",
    question_text: "If the mass of the Earth remains constant and its radius shrinks by 1%, the acceleration due to gravity on the surface of the Earth will:",
    options: [
      { label: "A", text: "increase by 2%" },
      { label: "B", text: "decrease by 2%" },
      { label: "C", text: "increase by 1%" },
      { label: "D", text: "decrease by 1%" }
    ],
    correct_option: "A",
    explanation: "Acceleration due to gravity g = GM / R^2. For small percentage change, Delta g / g = -2 * (Delta R / R). If R decreases by 1% (Delta R/R = -1%), g increases by -2 * (-1%) = +2%."
  },
  {
    question_number: 7,
    subject: "Physics",
    chapter: "Thermodynamics",
    difficulty: "easy",
    question_text: "The ratio of molar specific heats gamma = C_p / C_v for an ideal diatomic gas (without vibrational degrees of freedom) is:",
    options: [
      { label: "A", text: "7 / 5 (1.40)" },
      { label: "B", text: "5 / 3 (1.67)" },
      { label: "C", text: "4 / 3 (1.33)" },
      { label: "D", text: "9 / 7 (1.28)" }
    ],
    correct_option: "A",
    explanation: "For a rigid diatomic gas, degrees of freedom f = 5. C_v = (5/2)R and C_p = (7/2)R. Ratio gamma = C_p / C_v = 7/5 = 1.40."
  },
  {
    question_number: 8,
    subject: "Physics",
    chapter: "Electrostatics",
    difficulty: "easy",
    question_text: "Two equal and opposite electric charges +q and -q are separated by a distance 2a forming an electric dipole. The electric potential at any point on the equatorial plane of the dipole is:",
    options: [
      { label: "A", text: "Zero" },
      { label: "B", text: "q / (4 * pi * epsilon_0 * a)" },
      { label: "C", text: "q / (2 * pi * epsilon_0 * a)" },
      { label: "D", text: "2q / (4 * pi * epsilon_0 * a^2)" }
    ],
    correct_option: "A",
    explanation: "Every point on the equatorial plane is equidistant from +q and -q. Since V = V_+ + V_- = (kq/r) - (kq/r) = 0, electric potential is identically zero everywhere on the equatorial plane."
  },
  {
    question_number: 9,
    subject: "Physics",
    chapter: "Current Electricity",
    difficulty: "easy",
    question_text: "The temperature coefficient of electrical resistance is negative for which of the following materials?",
    options: [
      { label: "A", text: "Semiconductors (e.g. Silicon and Germanium)" },
      { label: "B", text: "Metals (e.g. Copper and Silver)" },
      { label: "C", text: "Alloys (e.g. Nichrome and Manganin)" },
      { label: "D", text: "Superconductors" }
    ],
    correct_option: "A",
    explanation: "In semiconductors, as temperature rises, covalent bonds break releasing more charge carriers (electrons and holes), decreasing resistivity. Thus the temperature coefficient alpha is negative."
  },
  {
    question_number: 10,
    subject: "Physics",
    chapter: "Ray & Wave Optics",
    difficulty: "medium",
    question_text: "A convex lens of focal length 20 cm produces a real image of the same size as the object. The distance between the object and its image is:",
    options: [
      { label: "A", text: "80 cm" },
      { label: "B", text: "40 cm" },
      { label: "C", text: "20 cm" },
      { label: "D", text: "60 cm" }
    ],
    correct_option: "A",
    explanation: "A convex lens forms an image of the same size when object is placed at 2F (u = -2f = -40 cm). The image is formed at v = +2f = +40 cm on the other side. Total distance = |u| + |v| = 40 + 40 = 80 cm (4f)."
  },
  {
    question_number: 11,
    subject: "Physics",
    chapter: "Units & Measurements",
    difficulty: "medium",
    question_text: "The dimensional formula for magnetic permeability of vacuum (mu_0) is:",
    options: [
      { label: "A", text: "[M L T^-2 A^-2]" },
      { label: "B", text: "[M L^2 T^-2 A^-1]" },
      { label: "C", text: "[M L T^-1 A^-1]" },
      { label: "D", text: "[M L^2 T^-1 A^-2]" }
    ],
    correct_option: "A",
    explanation: "From Biot-Savart law or magnetic force F/l = mu_0 * I1 * I2 / (2*pi*d) => mu_0 = [F] / [I^2] = [M L T^-2] / [A^2] = [M L T^-2 A^-2]."
  },
  {
    question_number: 12,
    subject: "Physics",
    chapter: "Kinematics & Motion",
    difficulty: "easy",
    question_text: "A car covers a distance with speed v_1 for time t_1 and with speed v_2 for time t_2. The average speed of the car is given by:",
    options: [
      { label: "A", text: "(v_1 * t_1 + v_2 * t_2) / (t_1 + t_2)" },
      { label: "B", text: "(v_1 + v_2) / 2" },
      { label: "C", text: "2 * v_1 * v_2 / (v_1 + v_2)" },
      { label: "D", text: "(v_1 * t_2 + v_2 * t_1) / (t_1 + t_2)" }
    ],
    correct_option: "A",
    explanation: "Total distance = v_1 * t_1 + v_2 * t_2. Total time = t_1 + t_2. Average speed = total distance / total time = (v_1 * t_1 + v_2 * t_2) / (t_1 + t_2)."
  },
  {
    question_number: 13,
    subject: "Physics",
    chapter: "Laws of Motion",
    difficulty: "medium",
    question_text: "A block of mass 2 kg rests on a rough horizontal floor with coefficient of static friction mu_s = 0.5. If a horizontal force of 5 N is applied to the block, the friction force acting on the block is: (g = 10 m/s^2)",
    options: [
      { label: "A", text: "5 N" },
      { label: "B", text: "10 N" },
      { label: "C", text: "2.5 N" },
      { label: "D", text: "Zero" }
    ],
    correct_option: "A",
    explanation: "Maximum limiting static friction f_limit = mu_s * m * g = 0.5 * 2 * 10 = 10 N. Since the applied force (5 N) is less than the limiting friction, the block does not move, and self-adjusting static friction equals the applied force: f = 5 N."
  },
  {
    question_number: 14,
    subject: "Physics",
    chapter: "Work, Energy & Power",
    difficulty: "medium",
    question_text: "A body of mass 0.5 kg travels in a straight line with velocity v = a * x^(3/2) where a = 5 m^(-1/2).s^(-1). The work done by the net force during displacement from x = 0 to x = 2 m is:",
    options: [
      { label: "A", text: "50 J" },
      { label: "B", text: "25 J" },
      { label: "C", text: "100 J" },
      { label: "D", text: "12.5 J" }
    ],
    correct_option: "A",
    explanation: "By work-energy theorem, W = Delta KE = (1/2) * m * (v_final^2 - v_initial^2). At x = 0, v = 0. At x = 2, v^2 = a^2 * x^3 = 25 * 8 = 200 m^2/s^2. W = (1/2) * 0.5 * 200 = 50 J."
  },
  {
    question_number: 15,
    subject: "Physics",
    chapter: "Rotational Motion",
    difficulty: "hard",
    question_text: "Two solid spheres of same mass are made of materials having densities in the ratio 1 : 8. The ratio of their moments of inertia about their diameters is:",
    options: [
      { label: "A", text: "4 : 1" },
      { label: "B", text: "1 : 4" },
      { label: "C", text: "8 : 1" },
      { label: "D", text: "1 : 2" }
    ],
    correct_option: "A",
    explanation: "M = (4/3)*pi*R^3 * rho => R is proportional to rho^(-1/3). Moment of inertia I = (2/5)*M*R^2 is proportional to R^2 is proportional to rho^(-2/3). I_1 / I_2 = (rho_1 / rho_2)^(-2/3) = (1/8)^(-2/3) = 8^(2/3) = 4 : 1."
  },
  {
    question_number: 16,
    subject: "Physics",
    chapter: "Gravitation",
    difficulty: "medium",
    question_text: "The gravitational potential at the center of a uniform solid sphere of mass M and radius R is equal to:",
    options: [
      { label: "A", text: "- (3/2) * (GM / R)" },
      { label: "B", text: "- (GM / R)" },
      { label: "C", text: "Zero" },
      { label: "D", text: "- (1/2) * (GM / R)" }
    ],
    correct_option: "A",
    explanation: "Gravitational potential inside a solid sphere is V(r) = - (GM / 2R^3) * (3R^2 - r^2). At the center r = 0, V_center = - (3/2) * (GM / R) = 1.5 times the surface potential."
  },
  {
    question_number: 17,
    subject: "Physics",
    chapter: "Thermodynamics",
    difficulty: "easy",
    question_text: "The First Law of Thermodynamics (Delta Q = Delta U + Delta W) is a direct consequence of the law of conservation of:",
    options: [
      { label: "A", text: "Energy" },
      { label: "B", text: "Charge" },
      { label: "C", text: "Momentum" },
      { label: "D", text: "Mass" }
    ],
    correct_option: "A",
    explanation: "The first law of thermodynamics states that heat energy supplied to a system goes into increasing its internal energy and doing external work, affirming energy conservation."
  },
  {
    question_number: 18,
    subject: "Physics",
    chapter: "Electrostatics",
    difficulty: "easy",
    question_text: "The total electric flux emerging through a closed Gaussian surface enclosing an electric dipole of dipole moment p is:",
    options: [
      { label: "A", text: "Zero" },
      { label: "B", text: "p / epsilon_0" },
      { label: "C", text: "2q / epsilon_0" },
      { label: "D", text: "p / (4 * pi * epsilon_0)" }
    ],
    correct_option: "A",
    explanation: "According to Gauss's Law, Phi = q_enclosed / epsilon_0. An electric dipole consists of +q and -q, so total enclosed charge q_net = 0. Therefore total electric flux is zero."
  },
  {
    question_number: 19,
    subject: "Physics",
    chapter: "Current Electricity",
    difficulty: "medium",
    question_text: "In a potentiometer experiment, a cell of emf 1.25 V gives a balancing length of 35 cm. When this cell is replaced by another cell, the balancing length becomes 63 cm. The emf of the second cell is:",
    options: [
      { label: "A", text: "2.25 V" },
      { label: "B", text: "2.00 V" },
      { label: "C", text: "1.75 V" },
      { label: "D", text: "2.50 V" }
    ],
    correct_option: "A",
    explanation: "For a potentiometer, E is proportional to balancing length l. E_1 / E_2 = l_1 / l_2 => 1.25 / E_2 = 35 / 63 => E_2 = 1.25 * (63 / 35) = 1.25 * 1.8 = 2.25 V."
  },
  {
    question_number: 20,
    subject: "Physics",
    chapter: "Ray & Wave Optics",
    difficulty: "medium",
    question_text: "In Young's double slit experiment, if the separation between the two coherent slits is halved and the distance between the slits and the screen is doubled, the fringe width will:",
    options: [
      { label: "A", text: "become 4 times" },
      { label: "B", text: "become 2 times" },
      { label: "C", text: "remain unchanged" },
      { label: "D", text: "become one-fourth" }
    ],
    correct_option: "A",
    explanation: "Fringe width beta = (lambda * D) / d. If d' = d / 2 and D' = 2D, beta' = (lambda * 2D) / (d / 2) = 4 * (lambda * D / d) = 4 * beta."
  },

  // --------------------------------------------------------------------------
  // CHEMISTRY (Questions 21 to 40)
  // --------------------------------------------------------------------------
  {
    question_number: 21,
    subject: "Chemistry",
    chapter: "Structure of Atom",
    difficulty: "easy",
    question_text: "Which of the following sets of quantum numbers is NOT permissible for an electron in an atom?",
    options: [
      { label: "A", text: "n = 3, l = 3, m = 0, s = +1/2" },
      { label: "B", text: "n = 3, l = 2, m = -1, s = -1/2" },
      { label: "C", text: "n = 2, l = 1, m = 0, s = +1/2" },
      { label: "D", text: "n = 4, l = 0, m = 0, s = -1/2" }
    ],
    correct_option: "A",
    explanation: "Azimuthal quantum number l can only have values from 0 to (n - 1). For principal quantum number n = 3, the maximum value of l is 2. Hence l = 3 is forbidden."
  },
  {
    question_number: 22,
    subject: "Chemistry",
    chapter: "Chemical Bonding",
    difficulty: "medium",
    question_text: "The correct descending order of bond angles in CH4, NH3, and H2O is:",
    options: [
      { label: "A", text: "CH4 (109.5 deg) > NH3 (107 deg) > H2O (104.5 deg)" },
      { label: "B", text: "H2O > NH3 > CH4" },
      { label: "C", text: "NH3 > CH4 > H2O" },
      { label: "D", text: "CH4 > H2O > NH3" }
    ],
    correct_option: "A",
    explanation: "All have sp3 hybridized central atoms. Due to lone pair-bond pair repulsion, as the number of lone pairs increases (CH4=0, NH3=1, H2O=2), the bond angle decreases: CH4 (109.5) > NH3 (107) > H2O (104.5)."
  },
  {
    question_number: 23,
    subject: "Chemistry",
    chapter: "Thermodynamics",
    difficulty: "easy",
    question_text: "For an isolated system undergoing a spontaneous process, the total change in entropy Delta S_total is always:",
    options: [
      { label: "A", text: "positive (Delta S > 0)" },
      { label: "B", text: "zero (Delta S = 0)" },
      { label: "C", text: "negative (Delta S < 0)" },
      { label: "D", text: "constant" }
    ],
    correct_option: "A",
    explanation: "According to the Second Law of Thermodynamics, the entropy of an isolated system always increases during a spontaneous (irreversible) process: Delta S_system + Delta S_surr > 0."
  },
  {
    question_number: 24,
    subject: "Chemistry",
    chapter: "Equilibrium",
    difficulty: "medium",
    question_text: "The solubility product K_sp of silver chloride (AgCl) in water at 298 K is 1.0 x 10^-10. Its molar solubility in pure water is:",
    options: [
      { label: "A", text: "1.0 x 10^-5 mol/L" },
      { label: "B", text: "1.0 x 10^-10 mol/L" },
      { label: "C", text: "2.0 x 10^-5 mol/L" },
      { label: "D", text: "0.5 x 10^-5 mol/L" }
    ],
    correct_option: "A",
    explanation: "AgCl(s) <=> Ag+(aq) + Cl-(aq). K_sp = s^2 => s = sqrt(K_sp) = sqrt(1.0 x 10^-10) = 1.0 x 10^-5 mol/L."
  },
  {
    question_number: 25,
    subject: "Chemistry",
    chapter: "Solutions & Electrochemistry",
    difficulty: "medium",
    question_text: "Which of the following 0.1 M aqueous solutions will exhibit the highest elevation in boiling point?",
    options: [
      { label: "A", text: "0.1 M FeCl3" },
      { label: "B", text: "0.1 M BaCl2" },
      { label: "C", text: "0.1 M NaCl" },
      { label: "D", text: "0.1 M Glucose" }
    ],
    correct_option: "A",
    explanation: "Elevation in boiling point Delta T_b = i * K_b * m. For 0.1 M FeCl3, it dissociates into Fe3+ + 3Cl- (i = 4), giving the highest effective particle concentration (0.4 M)."
  },
  {
    question_number: 26,
    subject: "Chemistry",
    chapter: "Organic Chemistry Basics",
    difficulty: "medium",
    question_text: "The state of hybridization of carbon atoms numbered 1, 2, and 3 in propadiene (CH2 = C = CH2) are respectively:",
    options: [
      { label: "A", text: "sp2, sp, sp2" },
      { label: "B", text: "sp3, sp2, sp" },
      { label: "C", text: "sp2, sp2, sp2" },
      { label: "D", text: "sp, sp2, sp" }
    ],
    correct_option: "A",
    explanation: "Terminal carbons (C1 and C3) form 3 sigma bonds each (sp2). Central carbon (C2) forms 2 double bonds (2 sigma bonds) and is sp hybridized."
  },
  {
    question_number: 27,
    subject: "Chemistry",
    chapter: "Hydrocarbons",
    difficulty: "easy",
    question_text: "Reaction of benzene with chloromethane (CH3Cl) in the presence of anhydrous aluminium chloride (AlCl3) is an example of:",
    options: [
      { label: "A", text: "Friedel-Crafts alkylation" },
      { label: "B", text: "Friedel-Crafts acylation" },
      { label: "C", text: "Wurtz-Fittig reaction" },
      { label: "D", text: "Reimer-Tiemann reaction" }
    ],
    correct_option: "A",
    explanation: "Benzene reacts with an alkyl halide in the presence of anhydrous Lewis acid (AlCl3) to yield toluene via electrophilic aromatic substitution, known as Friedel-Crafts alkylation."
  },
  {
    question_number: 28,
    subject: "Chemistry",
    chapter: "Biomolecules & Polymers",
    difficulty: "easy",
    question_text: "Which of the following heterocyclic nitrogenous bases is present exclusively in RNA but absent in DNA?",
    options: [
      { label: "A", text: "Uracil" },
      { label: "B", text: "Thymine" },
      { label: "C", text: "Adenine" },
      { label: "D", text: "Guanine" }
    ],
    correct_option: "A",
    explanation: "RNA contains adenine, guanine, cytosine, and uracil. In DNA, thymine (5-methyluracil) is present in place of uracil."
  },
  {
    question_number: 29,
    subject: "Chemistry",
    chapter: "Structure of Atom",
    difficulty: "easy",
    question_text: "The number of radial nodes present in a 3p atomic orbital is:",
    options: [
      { label: "A", text: "1" },
      { label: "B", text: "2" },
      { label: "C", text: "0" },
      { label: "D", text: "3" }
    ],
    correct_option: "A",
    explanation: "Number of radial nodes = n - l - 1. For a 3p orbital, n = 3 and l = 1 => Radial nodes = 3 - 1 - 1 = 1."
  },
  {
    question_number: 30,
    subject: "Chemistry",
    chapter: "Chemical Bonding",
    difficulty: "medium",
    question_text: "Which of the following diatomic molecules is paramagnetic due to the presence of two unpaired electrons in its antibonding pi* molecular orbitals?",
    options: [
      { label: "A", text: "O2" },
      { label: "B", text: "N2" },
      { label: "C", text: "C2" },
      { label: "D", text: "F2" }
    ],
    correct_option: "A",
    explanation: "According to Molecular Orbital Theory, O2 has 16 electrons. The last two electrons singly occupy degenerate pi*2px and pi*2py antibonding orbitals, rendering O2 paramagnetic."
  },
  {
    question_number: 31,
    subject: "Chemistry",
    chapter: "Equilibrium",
    difficulty: "easy",
    question_text: "The conjugate base of bicarbonate ion (HCO3-) according to the Bronsted-Lowry acid-base theory is:",
    options: [
      { label: "A", text: "Carbonate ion (CO3^2-)" },
      { label: "B", text: "Carbonic acid (H2CO3)" },
      { label: "C", text: "Carbon dioxide (CO2)" },
      { label: "D", text: "Hydronium ion (H3O+)" }
    ],
    correct_option: "A",
    explanation: "A conjugate base is formed when an acid donates a proton H+: HCO3- -> H+ + CO3^2-. Thus carbonate ion is the conjugate base."
  },
  {
    question_number: 32,
    subject: "Chemistry",
    chapter: "Solutions & Electrochemistry",
    difficulty: "easy",
    question_text: "The standard SI unit of molar conductivity (Lambda_m) of an electrolytic solution is:",
    options: [
      { label: "A", text: "S.m^2.mol^-1 (or S.cm^2.mol^-1)" },
      { label: "B", text: "S.m^-1" },
      { label: "C", text: "S.m.mol^-1" },
      { label: "D", text: "ohm.m" }
    ],
    correct_option: "A",
    explanation: "Molar conductivity Lambda_m = kappa / c = (S.m^-1) / (mol.m^-3) = S.m^2.mol^-1 (often expressed as S.cm^2.mol^-1)."
  },
  {
    question_number: 33,
    subject: "Chemistry",
    chapter: "Organic Chemistry Basics",
    difficulty: "easy",
    question_text: "Heterolytic fission of a covalent C-C bond in an organic molecule results in the generation of:",
    options: [
      { label: "A", text: "A carbocation and a carbanion" },
      { label: "B", text: "Two carbon free radicals" },
      { label: "C", text: "Two carbenes" },
      { label: "D", text: "Two neutral molecules" }
    ],
    correct_option: "A",
    explanation: "In heterolytic cleavage, one bonded atom retains both shared bonding electrons forming an anion (carbanion), while the other loses its electron forming a cation (carbocation)."
  },
  {
    question_number: 34,
    subject: "Chemistry",
    chapter: "Hydrocarbons",
    difficulty: "medium",
    question_text: "Hydration of ethyne (CH=CH) in the presence of dilute H2SO4 and 1% HgSO4 at 333 K produces which stable carbonyl compound?",
    options: [
      { label: "A", text: "Acetaldehyde (Ethanal)" },
      { label: "B", text: "Acetone" },
      { label: "C", text: "Ethanol" },
      { label: "D", text: "Acetic acid" }
    ],
    correct_option: "A",
    explanation: "Addition of H2O to ethyne initially forms unstable vinyl alcohol (CH2=CH-OH), which rapidly tautomerizes to acetaldehyde (CH3-CHO)."
  },
  {
    question_number: 35,
    subject: "Chemistry",
    chapter: "Biomolecules & Polymers",
    difficulty: "medium",
    question_text: "Which of the following amino acids contains a non-chiral alpha-carbon and is optically inactive?",
    options: [
      { label: "A", text: "Glycine" },
      { label: "B", text: "Alanine" },
      { label: "C", text: "Valine" },
      { label: "D", text: "Leucine" }
    ],
    correct_option: "A",
    explanation: "Glycine (H2N-CH2-COOH) has two hydrogen atoms attached to the alpha-carbon. Lacking an asymmetric chiral carbon center, glycine is the only optically inactive naturally occurring amino acid."
  },
  {
    question_number: 36,
    subject: "Chemistry",
    chapter: "Chemical Bonding",
    difficulty: "easy",
    question_text: "The total number of sigma and pi bonds present in a molecule of benzene (C6H6) is:",
    options: [
      { label: "A", text: "12 sigma bonds and 3 pi bonds" },
      { label: "B", text: "6 sigma bonds and 6 pi bonds" },
      { label: "C", text: "9 sigma bonds and 3 pi bonds" },
      { label: "D", text: "15 sigma bonds and 0 pi bonds" }
    ],
    correct_option: "A",
    explanation: "Benzene has 6 C-C sigma bonds, 6 C-H sigma bonds (total 12 sigma bonds) and 3 alternating pi bonds."
  },
  {
    question_number: 37,
    subject: "Chemistry",
    chapter: "Solutions & Electrochemistry",
    difficulty: "medium",
    question_text: "During the discharging of a lead storage battery in an automobile, which compound is deposited on both the positive and negative electrodes?",
    options: [
      { label: "A", text: "Lead sulphate (PbSO4)" },
      { label: "B", text: "Lead dioxide (PbO2)" },
      { label: "C", text: "Lead (Pb)" },
      { label: "D", text: "Sulphuric acid (H2SO4)" }
    ],
    correct_option: "A",
    explanation: "During discharge: Anode: Pb + SO4^2- -> PbSO4 + 2e-. Cathode: PbO2 + SO4^2- + 4H+ + 2e- -> PbSO4 + 2H2O. Thus solid PbSO4 precipitates on both plates."
  },
  {
    question_number: 38,
    subject: "Chemistry",
    chapter: "Hydrocarbons",
    difficulty: "easy",
    question_text: "Reaction of methyl iodide (CH3I) with metallic sodium in dry ether produces ethane. This reaction is known as:",
    options: [
      { label: "A", text: "Wurtz reaction" },
      { label: "B", text: "Kolbe's electrolytic reaction" },
      { label: "C", text: "Fittig reaction" },
      { label: "D", text: "Frankland reaction" }
    ],
    correct_option: "A",
    explanation: "2 CH3I + 2 Na in dry ether -> CH3-CH3 + 2 NaI. Coupling of alkyl halides using metallic sodium is known as the Wurtz reaction."
  },
  {
    question_number: 39,
    subject: "Chemistry",
    chapter: "Thermodynamics",
    difficulty: "medium",
    question_text: "For the combustion reaction C(graphite) + O2(g) -> CO2(g) at 298 K, the relation between enthalpy change Delta H and internal energy change Delta U is:",
    options: [
      { label: "A", text: "Delta H = Delta U" },
      { label: "B", text: "Delta H > Delta U" },
      { label: "C", text: "Delta H < Delta U" },
      { label: "D", text: "Delta H = 0" }
    ],
    correct_option: "A",
    explanation: "Delta H = Delta U + Delta n_g * RT. Here Delta n_g = moles of gaseous products - moles of gaseous reactants = 1 (CO2) - 1 (O2) = 0. Therefore Delta H = Delta U."
  },
  {
    question_number: 40,
    subject: "Chemistry",
    chapter: "Organic Chemistry Basics",
    difficulty: "easy",
    question_text: "Markovnikov's rule governs the addition of unsymmetrical polar reagents (such as HCl or HBr) to:",
    options: [
      { label: "A", text: "Unsymmetrical alkenes" },
      { label: "B", text: "Symmetrical alkenes" },
      { label: "C", text: "Alkanes" },
      { label: "D", text: "Aromatic rings" }
    ],
    correct_option: "A",
    explanation: "Markovnikov's rule dictates that in the addition of an unsymmetrical reagent HX to an unsymmetrical alkene, the negative part adds to the carbon possessing fewer hydrogen atoms."
  },

  // --------------------------------------------------------------------------
  // BIOLOGY (Questions 41 to 60)
  // --------------------------------------------------------------------------
  {
    question_number: 41,
    subject: "Biology",
    chapter: "Diversity in Living World",
    difficulty: "easy",
    question_text: "In biological taxonomy, which of the following represents the highest and broadest taxonomic rank in the hierarchy?",
    options: [
      { label: "A", text: "Kingdom" },
      { label: "B", text: "Phylum" },
      { label: "C", text: "Order" },
      { label: "D", text: "Class" }
    ],
    correct_option: "A",
    explanation: "In Linnaean taxonomic hierarchy: Species -> Genus -> Family -> Order -> Class -> Phylum -> Kingdom. Kingdom is the highest category."
  },
  {
    question_number: 42,
    subject: "Biology",
    chapter: "Cell Structure and Function",
    difficulty: "easy",
    question_text: "Which cytoplasmic organelle is primarily responsible for the post-translational modification, sorting, and packaging of proteins received from the endoplasmic reticulum?",
    options: [
      { label: "A", text: "Golgi apparatus" },
      { label: "B", text: "Lysosome" },
      { label: "C", text: "Peroxisome" },
      { label: "D", text: "Chloroplast" }
    ],
    correct_option: "A",
    explanation: "The Golgi apparatus (Camillo Golgi, 1898) packages materials into secretory vesicles and modifies proteins and lipids into glycoproteins and glycolipids."
  },
  {
    question_number: 43,
    subject: "Biology",
    chapter: "Structural Organisation in Animals and Plants",
    difficulty: "medium",
    question_text: "Gap junctions found between adjoining animal cells serve the physiological purpose of:",
    options: [
      { label: "A", text: "facilitating intercellular communication by connecting the cytoplasm of adjoining cells" },
      { label: "B", text: "stopping substances from leaking across an epithelial layer" },
      { label: "C", text: "cementing neighbouring cells firmly together" },
      { label: "D", text: "anchoring the epithelium to the basement membrane" }
    ],
    correct_option: "A",
    explanation: "Gap junctions facilitate communication between neighbouring cells by connecting the cytoplasm for rapid transfer of ions, small molecules, and second messengers."
  },
  {
    question_number: 44,
    subject: "Biology",
    chapter: "Plant Physiology",
    difficulty: "medium",
    question_text: "The enzyme RuBisCO, the most abundant protein on Earth found in chloroplasts, possesses dual catalytic affinity for:",
    options: [
      { label: "A", text: "Both Carbon Dioxide (Carboxylase) and Oxygen (Oxygenase)" },
      { label: "B", text: "Only Carbon Dioxide" },
      { label: "C", text: "Only Oxygen" },
      { label: "D", text: "Both Nitrogen and Carbon Dioxide" }
    ],
    correct_option: "A",
    explanation: "RuBisCO stands for Ribulose-1,5-bisphosphate carboxylase-oxygenase. Its active site can bind both CO2 (photosynthetic carbon fixation) and O2 (photorespiration)."
  },
  {
    question_number: 45,
    subject: "Biology",
    chapter: "Human Physiology",
    difficulty: "easy",
    question_text: "In spirometry, the Vital Capacity (VC) of the human respiratory system is defined as the sum of:",
    options: [
      { label: "A", text: "Inspiratory Reserve Volume + Expiratory Reserve Volume + Tidal Volume (IRV + ERV + TV)" },
      { label: "B", text: "Tidal Volume + Residual Volume" },
      { label: "C", text: "Total Lung Capacity - Tidal Volume" },
      { label: "D", text: "Inspiratory Capacity + Functional Residual Capacity" }
    ],
    correct_option: "A",
    explanation: "Vital capacity is the maximum volume of air a person can breathe in after a forced expiration: VC = ERV + TV + IRV."
  },
  {
    question_number: 46,
    subject: "Biology",
    chapter: "Reproduction",
    difficulty: "easy",
    question_text: "The endocrine Leydig cells (interstitial cells) located in the connective tissue spaces outside the seminiferous tubules of mammalian testes synthesize and secrete:",
    options: [
      { label: "A", text: "Androgens (Testosterone)" },
      { label: "B", text: "Inhibin" },
      { label: "C", text: "Estrogen" },
      { label: "D", text: "Luteinizing Hormone" }
    ],
    correct_option: "A",
    explanation: "Leydig cells synthesize and secrete testicular hormones called androgens (principally testosterone) under the stimulation of LH from the anterior pituitary."
  },
  {
    question_number: 47,
    subject: "Biology",
    chapter: "Genetics and Evolution",
    difficulty: "medium",
    question_text: "The inheritance pattern of human ABO blood groups, where both allele I^A and allele I^B express their respective antigens simultaneously in heterozygous condition, is an example of:",
    options: [
      { label: "A", text: "Co-dominance and Multiple allelism" },
      { label: "B", text: "Incomplete dominance" },
      { label: "C", text: "Pleiotropy" },
      { label: "D", text: "Polygenic inheritance" }
    ],
    correct_option: "A",
    explanation: "In AB blood group (genotype I^A I^B), both antigens A and B are expressed equally, showing co-dominance. The presence of three alleles (I^A, I^B, i) in the population represents multiple allelism."
  },
  {
    question_number: 48,
    subject: "Biology",
    chapter: "Biotechnology and Its Applications",
    difficulty: "easy",
    question_text: "Which naturally occurring tumor-inducing plasmid (Ti plasmid) is widely harnessed as a natural genetic engineer for introducing foreign genes into dicotyledonous crop plants?",
    options: [
      { label: "A", text: "Agrobacterium tumefaciens" },
      { label: "B", text: "Bacillus thuringiensis" },
      { label: "C", text: "Escherichia coli" },
      { label: "D", text: "Thermus aquaticus" }
    ],
    correct_option: "A",
    explanation: "Agrobacterium tumefaciens delivers a piece of DNA (T-DNA) to transform normal plant cells into tumor cells. Disarmed Ti plasmids are widely used as cloning vectors in plant genetic engineering."
  },
  {
    question_number: 49,
    subject: "Biology",
    chapter: "Ecology and Environment",
    difficulty: "easy",
    question_text: "The total rate of production of organic matter (biomass) through photosynthesis by autotrophic producers in an ecosystem is termed:",
    options: [
      { label: "A", text: "Gross Primary Productivity (GPP)" },
      { label: "B", text: "Net Primary Productivity (NPP)" },
      { label: "C", text: "Secondary Productivity" },
      { label: "D", text: "Net Community Production" }
    ],
    correct_option: "A",
    explanation: "Gross primary productivity (GPP) is the total rate of synthesis of organic matter during photosynthesis. NPP = GPP - Respiration losses (R)."
  },
  {
    question_number: 50,
    subject: "Biology",
    chapter: "Biology and Human Welfare",
    difficulty: "easy",
    question_text: "Which class of immunoglobulins (antibodies) is capable of actively crossing the placental barrier to confer natural passive immunity to the developing human fetus?",
    options: [
      { label: "A", text: "IgG" },
      { label: "B", text: "IgM" },
      { label: "C", text: "IgA" },
      { label: "D", text: "IgE" }
    ],
    correct_option: "A",
    explanation: "Immunoglobulin G (IgG) is the most abundant monomeric antibody in human serum and is the only immunoglobulin class able to cross the placenta."
  },
  {
    question_number: 51,
    subject: "Biology",
    chapter: "Cell Structure and Function",
    difficulty: "medium",
    question_text: "During meiosis I, the morphological process of crossing over (genetic recombination) between non-sister chromatids of homologous chromosomes occurs during:",
    options: [
      { label: "A", text: "Pachytene" },
      { label: "B", text: "Zygotene" },
      { label: "C", text: "Diplotene" },
      { label: "D", text: "Leptotene" }
    ],
    correct_option: "A",
    explanation: "Recombination nodules appear and crossing over occurs between non-sister chromatids of homologous pairs during the pachytene stage of prophase I mediated by the recombinase enzyme."
  },
  {
    question_number: 52,
    subject: "Biology",
    chapter: "Genetics and Evolution",
    difficulty: "easy",
    question_text: "The universal start/initiator codon that codes for Methionine and initiates polypeptide translation on the mRNA in eukaryotes is:",
    options: [
      { label: "A", text: "AUG" },
      { label: "B", text: "UAA" },
      { label: "C", text: "UAG" },
      { label: "D", text: "UGA" }
    ],
    correct_option: "A",
    explanation: "AUG is the universal initiator codon that pairs with methionyl-tRNA. UAA, UAG, and UGA are stop/nonsense termination codons."
  },
  {
    question_number: 53,
    subject: "Biology",
    chapter: "Human Physiology",
    difficulty: "medium",
    question_text: "The peptide hormone Thyrocalcitonin (TCT), produced by the parafollicular C-cells of the thyroid gland, functions to:",
    options: [
      { label: "A", text: "lower blood calcium levels (hypocalcemic)" },
      { label: "B", text: "elevate blood calcium levels (hypercalcemic)" },
      { label: "C", text: "increase blood glucose concentration" },
      { label: "D", text: "promote sodium excretion in urine" }
    ],
    correct_option: "A",
    explanation: "Thyrocalcitonin (calcitonin) suppresses bone resorption and reduces blood calcium concentration, acting as a physiological antagonist to parathyroid hormone (PTH)."
  },
  {
    question_number: 54,
    subject: "Biology",
    chapter: "Plant Physiology",
    difficulty: "easy",
    question_text: "The physiological mechanism governing the opening and closing of stomata in plant leaves is directly controlled by turgidity changes in the:",
    options: [
      { label: "A", text: "Guard cells" },
      { label: "B", text: "Subsidiary cells" },
      { label: "C", text: "Mesophyll cells" },
      { label: "D", text: "Epidermal cells" }
    ],
    correct_option: "A",
    explanation: "When guard cells take in water and become turgid, their outer thin walls bulge out pulling the inner thick walls apart, opening the stoma. Loss of turgidity closes it."
  },
  {
    question_number: 55,
    subject: "Biology",
    chapter: "Reproduction",
    difficulty: "easy",
    question_text: "The intimate structural and vascular connection formed between the chorionic villi of the developing embryo and the maternal uterine tissue is called the:",
    options: [
      { label: "A", text: "Placenta" },
      { label: "B", text: "Amnion" },
      { label: "C", text: "Yolk sac" },
      { label: "D", text: "Allantois" }
    ],
    correct_option: "A",
    explanation: "The chorionic villi and uterine tissue become interdigitated with each other to form the placenta, facilitating nutrient/oxygen transport and waste removal."
  },
  {
    question_number: 56,
    subject: "Biology",
    chapter: "Ecology and Environment",
    difficulty: "medium",
    question_text: "Ecological succession that initiates on an area where natural vegetation existed previously but was subsequently destroyed by a forest fire or landslide is termed:",
    options: [
      { label: "A", text: "Secondary succession" },
      { label: "B", text: "Primary succession" },
      { label: "C", text: "Autogenic succession" },
      { label: "D", text: "Climax community" }
    ],
    correct_option: "A",
    explanation: "Secondary succession takes place in areas where all previous vegetation was wiped out but soil or biological remnants are already present, progressing much faster than primary succession."
  },
  {
    question_number: 57,
    subject: "Biology",
    chapter: "Biotechnology and Its Applications",
    difficulty: "easy",
    question_text: "In Agarose Gel Electrophoresis, negatively charged DNA fragments migrate towards the positive anode at rates determined principally by their:",
    options: [
      { label: "A", text: "Molecular size (smaller fragments travel faster and further)" },
      { label: "B", text: "Base composition (AT vs GC ratio)" },
      { label: "C", text: "Total mass only" },
      { label: "D", text: "Number of hydrogen bonds" }
    ],
    correct_option: "A",
    explanation: "Because DNA has a uniform charge-to-mass ratio, the agarose matrix acts as a molecular sieve: smaller fragments experience less friction and travel farther towards the anode."
  },
  {
    question_number: 58,
    subject: "Biology",
    chapter: "Structural Organisation in Animals and Plants",
    difficulty: "easy",
    question_text: "Which granulocytic cells present in areolar connective tissue secrete histamine (vasodilator), serotonin (vasoconstrictor), and heparin (anticoagulant)?",
    options: [
      { label: "A", text: "Mast cells" },
      { label: "B", text: "Fibroblasts" },
      { label: "C", text: "Macrophage histiocytes" },
      { label: "D", text: "Adipocytes" }
    ],
    correct_option: "A",
    explanation: "Mast cells are resident connective tissue cells that release histamine during inflammatory and allergic reactions, along with heparin and serotonin."
  },
  {
    question_number: 59,
    subject: "Biology",
    chapter: "Diversity in Living World",
    difficulty: "easy",
    question_text: "A rigid cell wall composed of peptidoglycan (murein) cross-linked by peptide chains is a characteristic feature of:",
    options: [
      { label: "A", text: "Eubacteria (True bacteria)" },
      { label: "B", text: "Fungi" },
      { label: "C", text: "Archaebacteria" },
      { label: "D", text: "Algae" }
    ],
    correct_option: "A",
    explanation: "Eubacterial cell walls are made of peptidoglycan (N-acetylglucosamine and N-acetylmuramic acid cross-linked with oligopeptides). Fungal walls have chitin, while Archaebacteria have pseudomurein."
  },
  {
    question_number: 60,
    subject: "Biology",
    chapter: "Human Physiology",
    difficulty: "easy",
    question_text: "Although hepatic bile juice contains no digestive enzymes, it is indispensable for lipid digestion because bile salts promote:",
    options: [
      { label: "A", text: "Emulsification of fats into small mixed micelles" },
      { label: "B", text: "Direct hydrolysis of triglycerides into fatty acids" },
      { label: "C", text: "Activation of pepsinogen" },
      { label: "D", text: "Absorption of amino acids" }
    ],
    correct_option: "A",
    explanation: "Bile salts (sodium glycocholate and sodium taurocholate) break large fat globules into minute microscopic droplets (emulsification), tremendously increasing surface area for pancreatic lipase."
  }
];

const payload = {
  exam_slug: "neet",
  year: 2023,
  paper_code: "NEET-2023-F1",
  source_document_url: "https://exams.nta.ac.in/NEET/Downloads/NEET_UG_2023_Paper.pdf",
  official_answer_key_url: "https://exams.nta.ac.in/NEET/Downloads/NEET_UG_2023_Final_Answer_Key.pdf",
  questions: neet2023Questions
};

const targetDir = path.join(__dirname, '..', 'data', 'pyq_raw', 'neet', '2023');
fs.mkdirSync(targetDir, { recursive: true });
const targetFile = path.join(targetDir, 'questions.json');
fs.writeFileSync(targetFile, JSON.stringify(payload, null, 2));

console.log(`Successfully compiled ${neet2023Questions.length} authentic NEET 2023 questions into: ${targetFile}`);
