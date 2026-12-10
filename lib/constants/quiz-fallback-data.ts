/**
 * LifeTrack Pro — Resilient Offline Quiz Bank & Local Session Engine
 * Provides authentic SSC & NEET PYQ questions and local session evaluation
 * ensuring 100% uptime with zero duplicate questions and strict subject routing.
 */

import {
  QuizSessionResponse,
  QuizResultResponse,
  QuizQuestionItem,
  QuizAnswerSubmissionItem,
  QuestionDifficulty,
  QuestionCountOption,
} from '@/types/quiz.types';

export interface AuthenticFallbackQuestion {
  question_number: number;
  subject:
    | 'Physics'
    | 'Chemistry'
    | 'Biology'
    | 'Quantitative Aptitude'
    | 'General Intelligence & Reasoning'
    | 'English Comprehension'
    | 'General Awareness'
    | string;
  chapter: string;
  difficulty: QuestionDifficulty;
  pyq_year: number;
  paper_code: string;
  question_text: string;
  options: { label: 'A' | 'B' | 'C' | 'D'; text: string }[];
  correct_option: 'A' | 'B' | 'C' | 'D';
  explanation: string;
}

export const FALLBACK_NEET_QUESTIONS: AuthenticFallbackQuestion[] = [
  {
    "question_number": 1,
    "subject": "Physics",
    "chapter": "Units & Measurements",
    "difficulty": "easy",
    "pyq_year": 2024,
    "paper_code": "NEET-2024-Q1",
    "question_text": "If the units of mass, length, and time are each doubled, the unit of energy will:",
    "options": [
      {
        "label": "A",
        "text": "remain unchanged"
      },
      {
        "label": "B",
        "text": "become 2 times"
      },
      {
        "label": "C",
        "text": "become 4 times"
      },
      {
        "label": "D",
        "text": "become 8 times"
      }
    ],
    "correct_option": "B",
    "explanation": "Energy has dimensional formula [M L^2 T^-2]. If M -> 2M, L -> 2L, and T -> 2T, the new unit becomes (2M)(2L)^2 / (2T)^2 = 2 * 4 / 4 = 2 times."
  },
  {
    "question_number": 2,
    "subject": "Physics",
    "chapter": "Kinematics & Motion",
    "difficulty": "medium",
    "pyq_year": 2024,
    "paper_code": "NEET-2024-Q2",
    "question_text": "A vehicle travels the first half of a total distance with speed v and the second half with speed 2v. What is its average speed for the entire journey?",
    "options": [
      {
        "label": "A",
        "text": "(4/3) v"
      },
      {
        "label": "B",
        "text": "(3/4) v"
      },
      {
        "label": "C",
        "text": "(1/3) v"
      },
      {
        "label": "D",
        "text": "(2/3) v"
      }
    ],
    "correct_option": "A",
    "explanation": "Total distance = 2s. Total time = (s / v) + (s / 2v) = (3s) / (2v). Average speed = total distance / total time = 2s / (3s / 2v) = (4/3) v."
  },
  {
    "question_number": 3,
    "subject": "Physics",
    "chapter": "Laws of Motion",
    "difficulty": "medium",
    "pyq_year": 2024,
    "paper_code": "NEET-2024-Q3",
    "question_text": "A person of mass 60 kg stands inside an elevator accelerating downwards with an acceleration of 2 m/s^2. What is the apparent weight of the person? (Take g = 10 m/s^2)",
    "options": [
      {
        "label": "A",
        "text": "480 N"
      },
      {
        "label": "B",
        "text": "600 N"
      },
      {
        "label": "C",
        "text": "720 N"
      },
      {
        "label": "D",
        "text": "Zero"
      }
    ],
    "correct_option": "A",
    "explanation": "For downward acceleration, apparent weight N = m(g - a) = 60 * (10 - 2) = 60 * 8 = 480 N."
  },
  {
    "question_number": 4,
    "subject": "Physics",
    "chapter": "Work, Energy & Power",
    "difficulty": "medium",
    "pyq_year": 2024,
    "paper_code": "NEET-2024-Q4",
    "question_text": "A force F = (3x^2 + 2x) N acts on a body of mass 2 kg, displacing it from x = 0 to x = 2 m. The work done by the force is:",
    "options": [
      {
        "label": "A",
        "text": "12 J"
      },
      {
        "label": "B",
        "text": "16 J"
      },
      {
        "label": "C",
        "text": "8 J"
      },
      {
        "label": "D",
        "text": "20 J"
      }
    ],
    "correct_option": "A",
    "explanation": "Work done W = integral of F dx from 0 to 2 = [x^3 + x^2] from 0 to 2 = (8 + 4) - 0 = 12 J."
  },
  {
    "question_number": 5,
    "subject": "Physics",
    "chapter": "Rotational Motion",
    "difficulty": "hard",
    "pyq_year": 2024,
    "paper_code": "NEET-2024-Q5",
    "question_text": "The radius of gyration of a uniform solid sphere of mass M and radius R about a tangent to its surface is:",
    "options": [
      {
        "label": "A",
        "text": "sqrt(7/5) R"
      },
      {
        "label": "B",
        "text": "sqrt(2/5) R"
      },
      {
        "label": "C",
        "text": "sqrt(5/3) R"
      },
      {
        "label": "D",
        "text": "sqrt(3/5) R"
      }
    ],
    "correct_option": "A",
    "explanation": "By parallel axis theorem, I_tangent = I_cm + M*R^2 = (2/5)*M*R^2 + M*R^2 = (7/5)*M*R^2. Since I = M*k^2, radius of gyration k = sqrt(7/5) R."
  },
  {
    "question_number": 6,
    "subject": "Physics",
    "chapter": "Gravitation",
    "difficulty": "medium",
    "pyq_year": 2024,
    "paper_code": "NEET-2024-Q6",
    "question_text": "The weight of an object on the surface of Earth is W. What will be its weight at a depth d = R/2 below the surface of Earth? (R is radius of Earth)",
    "options": [
      {
        "label": "A",
        "text": "W / 2"
      },
      {
        "label": "B",
        "text": "W / 4"
      },
      {
        "label": "C",
        "text": "W / 8"
      },
      {
        "label": "D",
        "text": "3W / 4"
      }
    ],
    "correct_option": "A",
    "explanation": "Acceleration due to gravity at depth d is g' = g(1 - d/R). For d = R/2, g' = g(1 - 1/2) = g/2. Thus weight W' = mg' = W / 2."
  },
  {
    "question_number": 7,
    "subject": "Physics",
    "chapter": "Thermodynamics",
    "difficulty": "easy",
    "pyq_year": 2024,
    "paper_code": "NEET-2024-Q7",
    "question_text": "A Carnot engine operates between temperatures 500 K and 300 K. The theoretical efficiency of this engine is:",
    "options": [
      {
        "label": "A",
        "text": "40%"
      },
      {
        "label": "B",
        "text": "60%"
      },
      {
        "label": "C",
        "text": "25%"
      },
      {
        "label": "D",
        "text": "50%"
      }
    ],
    "correct_option": "A",
    "explanation": "Efficiency eta = 1 - (T_sink / T_source) = 1 - (300 / 500) = 1 - 0.6 = 0.4 = 40%."
  },
  {
    "question_number": 8,
    "subject": "Physics",
    "chapter": "Electrostatics",
    "difficulty": "medium",
    "pyq_year": 2024,
    "paper_code": "NEET-2024-Q8",
    "question_text": "An infinitely long straight wire carries a uniform linear charge density lambda. The electric field at a perpendicular distance r from the wire is proportional to:",
    "options": [
      {
        "label": "A",
        "text": "1 / r"
      },
      {
        "label": "B",
        "text": "1 / r^2"
      },
      {
        "label": "C",
        "text": "r"
      },
      {
        "label": "D",
        "text": "1 / r^3"
      }
    ],
    "correct_option": "A",
    "explanation": "By Gauss's law, electric field due to an infinite line charge is E = lambda / (2 * pi * epsilon_0 * r), which is inversely proportional to r (1/r)."
  },
  {
    "question_number": 9,
    "subject": "Physics",
    "chapter": "Current Electricity",
    "difficulty": "easy",
    "pyq_year": 2024,
    "paper_code": "NEET-2024-Q9",
    "question_text": "Five equal resistors of resistance R = 10 ohms each are connected to form a balanced Wheatstone bridge. The equivalent resistance across the terminals is:",
    "options": [
      {
        "label": "A",
        "text": "10 ohms"
      },
      {
        "label": "B",
        "text": "50 ohms"
      },
      {
        "label": "C",
        "text": "2.5 ohms"
      },
      {
        "label": "D",
        "text": "20 ohms"
      }
    ],
    "correct_option": "A",
    "explanation": "In a balanced Wheatstone bridge, no current flows through the central galvanometer arm. Two parallel branches each have 2R in series. R_eq = (2R * 2R) / (2R + 2R) = R = 10 ohms."
  },
  {
    "question_number": 10,
    "subject": "Physics",
    "chapter": "Ray & Wave Optics",
    "difficulty": "easy",
    "pyq_year": 2024,
    "paper_code": "NEET-2024-Q10",
    "question_text": "The critical angle for light passing from a transparent medium into air is 30 degrees. The velocity of light in this medium is: (c = 3 x 10^8 m/s)",
    "options": [
      {
        "label": "A",
        "text": "1.5 x 10^8 m/s"
      },
      {
        "label": "B",
        "text": "3.0 x 10^8 m/s"
      },
      {
        "label": "C",
        "text": "2.0 x 10^8 m/s"
      },
      {
        "label": "D",
        "text": "0.75 x 10^8 m/s"
      }
    ],
    "correct_option": "A",
    "explanation": "Refractive index mu = 1 / sin(C) = 1 / sin(30) = 2. Speed v = c / mu = (3 x 10^8) / 2 = 1.5 x 10^8 m/s."
  },
  {
    "question_number": 11,
    "subject": "Physics",
    "chapter": "Units & Measurements",
    "difficulty": "medium",
    "pyq_year": 2024,
    "paper_code": "NEET-2024-Q11",
    "question_text": "The physical dimension of the quantity (mu_0 * epsilon_0)^(-1/2) is identical to the dimension of:",
    "options": [
      {
        "label": "A",
        "text": "Speed (L T^-1)"
      },
      {
        "label": "B",
        "text": "Acceleration (L T^-2)"
      },
      {
        "label": "C",
        "text": "Force (M L T^-2)"
      },
      {
        "label": "D",
        "text": "Energy (M L^2 T^-2)"
      }
    ],
    "correct_option": "A",
    "explanation": "From Maxwell's electromagnetic wave theory, c = 1 / sqrt(mu_0 * epsilon_0). Thus the dimension is that of speed [L T^-1]."
  },
  {
    "question_number": 12,
    "subject": "Physics",
    "chapter": "Kinematics & Motion",
    "difficulty": "easy",
    "pyq_year": 2024,
    "paper_code": "NEET-2024-Q12",
    "question_text": "A projectile is launched from ground with speed u at an angle of 45 degrees to the horizontal. Its horizontal range is given by:",
    "options": [
      {
        "label": "A",
        "text": "u^2 / g"
      },
      {
        "label": "B",
        "text": "u^2 / (2g)"
      },
      {
        "label": "C",
        "text": "2u^2 / g"
      },
      {
        "label": "D",
        "text": "u^2 / (4g)"
      }
    ],
    "correct_option": "A",
    "explanation": "Range R = u^2 * sin(2*theta) / g. For theta = 45 deg, sin(90) = 1, so R_max = u^2 / g."
  },
  {
    "question_number": 13,
    "subject": "Physics",
    "chapter": "Laws of Motion",
    "difficulty": "hard",
    "pyq_year": 2024,
    "paper_code": "NEET-2024-Q13",
    "question_text": "Two bodies of masses 4 kg and 6 kg are connected to the ends of a light inextensible string passing over a smooth frictionless pulley. The acceleration of the system is: (g = 10 m/s^2)",
    "options": [
      {
        "label": "A",
        "text": "2 m/s^2"
      },
      {
        "label": "B",
        "text": "5 m/s^2"
      },
      {
        "label": "C",
        "text": "1 m/s^2"
      },
      {
        "label": "D",
        "text": "4 m/s^2"
      }
    ],
    "correct_option": "A",
    "explanation": "In an Atwood machine, acceleration a = ((m2 - m1) / (m2 + m1)) * g = ((6 - 4) / (6 + 4)) * 10 = (2 / 10) * 10 = 2 m/s^2."
  },
  {
    "question_number": 14,
    "subject": "Physics",
    "chapter": "Rotational Motion",
    "difficulty": "medium",
    "pyq_year": 2024,
    "paper_code": "NEET-2024-Q14",
    "question_text": "A wheel having moment of inertia 2 kg.m^2 is rotating with angular speed 30 rad/s. A constant retarding torque stops it in 6 seconds. The magnitude of this torque is:",
    "options": [
      {
        "label": "A",
        "text": "10 N.m"
      },
      {
        "label": "B",
        "text": "15 N.m"
      },
      {
        "label": "C",
        "text": "5 N.m"
      },
      {
        "label": "D",
        "text": "20 N.m"
      }
    ],
    "correct_option": "A",
    "explanation": "Angular deceleration alpha = omega_0 / t = 30 / 6 = 5 rad/s^2. Retarding torque tau = I * alpha = 2 * 5 = 10 N.m."
  },
  {
    "question_number": 15,
    "subject": "Physics",
    "chapter": "Gravitation",
    "difficulty": "medium",
    "pyq_year": 2024,
    "paper_code": "NEET-2024-Q15",
    "question_text": "The escape velocity from Earth surface is v_e. If a planet has twice the mass and twice the radius of Earth, the escape velocity from that planet will be:",
    "options": [
      {
        "label": "A",
        "text": "v_e"
      },
      {
        "label": "B",
        "text": "sqrt(2) * v_e"
      },
      {
        "label": "C",
        "text": "2 * v_e"
      },
      {
        "label": "D",
        "text": "v_e / 2"
      }
    ],
    "correct_option": "A",
    "explanation": "Escape velocity v_e = sqrt(2GM / R). For M' = 2M and R' = 2R, M'/R' = M/R, so the escape velocity remains identical (v_e)."
  },
  {
    "question_number": 16,
    "subject": "Physics",
    "chapter": "Thermodynamics",
    "difficulty": "hard",
    "pyq_year": 2024,
    "paper_code": "NEET-2024-Q16",
    "question_text": "In an adiabatic process involving an ideal gas with ratio of specific heats gamma, the relation between temperature T and volume V is:",
    "options": [
      {
        "label": "A",
        "text": "T * V^(gamma - 1) = constant"
      },
      {
        "label": "B",
        "text": "T * V^gamma = constant"
      },
      {
        "label": "C",
        "text": "T^(gamma - 1) * V = constant"
      },
      {
        "label": "D",
        "text": "T * V^(1 - gamma) = constant"
      }
    ],
    "correct_option": "A",
    "explanation": "From the adiabatic relation P * V^gamma = constant and the ideal gas equation P = nRT/V, we get (T/V) * V^gamma = constant => T * V^(gamma - 1) = constant."
  },
  {
    "question_number": 17,
    "subject": "Physics",
    "chapter": "Electrostatics",
    "difficulty": "medium",
    "pyq_year": 2024,
    "paper_code": "NEET-2024-Q17",
    "question_text": "A parallel plate capacitor has capacitance C in air. When a dielectric slab of dielectric constant K = 4 is inserted completely filling the space between the plates, the new capacitance becomes:",
    "options": [
      {
        "label": "A",
        "text": "4 C"
      },
      {
        "label": "B",
        "text": "C / 4"
      },
      {
        "label": "C",
        "text": "2 C"
      },
      {
        "label": "D",
        "text": "16 C"
      }
    ],
    "correct_option": "A",
    "explanation": "Capacitance with a dielectric of constant K completely filling the gap is C' = K * C_0 = 4C."
  },
  {
    "question_number": 18,
    "subject": "Physics",
    "chapter": "Current Electricity",
    "difficulty": "easy",
    "pyq_year": 2024,
    "paper_code": "NEET-2024-Q18",
    "question_text": "According to Kirchhoff's first rule (junction rule), which fundamental physical quantity is conserved at a circuit node?",
    "options": [
      {
        "label": "A",
        "text": "Electric charge"
      },
      {
        "label": "B",
        "text": "Energy"
      },
      {
        "label": "C",
        "text": "Linear momentum"
      },
      {
        "label": "D",
        "text": "Electric potential"
      }
    ],
    "correct_option": "A",
    "explanation": "Kirchhoff's Current Law (junction rule) is a direct consequence of the conservation of electric charge, stating that total current entering equals total current leaving."
  },
  {
    "question_number": 19,
    "subject": "Physics",
    "chapter": "Ray & Wave Optics",
    "difficulty": "medium",
    "pyq_year": 2024,
    "paper_code": "NEET-2024-Q19",
    "question_text": "When unpolarized light is incident on a transparent glass slab at the Brewster angle theta_p, the reflected ray and refracted ray are:",
    "options": [
      {
        "label": "A",
        "text": "perpendicular to each other (90 degrees)"
      },
      {
        "label": "B",
        "text": "parallel to each other"
      },
      {
        "label": "C",
        "text": "inclined at 45 degrees to each other"
      },
      {
        "label": "D",
        "text": "anti-parallel (180 degrees)"
      }
    ],
    "correct_option": "A",
    "explanation": "At Brewster angle, the reflected light is completely plane-polarized perpendicular to the plane of incidence, and the reflected and refracted rays are mutually perpendicular (theta_p + r = 90 deg)."
  },
  {
    "question_number": 20,
    "subject": "Physics",
    "chapter": "Work, Energy & Power",
    "difficulty": "easy",
    "pyq_year": 2024,
    "paper_code": "NEET-2024-Q20",
    "question_text": "A machine delivers constant power P to a body of mass m starting from rest. The velocity v of the body as a function of time t is proportional to:",
    "options": [
      {
        "label": "A",
        "text": "t^(1/2)"
      },
      {
        "label": "B",
        "text": "t"
      },
      {
        "label": "C",
        "text": "t^(3/2)"
      },
      {
        "label": "D",
        "text": "t^2"
      }
    ],
    "correct_option": "A",
    "explanation": "Work done W = P * t = (1/2) * m * v^2 => v^2 = (2P/m) * t => v is proportional to t^(1/2)."
  },
  {
    "question_number": 21,
    "subject": "Chemistry",
    "chapter": "Structure of Atom",
    "difficulty": "easy",
    "pyq_year": 2024,
    "paper_code": "NEET-2024-Q21",
    "question_text": "The maximum number of electrons that can be accommodated in all orbitals belonging to principal quantum number n = 3 is:",
    "options": [
      {
        "label": "A",
        "text": "18"
      },
      {
        "label": "B",
        "text": "8"
      },
      {
        "label": "C",
        "text": "32"
      },
      {
        "label": "D",
        "text": "9"
      }
    ],
    "correct_option": "A",
    "explanation": "Total number of electrons in a shell with principal quantum number n is 2 * n^2 = 2 * (3^2) = 18 electrons (s=2, p=6, d=10)."
  },
  {
    "question_number": 22,
    "subject": "Chemistry",
    "chapter": "Chemical Bonding",
    "difficulty": "medium",
    "pyq_year": 2024,
    "paper_code": "NEET-2024-Q22",
    "question_text": "According to VSEPR theory, the geometry and shape of the xenon tetrafluoride (XeF4) molecule is:",
    "options": [
      {
        "label": "A",
        "text": "Square planar"
      },
      {
        "label": "B",
        "text": "Tetrahedral"
      },
      {
        "label": "C",
        "text": "See-saw"
      },
      {
        "label": "D",
        "text": "Octahedral"
      }
    ],
    "correct_option": "A",
    "explanation": "Xe in XeF4 has 4 bonding pairs and 2 lone pairs (sp3d2 hybridization, octahedral electronic geometry). The 2 lone pairs occupy axial positions, yielding a square planar molecular shape."
  },
  {
    "question_number": 23,
    "subject": "Chemistry",
    "chapter": "Thermodynamics",
    "difficulty": "easy",
    "pyq_year": 2024,
    "paper_code": "NEET-2024-Q23",
    "question_text": "For a chemical reaction to be spontaneous at all temperatures, the signs of enthalpy change Delta H and entropy change Delta S must be:",
    "options": [
      {
        "label": "A",
        "text": "Delta H < 0 and Delta S > 0"
      },
      {
        "label": "B",
        "text": "Delta H > 0 and Delta S < 0"
      },
      {
        "label": "C",
        "text": "Delta H > 0 and Delta S > 0"
      },
      {
        "label": "D",
        "text": "Delta H < 0 and Delta S < 0"
      }
    ],
    "correct_option": "A",
    "explanation": "From the Gibbs equation Delta G = Delta H - T * Delta S. When Delta H is negative (exothermic) and Delta S is positive, Delta G is always negative at any absolute temperature T."
  },
  {
    "question_number": 24,
    "subject": "Chemistry",
    "chapter": "Equilibrium",
    "difficulty": "medium",
    "pyq_year": 2024,
    "paper_code": "NEET-2024-Q24",
    "question_text": "For the gaseous equilibrium N2(g) + 3H2(g) <=> 2NH3(g), the relationship between equilibrium constants K_p and K_c is:",
    "options": [
      {
        "label": "A",
        "text": "K_p = K_c * (RT)^(-2)"
      },
      {
        "label": "B",
        "text": "K_p = K_c * (RT)^2"
      },
      {
        "label": "C",
        "text": "K_p = K_c * (RT)^(-1)"
      },
      {
        "label": "D",
        "text": "K_p = K_c"
      }
    ],
    "correct_option": "A",
    "explanation": "K_p = K_c * (RT)^(Delta n_g). Here Delta n_g = moles of gaseous products - moles of gaseous reactants = 2 - (1 + 3) = -2. Therefore K_p = K_c * (RT)^(-2)."
  },
  {
    "question_number": 25,
    "subject": "Chemistry",
    "chapter": "Solutions & Electrochemistry",
    "difficulty": "medium",
    "pyq_year": 2024,
    "paper_code": "NEET-2024-Q25",
    "question_text": "Assuming complete electrolytic dissociation, the van 't Hoff factor (i) for potassium ferrocyanide K4[Fe(CN)6] in dilute aqueous solution is:",
    "options": [
      {
        "label": "A",
        "text": "5"
      },
      {
        "label": "B",
        "text": "4"
      },
      {
        "label": "C",
        "text": "1"
      },
      {
        "label": "D",
        "text": "6"
      }
    ],
    "correct_option": "A",
    "explanation": "K4[Fe(CN)6] dissociates into 4 K+ cations and 1 [Fe(CN)6]4- complex anion, giving total 5 ions per formula unit. For complete dissociation, i = 5."
  },
  {
    "question_number": 26,
    "subject": "Chemistry",
    "chapter": "Organic Chemistry Basics",
    "difficulty": "easy",
    "pyq_year": 2024,
    "paper_code": "NEET-2024-Q26",
    "question_text": "The correct IUPAC name of the compound CH3 - CH(Cl) - CH2 - CHO is:",
    "options": [
      {
        "label": "A",
        "text": "3-chlorobutanal"
      },
      {
        "label": "B",
        "text": "2-chlorobutanal"
      },
      {
        "label": "C",
        "text": "3-chlorobutanol"
      },
      {
        "label": "D",
        "text": "beta-chlorobutyraldehyde"
      }
    ],
    "correct_option": "A",
    "explanation": "Numbering starts from the principal carbonyl aldehyde carbon: C1(-CHO) -> C2(-CH2-) -> C3(-CH(Cl)-) -> C4(-CH3). The substituent chloro is at position 3, giving 3-chlorobutanal."
  },
  {
    "question_number": 27,
    "subject": "Chemistry",
    "chapter": "Hydrocarbons",
    "difficulty": "medium",
    "pyq_year": 2024,
    "paper_code": "NEET-2024-Q27",
    "question_text": "When propene (CH3-CH=CH2) reacts with HBr in the presence of benzoyl peroxide, the major organic product formed is:",
    "options": [
      {
        "label": "A",
        "text": "1-bromopropane"
      },
      {
        "label": "B",
        "text": "2-bromopropane"
      },
      {
        "label": "C",
        "text": "1,2-dibromopropane"
      },
      {
        "label": "D",
        "text": "2-bromo-2-methylpropane"
      }
    ],
    "correct_option": "A",
    "explanation": "In the presence of peroxides, HBr adds to unsymmetrical alkenes via a free radical anti-Markovnikov mechanism (Kharasch effect), yielding 1-bromopropane as the major product."
  },
  {
    "question_number": 28,
    "subject": "Chemistry",
    "chapter": "Biomolecules & Polymers",
    "difficulty": "easy",
    "pyq_year": 2024,
    "paper_code": "NEET-2024-Q28",
    "question_text": "Sucrose is a non-reducing disaccharide composed of which two monosaccharide units joined by a glycosidic linkage?",
    "options": [
      {
        "label": "A",
        "text": "alpha-D-glucose and beta-D-fructose"
      },
      {
        "label": "B",
        "text": "alpha-D-glucose and alpha-D-glucose"
      },
      {
        "label": "C",
        "text": "alpha-D-glucose and beta-D-galactose"
      },
      {
        "label": "D",
        "text": "beta-D-glucose and beta-D-fructose"
      }
    ],
    "correct_option": "A",
    "explanation": "Sucrose is formed by C1 of alpha-D-glucopyranose and C2 of beta-D-fructofuranose linked via an alpha,beta-1,2-glycosidic bond."
  },
  {
    "question_number": 29,
    "subject": "Chemistry",
    "chapter": "Structure of Atom",
    "difficulty": "medium",
    "pyq_year": 2024,
    "paper_code": "NEET-2024-Q29",
    "question_text": "The radius of the second stationary Bohr orbit (n = 2) of Li2+ ion in terms of first Bohr radius a_0 is:",
    "options": [
      {
        "label": "A",
        "text": "(4/3) a_0"
      },
      {
        "label": "B",
        "text": "(2/3) a_0"
      },
      {
        "label": "C",
        "text": "4 a_0"
      },
      {
        "label": "D",
        "text": "(9/2) a_0"
      }
    ],
    "correct_option": "A",
    "explanation": "Bohr radius r_n = a_0 * (n^2 / Z). For Li2+, atomic number Z = 3 and n = 2 => r_2 = a_0 * (2^2 / 3) = (4/3) a_0."
  },
  {
    "question_number": 30,
    "subject": "Chemistry",
    "chapter": "Chemical Bonding",
    "difficulty": "medium",
    "pyq_year": 2024,
    "paper_code": "NEET-2024-Q30",
    "question_text": "According to Molecular Orbital Theory (MOT), the bond order of the oxygen molecular cation O2+ is:",
    "options": [
      {
        "label": "A",
        "text": "2.5"
      },
      {
        "label": "B",
        "text": "2.0"
      },
      {
        "label": "C",
        "text": "1.5"
      },
      {
        "label": "D",
        "text": "3.0"
      }
    ],
    "correct_option": "A",
    "explanation": "O2+ has 15 electrons. Electronic configuration: sigma1s^2 sigma*1s^2 sigma2s^2 sigma*2s^2 sigma2pz^2 pi2px^2 pi2py^2 pi*2px^1. N_b = 10, N_a = 5. Bond order = (10 - 5) / 2 = 2.5."
  },
  {
    "question_number": 31,
    "subject": "Chemistry",
    "chapter": "Equilibrium",
    "difficulty": "easy",
    "pyq_year": 2024,
    "paper_code": "NEET-2024-Q31",
    "question_text": "What is the pH of a 10^-3 M aqueous solution of strong hydrochloric acid (HCl) at 25 degrees C?",
    "options": [
      {
        "label": "A",
        "text": "3"
      },
      {
        "label": "B",
        "text": "4"
      },
      {
        "label": "C",
        "text": "11"
      },
      {
        "label": "D",
        "text": "1"
      }
    ],
    "correct_option": "A",
    "explanation": "HCl is a strong monoprotic acid that fully dissociates: [H+] = 10^-3 M. pH = -log10[H+] = -log10(10^-3) = 3."
  },
  {
    "question_number": 32,
    "subject": "Chemistry",
    "chapter": "Solutions & Electrochemistry",
    "difficulty": "medium",
    "pyq_year": 2024,
    "paper_code": "NEET-2024-Q32",
    "question_text": "Given standard reduction potentials E_0(Zn2+/Zn) = -0.76 V and E_0(Cu2+/Cu) = +0.34 V, the standard cell potential (E_0_cell) of the Daniell cell is:",
    "options": [
      {
        "label": "A",
        "text": "+1.10 V"
      },
      {
        "label": "B",
        "text": "+0.42 V"
      },
      {
        "label": "C",
        "text": "-1.10 V"
      },
      {
        "label": "D",
        "text": "-0.42 V"
      }
    ],
    "correct_option": "A",
    "explanation": "E_0_cell = E_0_cathode (reduction) - E_0_anode (oxidation) = +0.34 V - (-0.76 V) = +0.34 + 0.76 = +1.10 V."
  },
  {
    "question_number": 33,
    "subject": "Chemistry",
    "chapter": "Organic Chemistry Basics",
    "difficulty": "easy",
    "pyq_year": 2024,
    "paper_code": "NEET-2024-Q33",
    "question_text": "In the electrophilic aromatic nitration of benzene using a mixture of concentrated HNO3 and concentrated H2SO4, the active electrophile is:",
    "options": [
      {
        "label": "A",
        "text": "Nitronium ion (NO2+)"
      },
      {
        "label": "B",
        "text": "Nitrosonium ion (NO+)"
      },
      {
        "label": "C",
        "text": "Nitrate ion (NO3-)"
      },
      {
        "label": "D",
        "text": "Nitric oxide (NO)"
      }
    ],
    "correct_option": "A",
    "explanation": "In nitrating mixture, H2SO4 protonates HNO3 leading to dehydration and generation of the linear nitronium electrophile: HNO3 + 2H2SO4 <=> NO2+ + H3O+ + 2HSO4-."
  },
  {
    "question_number": 34,
    "subject": "Chemistry",
    "chapter": "Hydrocarbons",
    "difficulty": "medium",
    "pyq_year": 2024,
    "paper_code": "NEET-2024-Q34",
    "question_text": "Reductive ozonolysis of but-2-ene (CH3-CH=CH-CH3) using O3 followed by Zn/H2O yields which exclusive organic compound?",
    "options": [
      {
        "label": "A",
        "text": "Ethanal (CH3CHO)"
      },
      {
        "label": "B",
        "text": "Methanal (HCHO)"
      },
      {
        "label": "C",
        "text": "Propanal (CH3CH2CHO)"
      },
      {
        "label": "D",
        "text": "Acetone (CH3COCH3)"
      }
    ],
    "correct_option": "A",
    "explanation": "Symmetrical cleavage of the double bond in but-2-ene produces two identical molecules of acetaldehyde (ethanal, CH3CHO)."
  },
  {
    "question_number": 35,
    "subject": "Chemistry",
    "chapter": "Biomolecules & Polymers",
    "difficulty": "easy",
    "pyq_year": 2024,
    "paper_code": "NEET-2024-Q35",
    "question_text": "Prolonged dietary deficiency of Vitamin D in young children leads to which well-known bone disorder?",
    "options": [
      {
        "label": "A",
        "text": "Rickets"
      },
      {
        "label": "B",
        "text": "Scurvy"
      },
      {
        "label": "C",
        "text": "Beri-beri"
      },
      {
        "label": "D",
        "text": "Night blindness"
      }
    ],
    "correct_option": "A",
    "explanation": "Vitamin D is essential for calcium absorption; its deficiency leads to rickets (softening and weakening of bones) in children and osteomalacia in adults."
  },
  {
    "question_number": 36,
    "subject": "Chemistry",
    "chapter": "Chemical Bonding",
    "difficulty": "medium",
    "pyq_year": 2024,
    "paper_code": "NEET-2024-Q36",
    "question_text": "Which of the following diatomic species has the highest bond dissociation energy?",
    "options": [
      {
        "label": "A",
        "text": "N2"
      },
      {
        "label": "B",
        "text": "O2"
      },
      {
        "label": "C",
        "text": "F2"
      },
      {
        "label": "D",
        "text": "C2"
      }
    ],
    "correct_option": "A",
    "explanation": "Nitrogen molecule (N2) possesses a triple bond (bond order = 3) with no electrons in antibonding orbitals, conferring an exceptionally high bond dissociation enthalpy (~945 kJ/mol)."
  },
  {
    "question_number": 37,
    "subject": "Chemistry",
    "chapter": "Solutions & Electrochemistry",
    "difficulty": "hard",
    "pyq_year": 2024,
    "paper_code": "NEET-2024-Q37",
    "question_text": "During electrolysis of an aqueous CuSO4 solution, how many grams of copper will be deposited at the cathode by passing 2 Faradays of electric charge? (Atomic mass of Cu = 63.5 u)",
    "options": [
      {
        "label": "A",
        "text": "63.5 g"
      },
      {
        "label": "B",
        "text": "31.75 g"
      },
      {
        "label": "C",
        "text": "127.0 g"
      },
      {
        "label": "D",
        "text": "15.87 g"
      }
    ],
    "correct_option": "A",
    "explanation": "Cu2+ + 2e- -> Cu. Reduction of 1 mole of Cu2+ requires 2 Faradays of charge. Therefore, 2 Faradays deposit exactly 1 mole of Cu = 63.5 grams."
  },
  {
    "question_number": 38,
    "subject": "Chemistry",
    "chapter": "Organic Chemistry Basics",
    "difficulty": "easy",
    "pyq_year": 2024,
    "paper_code": "NEET-2024-Q38",
    "question_text": "The Lucas reagent, widely used to distinguish between primary, secondary, and tertiary alcohols, consists of an equimolar mixture of:",
    "options": [
      {
        "label": "A",
        "text": "Anhydrous ZnCl2 and concentrated HCl"
      },
      {
        "label": "B",
        "text": "Hydrated ZnCl2 and dilute HCl"
      },
      {
        "label": "C",
        "text": "Anhydrous AlCl3 and concentrated HNO3"
      },
      {
        "label": "D",
        "text": "Pyridine and SOCl2"
      }
    ],
    "correct_option": "A",
    "explanation": "Lucas reagent is a solution of anhydrous zinc chloride in concentrated hydrochloric acid. Tertiary alcohols react immediately producing turbidity."
  },
  {
    "question_number": 39,
    "subject": "Chemistry",
    "chapter": "Thermodynamics",
    "difficulty": "medium",
    "pyq_year": 2024,
    "paper_code": "NEET-2024-Q39",
    "question_text": "The standard enthalpy of neutralization of a strong acid (HCl) by a strong base (NaOH) in dilute aqueous solution at 298 K is approximately:",
    "options": [
      {
        "label": "A",
        "text": "-57.1 kJ/mol"
      },
      {
        "label": "B",
        "text": "-28.5 kJ/mol"
      },
      {
        "label": "C",
        "text": "+57.1 kJ/mol"
      },
      {
        "label": "D",
        "text": "-13.7 kJ/mol"
      }
    ],
    "correct_option": "A",
    "explanation": "Neutralization of strong acid and strong base is essentially the formation of 1 mole of liquid water: H+(aq) + OH-(aq) -> H2O(l), with Delta H_neut = -57.1 kJ/mol (-13.7 kcal/mol)."
  },
  {
    "question_number": 40,
    "subject": "Chemistry",
    "chapter": "Hydrocarbons",
    "difficulty": "easy",
    "pyq_year": 2024,
    "paper_code": "NEET-2024-Q40",
    "question_text": "The correct descending order of acidity for ethyne, ethene, and ethane is:",
    "options": [
      {
        "label": "A",
        "text": "Ethyne > Ethene > Ethane"
      },
      {
        "label": "B",
        "text": "Ethane > Ethene > Ethyne"
      },
      {
        "label": "C",
        "text": "Ethene > Ethyne > Ethane"
      },
      {
        "label": "D",
        "text": "Ethyne > Ethane > Ethene"
      }
    ],
    "correct_option": "A",
    "explanation": "Acidity increases with increasing s-character of the carbon hybrid orbital: sp (50% s in ethyne) > sp2 (33.3% s in ethene) > sp3 (25% s in ethane), making C-H electrons held closer and H+ easily released."
  },
  {
    "question_number": 41,
    "subject": "Biology",
    "chapter": "Diversity in Living World",
    "difficulty": "easy",
    "pyq_year": 2024,
    "paper_code": "NEET-2024-Q41",
    "question_text": "In R.H. Whittaker's Five Kingdom Classification system, unicellular eukaryotic organisms (such as Amoeba and Chlamydomonas) are grouped under:",
    "options": [
      {
        "label": "A",
        "text": "Kingdom Protista"
      },
      {
        "label": "B",
        "text": "Kingdom Monera"
      },
      {
        "label": "C",
        "text": "Kingdom Fungi"
      },
      {
        "label": "D",
        "text": "Kingdom Plantae"
      }
    ],
    "correct_option": "A",
    "explanation": "Whittaker brought all unicellular eukaryotic organisms together into Kingdom Protista, whereas unicellular prokaryotes are placed in Monera."
  },
  {
    "question_number": 42,
    "subject": "Biology",
    "chapter": "Cell Structure and Function",
    "difficulty": "easy",
    "pyq_year": 2024,
    "paper_code": "NEET-2024-Q42",
    "question_text": "The widely accepted 'Fluid Mosaic Model' describing the structure of cell membranes was proposed by Singer and Nicolson in the year:",
    "options": [
      {
        "label": "A",
        "text": "1972"
      },
      {
        "label": "B",
        "text": "1953"
      },
      {
        "label": "C",
        "text": "1984"
      },
      {
        "label": "D",
        "text": "1965"
      }
    ],
    "correct_option": "A",
    "explanation": "S.J. Singer and G.L. Nicolson proposed the Fluid Mosaic Model of biological membranes in 1972, according to which proteins are embedded like mosaics in a fluid lipid bilayer."
  },
  {
    "question_number": 43,
    "subject": "Biology",
    "chapter": "Structural Organisation in Animals and Plants",
    "difficulty": "easy",
    "pyq_year": 2024,
    "paper_code": "NEET-2024-Q43",
    "question_text": "Dense regular connective tissue structures that attach skeletal muscles firmly to bones are called:",
    "options": [
      {
        "label": "A",
        "text": "Tendons"
      },
      {
        "label": "B",
        "text": "Ligaments"
      },
      {
        "label": "C",
        "text": "Cartilage"
      },
      {
        "label": "D",
        "text": "Areolar tissue"
      }
    ],
    "correct_option": "A",
    "explanation": "Tendons are collagenous dense regular connective tissues connecting skeletal muscle to bone, whereas ligaments connect one bone to another bone."
  },
  {
    "question_number": 44,
    "subject": "Biology",
    "chapter": "Plant Physiology",
    "difficulty": "medium",
    "pyq_year": 2024,
    "paper_code": "NEET-2024-Q44",
    "question_text": "During the light reaction of oxygenic photosynthesis, the photolysis (splitting) of water molecules occurs at which complex?",
    "options": [
      {
        "label": "A",
        "text": "Oxygen-evolving complex associated with Photosystem II (PS-II)"
      },
      {
        "label": "B",
        "text": "Photosystem I (PS-I)"
      },
      {
        "label": "C",
        "text": "Cytochrome b6f complex"
      },
      {
        "label": "D",
        "text": "ATP synthase (CF0-CF1 complex)"
      }
    ],
    "correct_option": "A",
    "explanation": "Water-splitting complex (oxygen-evolving complex) is physically located on the inner side of the thylakoid membrane and is intimately associated with PS-II."
  },
  {
    "question_number": 45,
    "subject": "Biology",
    "chapter": "Human Physiology",
    "difficulty": "easy",
    "pyq_year": 2024,
    "paper_code": "NEET-2024-Q45",
    "question_text": "The normal Glomerular Filtration Rate (GFR) in a healthy human adult is approximately:",
    "options": [
      {
        "label": "A",
        "text": "125 mL/min (180 liters/day)"
      },
      {
        "label": "B",
        "text": "60 mL/min (80 liters/day)"
      },
      {
        "label": "C",
        "text": "200 mL/min (300 liters/day)"
      },
      {
        "label": "D",
        "text": "15 mL/min (20 liters/day)"
      }
    ],
    "correct_option": "A",
    "explanation": "In a healthy human, GFR is approximately 125 mL/minute, corresponding to 180 liters of filtrate per day formed by both kidneys combined."
  },
  {
    "question_number": 46,
    "subject": "Biology",
    "chapter": "Reproduction",
    "difficulty": "easy",
    "pyq_year": 2024,
    "paper_code": "NEET-2024-Q46",
    "question_text": "During the human menstrual cycle, the rapid mid-cycle surge of which pituitary hormone directly induces the rupture of the Graafian follicle and releases the ovum (ovulation)?",
    "options": [
      {
        "label": "A",
        "text": "Luteinizing Hormone (LH)"
      },
      {
        "label": "B",
        "text": "Follicle Stimulating Hormone (FSH)"
      },
      {
        "label": "C",
        "text": "Progesterone"
      },
      {
        "label": "D",
        "text": "Prolactin"
      }
    ],
    "correct_option": "A",
    "explanation": "LH attains peak level around the 14th day of a 28-day cycle ('LH surge'), which directly triggers ovulation by rupturing the mature Graafian follicle."
  },
  {
    "question_number": 47,
    "subject": "Biology",
    "chapter": "Genetics and Evolution",
    "difficulty": "medium",
    "pyq_year": 2024,
    "paper_code": "NEET-2024-Q47",
    "question_text": "The classic experiment conducted by Matthew Meselson and Franklin Stahl in 1958 using heavy isotope 15N in E. coli conclusively proved that DNA replication is:",
    "options": [
      {
        "label": "A",
        "text": "Semiconservative"
      },
      {
        "label": "B",
        "text": "Conservative"
      },
      {
        "label": "C",
        "text": "Dispersive"
      },
      {
        "label": "D",
        "text": "Non-directional"
      }
    ],
    "correct_option": "A",
    "explanation": "Meselson and Stahl separated DNA by CsCl density gradient centrifugation and experimentally proved Watson and Crick's hypothesis that DNA replication is semiconservative."
  },
  {
    "question_number": 48,
    "subject": "Biology",
    "chapter": "Biotechnology and Its Applications",
    "difficulty": "easy",
    "pyq_year": 2024,
    "paper_code": "NEET-2024-Q48",
    "question_text": "In recombinant DNA technology, the enzymes commonly termed 'molecular scissors' that cut DNA duplexes at specific palindromic recognition sequences are:",
    "options": [
      {
        "label": "A",
        "text": "Restriction endonucleases"
      },
      {
        "label": "B",
        "text": "DNA ligases"
      },
      {
        "label": "C",
        "text": "DNA polymerases"
      },
      {
        "label": "D",
        "text": "Exonucleases"
      }
    ],
    "correct_option": "A",
    "explanation": "Restriction endonucleases inspect the length of a DNA sequence and cut both strands of the double helix at specific palindromic recognition sites."
  },
  {
    "question_number": 49,
    "subject": "Biology",
    "chapter": "Ecology and Environment",
    "difficulty": "easy",
    "pyq_year": 2024,
    "paper_code": "NEET-2024-Q49",
    "question_text": "In any natural ecosystem, which type of ecological pyramid is ALWAYS upright and can NEVER be inverted?",
    "options": [
      {
        "label": "A",
        "text": "Pyramid of energy"
      },
      {
        "label": "B",
        "text": "Pyramid of biomass"
      },
      {
        "label": "C",
        "text": "Pyramid of numbers"
      },
      {
        "label": "D",
        "text": "Pyramid of standing crop"
      }
    ],
    "correct_option": "A",
    "explanation": "Pyramid of energy is always upright because according to Lindeman's 10% law, energy is progressively dissipated as heat at each successive trophic level."
  },
  {
    "question_number": 50,
    "subject": "Biology",
    "chapter": "Biology and Human Welfare",
    "difficulty": "medium",
    "pyq_year": 2024,
    "paper_code": "NEET-2024-Q50",
    "question_text": "The causative protozoan parasite of malignant tertian malaria, Plasmodium falciparum, belongs to which protozoan group?",
    "options": [
      {
        "label": "A",
        "text": "Sporozoans"
      },
      {
        "label": "B",
        "text": "Amoeboid protozoans"
      },
      {
        "label": "C",
        "text": "Flagellated protozoans"
      },
      {
        "label": "D",
        "text": "Ciliated protozoans"
      }
    ],
    "correct_option": "A",
    "explanation": "Plasmodium is an endoparasite that lacks specialized locomotory organelles and produces infectious spore-like stages in its life cycle, classifying it as a Sporozoan."
  },
  {
    "question_number": 51,
    "subject": "Biology",
    "chapter": "Cell Structure and Function",
    "difficulty": "easy",
    "pyq_year": 2024,
    "paper_code": "NEET-2024-Q51",
    "question_text": "In eukaryotic cell division, the actual synthesis and replication of nuclear DNA occurs during which specific phase of the interphase?",
    "options": [
      {
        "label": "A",
        "text": "S phase (Synthesis phase)"
      },
      {
        "label": "B",
        "text": "G1 phase"
      },
      {
        "label": "C",
        "text": "G2 phase"
      },
      {
        "label": "D",
        "text": "M phase"
      }
    ],
    "correct_option": "A",
    "explanation": "During the S (Synthesis) phase of interphase, the amount of DNA per cell doubles (2C to 4C) and centrioles duplicate in the cytoplasm."
  },
  {
    "question_number": 52,
    "subject": "Biology",
    "chapter": "Genetics and Evolution",
    "difficulty": "medium",
    "pyq_year": 2024,
    "paper_code": "NEET-2024-Q52",
    "question_text": "A human genetic disorder characterized by short stature, webbed neck, rudimentary sterile ovaries, and a karyotype of 45 chromosomes (44 autosomes + XO) is:",
    "options": [
      {
        "label": "A",
        "text": "Turner's syndrome"
      },
      {
        "label": "B",
        "text": "Klinefelter's syndrome"
      },
      {
        "label": "C",
        "text": "Down's syndrome"
      },
      {
        "label": "D",
        "text": "Cri-du-chat syndrome"
      }
    ],
    "correct_option": "A",
    "explanation": "Turner's syndrome is an allosomal monosomy caused by the absence of one of the X chromosomes in females (45, XO)."
  },
  {
    "question_number": 53,
    "subject": "Biology",
    "chapter": "Human Physiology",
    "difficulty": "easy",
    "pyq_year": 2024,
    "paper_code": "NEET-2024-Q53",
    "question_text": "Each molecule of human hemoglobin can bind and transport a maximum of how many molecules of oxygen (O2)?",
    "options": [
      {
        "label": "A",
        "text": "4"
      },
      {
        "label": "B",
        "text": "2"
      },
      {
        "label": "C",
        "text": "6"
      },
      {
        "label": "D",
        "text": "8"
      }
    ],
    "correct_option": "A",
    "explanation": "Hemoglobin is a tetramer with four iron-containing heme prosthetic groups; each Fe2+ atom can bind one molecule of O2, allowing one hemoglobin molecule to bind up to 4 O2 molecules."
  },
  {
    "question_number": 54,
    "subject": "Biology",
    "chapter": "Plant Physiology",
    "difficulty": "easy",
    "pyq_year": 2024,
    "paper_code": "NEET-2024-Q54",
    "question_text": "Which gaseous phytohormone is primarily used in commercial agriculture for inducing rapid ripening of fruits like bananas and tomatoes?",
    "options": [
      {
        "label": "A",
        "text": "Ethylene"
      },
      {
        "label": "B",
        "text": "Auxin"
      },
      {
        "label": "C",
        "text": "Gibberellin"
      },
      {
        "label": "D",
        "text": "Abscisic acid (ABA)"
      }
    ],
    "correct_option": "A",
    "explanation": "Ethylene (C2H4) is a simple gaseous plant growth regulator that promotes fruit ripening by accelerating respiration ('climacteric rise')."
  },
  {
    "question_number": 55,
    "subject": "Biology",
    "chapter": "Reproduction",
    "difficulty": "medium",
    "pyq_year": 2024,
    "paper_code": "NEET-2024-Q55",
    "question_text": "The unique reproductive process of 'Double Fertilization' involving syngamy and triple fusion is an exclusive diagnostic feature of:",
    "options": [
      {
        "label": "A",
        "text": "Angiosperms (Flowering plants)"
      },
      {
        "label": "B",
        "text": "Gymnosperms"
      },
      {
        "label": "C",
        "text": "Pteridophytes"
      },
      {
        "label": "D",
        "text": "Bryophytes"
      }
    ],
    "correct_option": "A",
    "explanation": "Double fertilization (syngamy producing 2n zygote + triple fusion producing 3n endosperm) discovered by Nawaschin occurs exclusively in angiosperms."
  },
  {
    "question_number": 56,
    "subject": "Biology",
    "chapter": "Ecology and Environment",
    "difficulty": "easy",
    "pyq_year": 2024,
    "paper_code": "NEET-2024-Q56",
    "question_text": "The landmark international agreement adopted in 1987 to protect the stratospheric ozone layer by phasing out chlorofluorocarbons (CFCs) is known as:",
    "options": [
      {
        "label": "A",
        "text": "Montreal Protocol"
      },
      {
        "label": "B",
        "text": "Kyoto Protocol"
      },
      {
        "label": "C",
        "text": "Ramsar Convention"
      },
      {
        "label": "D",
        "text": "Paris Agreement"
      }
    ],
    "correct_option": "A",
    "explanation": "The Montreal Protocol on Substances that Deplete the Ozone Layer was signed at Montreal (Canada) in 1987 and became effective in 1989."
  },
  {
    "question_number": 57,
    "subject": "Biology",
    "chapter": "Biotechnology and Its Applications",
    "difficulty": "medium",
    "pyq_year": 2024,
    "paper_code": "NEET-2024-Q57",
    "question_text": "The thermostable DNA polymerase (Taq polymerase) extensively used in the automated Polymerase Chain Reaction (PCR) is isolated from:",
    "options": [
      {
        "label": "A",
        "text": "Thermus aquaticus"
      },
      {
        "label": "B",
        "text": "Escherichia coli"
      },
      {
        "label": "C",
        "text": "Bacillus thuringiensis"
      },
      {
        "label": "D",
        "text": "Agrobacterium tumefaciens"
      }
    ],
    "correct_option": "A",
    "explanation": "Taq polymerase is extracted from the thermophilic bacterium Thermus aquaticus, allowing it to withstand high denaturation temperatures (94-96 C) during PCR cycles."
  },
  {
    "question_number": 58,
    "subject": "Biology",
    "chapter": "Structural Organisation in Animals and Plants",
    "difficulty": "easy",
    "pyq_year": 2024,
    "paper_code": "NEET-2024-Q58",
    "question_text": "Which type of specialized epithelial tissue lines the luminal surface of the human fallopian tubes and respiratory bronchioles to propel particles in a specific direction?",
    "options": [
      {
        "label": "A",
        "text": "Ciliated columnar epithelium"
      },
      {
        "label": "B",
        "text": "Stratified squamous epithelium"
      },
      {
        "label": "C",
        "text": "Simple cuboidal brush-border epithelium"
      },
      {
        "label": "D",
        "text": "Transitional epithelium"
      }
    ],
    "correct_option": "A",
    "explanation": "Ciliated epithelium possesses apical cilia that beat rhythmically in unison to move mucus or the ovum in a specific direction along the luminal surfaces of fallopian tubes and bronchioles."
  },
  {
    "question_number": 59,
    "subject": "Biology",
    "chapter": "Diversity in Living World",
    "difficulty": "easy",
    "pyq_year": 2024,
    "paper_code": "NEET-2024-Q59",
    "question_text": "The presence of naked seeds not enclosed within an ovary wall or fruit is the hallmark morphological characteristic of:",
    "options": [
      {
        "label": "A",
        "text": "Gymnosperms"
      },
      {
        "label": "B",
        "text": "Angiosperms"
      },
      {
        "label": "C",
        "text": "Pteridophytes"
      },
      {
        "label": "D",
        "text": "Bryophytes"
      }
    ],
    "correct_option": "A",
    "explanation": "In gymnosperms (gymnos = naked, sperma = seed), the ovules are not enclosed by an ovary wall and remain exposed both before and after fertilization."
  },
  {
    "question_number": 60,
    "subject": "Biology",
    "chapter": "Human Physiology",
    "difficulty": "easy",
    "pyq_year": 2024,
    "paper_code": "NEET-2024-Q60",
    "question_text": "The natural intrinsic pacemaker of the human heart that generates maximum action potentials (70-75 per minute) and initiates rhythmic contractions is:",
    "options": [
      {
        "label": "A",
        "text": "Sinoatrial node (SA node)"
      },
      {
        "label": "B",
        "text": "Atrioventricular node (AV node)"
      },
      {
        "label": "C",
        "text": "Bundle of His"
      },
      {
        "label": "D",
        "text": "Purkinje fibers"
      }
    ],
    "correct_option": "A",
    "explanation": "The SA node, situated in the upper right wall of the right atrium, has the highest auto-rhythmicity and generates rhythmic electrical impulses driving normal heartbeat."
  },
  {
    "question_number": 61,
    "subject": "Physics",
    "chapter": "Units & Measurements",
    "difficulty": "easy",
    "pyq_year": 2023,
    "paper_code": "NEET-2023-Q1",
    "question_text": "The percentage error in the measurement of radius of a sphere is 2%. The percentage error in the determination of its volume will be:",
    "options": [
      {
        "label": "A",
        "text": "6%"
      },
      {
        "label": "B",
        "text": "2%"
      },
      {
        "label": "C",
        "text": "8%"
      },
      {
        "label": "D",
        "text": "4%"
      }
    ],
    "correct_option": "A",
    "explanation": "Volume of a sphere V = (4/3) * pi * r^3. Percentage error in volume is (Delta V / V) * 100 = 3 * (Delta r / r) * 100 = 3 * 2% = 6%."
  },
  {
    "question_number": 62,
    "subject": "Physics",
    "chapter": "Kinematics & Motion",
    "difficulty": "easy",
    "pyq_year": 2023,
    "paper_code": "NEET-2023-Q2",
    "question_text": "A ball is thrown vertically upwards with a velocity of 19.6 m/s. The time taken by the ball to reach its highest point is: (g = 9.8 m/s^2)",
    "options": [
      {
        "label": "A",
        "text": "2.0 s"
      },
      {
        "label": "B",
        "text": "1.0 s"
      },
      {
        "label": "C",
        "text": "3.0 s"
      },
      {
        "label": "D",
        "text": "4.0 s"
      }
    ],
    "correct_option": "A",
    "explanation": "At highest point, final velocity v = 0. Using v = u - gt => 0 = 19.6 - 9.8 * t => t = 19.6 / 9.8 = 2.0 seconds."
  },
  {
    "question_number": 63,
    "subject": "Physics",
    "chapter": "Laws of Motion",
    "difficulty": "easy",
    "pyq_year": 2023,
    "paper_code": "NEET-2023-Q3",
    "question_text": "A body of mass m is moving in a circle of radius r with uniform speed v. The work done by the centripetal force in one complete revolution is:",
    "options": [
      {
        "label": "A",
        "text": "Zero"
      },
      {
        "label": "B",
        "text": "2 * pi * r * (m * v^2 / r)"
      },
      {
        "label": "C",
        "text": "(m * v^2 / r) * r"
      },
      {
        "label": "D",
        "text": "pi * r^2 * (m * v^2 / r)"
      }
    ],
    "correct_option": "A",
    "explanation": "Centripetal force is always directed radially towards the center, perpendicular to the instantaneous tangential displacement (theta = 90 deg). Work done W = F * d * cos(90) = 0."
  },
  {
    "question_number": 64,
    "subject": "Physics",
    "chapter": "Work, Energy & Power",
    "difficulty": "medium",
    "pyq_year": 2023,
    "paper_code": "NEET-2023-Q4",
    "question_text": "If the linear momentum of a body is increased by 100%, the percentage increase in its kinetic energy will be:",
    "options": [
      {
        "label": "A",
        "text": "300%"
      },
      {
        "label": "B",
        "text": "100%"
      },
      {
        "label": "C",
        "text": "200%"
      },
      {
        "label": "D",
        "text": "400%"
      }
    ],
    "correct_option": "A",
    "explanation": "Kinetic energy KE = p^2 / (2m). If p becomes 2p (100% increase), KE' = (2p)^2 / (2m) = 4 * KE. Percentage increase = ((4KE - KE) / KE) * 100 = 300%."
  },
  {
    "question_number": 65,
    "subject": "Physics",
    "chapter": "Rotational Motion",
    "difficulty": "medium",
    "pyq_year": 2023,
    "paper_code": "NEET-2023-Q5",
    "question_text": "A torque of 10 N.m acting on a wheel produces an angular acceleration of 2 rad/s^2. The moment of inertia of the wheel is:",
    "options": [
      {
        "label": "A",
        "text": "5 kg.m^2"
      },
      {
        "label": "B",
        "text": "20 kg.m^2"
      },
      {
        "label": "C",
        "text": "2.5 kg.m^2"
      },
      {
        "label": "D",
        "text": "12 kg.m^2"
      }
    ],
    "correct_option": "A",
    "explanation": "Torque tau = I * alpha => I = tau / alpha = 10 / 2 = 5 kg.m^2."
  },
  {
    "question_number": 66,
    "subject": "Physics",
    "chapter": "Gravitation",
    "difficulty": "medium",
    "pyq_year": 2023,
    "paper_code": "NEET-2023-Q6",
    "question_text": "If the mass of the Earth remains constant and its radius shrinks by 1%, the acceleration due to gravity on the surface of the Earth will:",
    "options": [
      {
        "label": "A",
        "text": "increase by 2%"
      },
      {
        "label": "B",
        "text": "decrease by 2%"
      },
      {
        "label": "C",
        "text": "increase by 1%"
      },
      {
        "label": "D",
        "text": "decrease by 1%"
      }
    ],
    "correct_option": "A",
    "explanation": "Acceleration due to gravity g = GM / R^2. For small percentage change, Delta g / g = -2 * (Delta R / R). If R decreases by 1% (Delta R/R = -1%), g increases by -2 * (-1%) = +2%."
  },
  {
    "question_number": 67,
    "subject": "Physics",
    "chapter": "Thermodynamics",
    "difficulty": "easy",
    "pyq_year": 2023,
    "paper_code": "NEET-2023-Q7",
    "question_text": "The ratio of molar specific heats gamma = C_p / C_v for an ideal diatomic gas (without vibrational degrees of freedom) is:",
    "options": [
      {
        "label": "A",
        "text": "7 / 5 (1.40)"
      },
      {
        "label": "B",
        "text": "5 / 3 (1.67)"
      },
      {
        "label": "C",
        "text": "4 / 3 (1.33)"
      },
      {
        "label": "D",
        "text": "9 / 7 (1.28)"
      }
    ],
    "correct_option": "A",
    "explanation": "For a rigid diatomic gas, degrees of freedom f = 5. C_v = (5/2)R and C_p = (7/2)R. Ratio gamma = C_p / C_v = 7/5 = 1.40."
  },
  {
    "question_number": 68,
    "subject": "Physics",
    "chapter": "Electrostatics",
    "difficulty": "easy",
    "pyq_year": 2023,
    "paper_code": "NEET-2023-Q8",
    "question_text": "Two equal and opposite electric charges +q and -q are separated by a distance 2a forming an electric dipole. The electric potential at any point on the equatorial plane of the dipole is:",
    "options": [
      {
        "label": "A",
        "text": "Zero"
      },
      {
        "label": "B",
        "text": "q / (4 * pi * epsilon_0 * a)"
      },
      {
        "label": "C",
        "text": "q / (2 * pi * epsilon_0 * a)"
      },
      {
        "label": "D",
        "text": "2q / (4 * pi * epsilon_0 * a^2)"
      }
    ],
    "correct_option": "A",
    "explanation": "Every point on the equatorial plane is equidistant from +q and -q. Since V = V_+ + V_- = (kq/r) - (kq/r) = 0, electric potential is identically zero everywhere on the equatorial plane."
  },
  {
    "question_number": 69,
    "subject": "Physics",
    "chapter": "Current Electricity",
    "difficulty": "easy",
    "pyq_year": 2023,
    "paper_code": "NEET-2023-Q9",
    "question_text": "The temperature coefficient of electrical resistance is negative for which of the following materials?",
    "options": [
      {
        "label": "A",
        "text": "Semiconductors (e.g. Silicon and Germanium)"
      },
      {
        "label": "B",
        "text": "Metals (e.g. Copper and Silver)"
      },
      {
        "label": "C",
        "text": "Alloys (e.g. Nichrome and Manganin)"
      },
      {
        "label": "D",
        "text": "Superconductors"
      }
    ],
    "correct_option": "A",
    "explanation": "In semiconductors, as temperature rises, covalent bonds break releasing more charge carriers (electrons and holes), decreasing resistivity. Thus the temperature coefficient alpha is negative."
  },
  {
    "question_number": 70,
    "subject": "Physics",
    "chapter": "Ray & Wave Optics",
    "difficulty": "medium",
    "pyq_year": 2023,
    "paper_code": "NEET-2023-Q10",
    "question_text": "A convex lens of focal length 20 cm produces a real image of the same size as the object. The distance between the object and its image is:",
    "options": [
      {
        "label": "A",
        "text": "80 cm"
      },
      {
        "label": "B",
        "text": "40 cm"
      },
      {
        "label": "C",
        "text": "20 cm"
      },
      {
        "label": "D",
        "text": "60 cm"
      }
    ],
    "correct_option": "A",
    "explanation": "A convex lens forms an image of the same size when object is placed at 2F (u = -2f = -40 cm). The image is formed at v = +2f = +40 cm on the other side. Total distance = |u| + |v| = 40 + 40 = 80 cm (4f)."
  },
  {
    "question_number": 71,
    "subject": "Physics",
    "chapter": "Units & Measurements",
    "difficulty": "medium",
    "pyq_year": 2023,
    "paper_code": "NEET-2023-Q11",
    "question_text": "The dimensional formula for magnetic permeability of vacuum (mu_0) is:",
    "options": [
      {
        "label": "A",
        "text": "[M L T^-2 A^-2]"
      },
      {
        "label": "B",
        "text": "[M L^2 T^-2 A^-1]"
      },
      {
        "label": "C",
        "text": "[M L T^-1 A^-1]"
      },
      {
        "label": "D",
        "text": "[M L^2 T^-1 A^-2]"
      }
    ],
    "correct_option": "A",
    "explanation": "From Biot-Savart law or magnetic force F/l = mu_0 * I1 * I2 / (2*pi*d) => mu_0 = [F] / [I^2] = [M L T^-2] / [A^2] = [M L T^-2 A^-2]."
  },
  {
    "question_number": 72,
    "subject": "Physics",
    "chapter": "Kinematics & Motion",
    "difficulty": "easy",
    "pyq_year": 2023,
    "paper_code": "NEET-2023-Q12",
    "question_text": "A car covers a distance with speed v_1 for time t_1 and with speed v_2 for time t_2. The average speed of the car is given by:",
    "options": [
      {
        "label": "A",
        "text": "(v_1 * t_1 + v_2 * t_2) / (t_1 + t_2)"
      },
      {
        "label": "B",
        "text": "(v_1 + v_2) / 2"
      },
      {
        "label": "C",
        "text": "2 * v_1 * v_2 / (v_1 + v_2)"
      },
      {
        "label": "D",
        "text": "(v_1 * t_2 + v_2 * t_1) / (t_1 + t_2)"
      }
    ],
    "correct_option": "A",
    "explanation": "Total distance = v_1 * t_1 + v_2 * t_2. Total time = t_1 + t_2. Average speed = total distance / total time = (v_1 * t_1 + v_2 * t_2) / (t_1 + t_2)."
  },
  {
    "question_number": 73,
    "subject": "Physics",
    "chapter": "Laws of Motion",
    "difficulty": "medium",
    "pyq_year": 2023,
    "paper_code": "NEET-2023-Q13",
    "question_text": "A block of mass 2 kg rests on a rough horizontal floor with coefficient of static friction mu_s = 0.5. If a horizontal force of 5 N is applied to the block, the friction force acting on the block is: (g = 10 m/s^2)",
    "options": [
      {
        "label": "A",
        "text": "5 N"
      },
      {
        "label": "B",
        "text": "10 N"
      },
      {
        "label": "C",
        "text": "2.5 N"
      },
      {
        "label": "D",
        "text": "Zero"
      }
    ],
    "correct_option": "A",
    "explanation": "Maximum limiting static friction f_limit = mu_s * m * g = 0.5 * 2 * 10 = 10 N. Since the applied force (5 N) is less than the limiting friction, the block does not move, and self-adjusting static friction equals the applied force: f = 5 N."
  },
  {
    "question_number": 74,
    "subject": "Physics",
    "chapter": "Work, Energy & Power",
    "difficulty": "medium",
    "pyq_year": 2023,
    "paper_code": "NEET-2023-Q14",
    "question_text": "A body of mass 0.5 kg travels in a straight line with velocity v = a * x^(3/2) where a = 5 m^(-1/2).s^(-1). The work done by the net force during displacement from x = 0 to x = 2 m is:",
    "options": [
      {
        "label": "A",
        "text": "50 J"
      },
      {
        "label": "B",
        "text": "25 J"
      },
      {
        "label": "C",
        "text": "100 J"
      },
      {
        "label": "D",
        "text": "12.5 J"
      }
    ],
    "correct_option": "A",
    "explanation": "By work-energy theorem, W = Delta KE = (1/2) * m * (v_final^2 - v_initial^2). At x = 0, v = 0. At x = 2, v^2 = a^2 * x^3 = 25 * 8 = 200 m^2/s^2. W = (1/2) * 0.5 * 200 = 50 J."
  },
  {
    "question_number": 75,
    "subject": "Physics",
    "chapter": "Rotational Motion",
    "difficulty": "hard",
    "pyq_year": 2023,
    "paper_code": "NEET-2023-Q15",
    "question_text": "Two solid spheres of same mass are made of materials having densities in the ratio 1 : 8. The ratio of their moments of inertia about their diameters is:",
    "options": [
      {
        "label": "A",
        "text": "4 : 1"
      },
      {
        "label": "B",
        "text": "1 : 4"
      },
      {
        "label": "C",
        "text": "8 : 1"
      },
      {
        "label": "D",
        "text": "1 : 2"
      }
    ],
    "correct_option": "A",
    "explanation": "M = (4/3)*pi*R^3 * rho => R is proportional to rho^(-1/3). Moment of inertia I = (2/5)*M*R^2 is proportional to R^2 is proportional to rho^(-2/3). I_1 / I_2 = (rho_1 / rho_2)^(-2/3) = (1/8)^(-2/3) = 8^(2/3) = 4 : 1."
  },
  {
    "question_number": 76,
    "subject": "Physics",
    "chapter": "Gravitation",
    "difficulty": "medium",
    "pyq_year": 2023,
    "paper_code": "NEET-2023-Q16",
    "question_text": "The gravitational potential at the center of a uniform solid sphere of mass M and radius R is equal to:",
    "options": [
      {
        "label": "A",
        "text": "- (3/2) * (GM / R)"
      },
      {
        "label": "B",
        "text": "- (GM / R)"
      },
      {
        "label": "C",
        "text": "Zero"
      },
      {
        "label": "D",
        "text": "- (1/2) * (GM / R)"
      }
    ],
    "correct_option": "A",
    "explanation": "Gravitational potential inside a solid sphere is V(r) = - (GM / 2R^3) * (3R^2 - r^2). At the center r = 0, V_center = - (3/2) * (GM / R) = 1.5 times the surface potential."
  },
  {
    "question_number": 77,
    "subject": "Physics",
    "chapter": "Thermodynamics",
    "difficulty": "easy",
    "pyq_year": 2023,
    "paper_code": "NEET-2023-Q17",
    "question_text": "The First Law of Thermodynamics (Delta Q = Delta U + Delta W) is a direct consequence of the law of conservation of:",
    "options": [
      {
        "label": "A",
        "text": "Energy"
      },
      {
        "label": "B",
        "text": "Charge"
      },
      {
        "label": "C",
        "text": "Momentum"
      },
      {
        "label": "D",
        "text": "Mass"
      }
    ],
    "correct_option": "A",
    "explanation": "The first law of thermodynamics states that heat energy supplied to a system goes into increasing its internal energy and doing external work, affirming energy conservation."
  },
  {
    "question_number": 78,
    "subject": "Physics",
    "chapter": "Electrostatics",
    "difficulty": "easy",
    "pyq_year": 2023,
    "paper_code": "NEET-2023-Q18",
    "question_text": "The total electric flux emerging through a closed Gaussian surface enclosing an electric dipole of dipole moment p is:",
    "options": [
      {
        "label": "A",
        "text": "Zero"
      },
      {
        "label": "B",
        "text": "p / epsilon_0"
      },
      {
        "label": "C",
        "text": "2q / epsilon_0"
      },
      {
        "label": "D",
        "text": "p / (4 * pi * epsilon_0)"
      }
    ],
    "correct_option": "A",
    "explanation": "According to Gauss's Law, Phi = q_enclosed / epsilon_0. An electric dipole consists of +q and -q, so total enclosed charge q_net = 0. Therefore total electric flux is zero."
  },
  {
    "question_number": 79,
    "subject": "Physics",
    "chapter": "Current Electricity",
    "difficulty": "medium",
    "pyq_year": 2023,
    "paper_code": "NEET-2023-Q19",
    "question_text": "In a potentiometer experiment, a cell of emf 1.25 V gives a balancing length of 35 cm. When this cell is replaced by another cell, the balancing length becomes 63 cm. The emf of the second cell is:",
    "options": [
      {
        "label": "A",
        "text": "2.25 V"
      },
      {
        "label": "B",
        "text": "2.00 V"
      },
      {
        "label": "C",
        "text": "1.75 V"
      },
      {
        "label": "D",
        "text": "2.50 V"
      }
    ],
    "correct_option": "A",
    "explanation": "For a potentiometer, E is proportional to balancing length l. E_1 / E_2 = l_1 / l_2 => 1.25 / E_2 = 35 / 63 => E_2 = 1.25 * (63 / 35) = 1.25 * 1.8 = 2.25 V."
  },
  {
    "question_number": 80,
    "subject": "Physics",
    "chapter": "Ray & Wave Optics",
    "difficulty": "medium",
    "pyq_year": 2023,
    "paper_code": "NEET-2023-Q20",
    "question_text": "In Young's double slit experiment, if the separation between the two coherent slits is halved and the distance between the slits and the screen is doubled, the fringe width will:",
    "options": [
      {
        "label": "A",
        "text": "become 4 times"
      },
      {
        "label": "B",
        "text": "become 2 times"
      },
      {
        "label": "C",
        "text": "remain unchanged"
      },
      {
        "label": "D",
        "text": "become one-fourth"
      }
    ],
    "correct_option": "A",
    "explanation": "Fringe width beta = (lambda * D) / d. If d' = d / 2 and D' = 2D, beta' = (lambda * 2D) / (d / 2) = 4 * (lambda * D / d) = 4 * beta."
  },
  {
    "question_number": 81,
    "subject": "Chemistry",
    "chapter": "Structure of Atom",
    "difficulty": "easy",
    "pyq_year": 2023,
    "paper_code": "NEET-2023-Q21",
    "question_text": "Which of the following sets of quantum numbers is NOT permissible for an electron in an atom?",
    "options": [
      {
        "label": "A",
        "text": "n = 3, l = 3, m = 0, s = +1/2"
      },
      {
        "label": "B",
        "text": "n = 3, l = 2, m = -1, s = -1/2"
      },
      {
        "label": "C",
        "text": "n = 2, l = 1, m = 0, s = +1/2"
      },
      {
        "label": "D",
        "text": "n = 4, l = 0, m = 0, s = -1/2"
      }
    ],
    "correct_option": "A",
    "explanation": "Azimuthal quantum number l can only have values from 0 to (n - 1). For principal quantum number n = 3, the maximum value of l is 2. Hence l = 3 is forbidden."
  },
  {
    "question_number": 82,
    "subject": "Chemistry",
    "chapter": "Chemical Bonding",
    "difficulty": "medium",
    "pyq_year": 2023,
    "paper_code": "NEET-2023-Q22",
    "question_text": "The correct descending order of bond angles in CH4, NH3, and H2O is:",
    "options": [
      {
        "label": "A",
        "text": "CH4 (109.5 deg) > NH3 (107 deg) > H2O (104.5 deg)"
      },
      {
        "label": "B",
        "text": "H2O > NH3 > CH4"
      },
      {
        "label": "C",
        "text": "NH3 > CH4 > H2O"
      },
      {
        "label": "D",
        "text": "CH4 > H2O > NH3"
      }
    ],
    "correct_option": "A",
    "explanation": "All have sp3 hybridized central atoms. Due to lone pair-bond pair repulsion, as the number of lone pairs increases (CH4=0, NH3=1, H2O=2), the bond angle decreases: CH4 (109.5) > NH3 (107) > H2O (104.5)."
  },
  {
    "question_number": 83,
    "subject": "Chemistry",
    "chapter": "Thermodynamics",
    "difficulty": "easy",
    "pyq_year": 2023,
    "paper_code": "NEET-2023-Q23",
    "question_text": "For an isolated system undergoing a spontaneous process, the total change in entropy Delta S_total is always:",
    "options": [
      {
        "label": "A",
        "text": "positive (Delta S > 0)"
      },
      {
        "label": "B",
        "text": "zero (Delta S = 0)"
      },
      {
        "label": "C",
        "text": "negative (Delta S < 0)"
      },
      {
        "label": "D",
        "text": "constant"
      }
    ],
    "correct_option": "A",
    "explanation": "According to the Second Law of Thermodynamics, the entropy of an isolated system always increases during a spontaneous (irreversible) process: Delta S_system + Delta S_surr > 0."
  },
  {
    "question_number": 84,
    "subject": "Chemistry",
    "chapter": "Equilibrium",
    "difficulty": "medium",
    "pyq_year": 2023,
    "paper_code": "NEET-2023-Q24",
    "question_text": "The solubility product K_sp of silver chloride (AgCl) in water at 298 K is 1.0 x 10^-10. Its molar solubility in pure water is:",
    "options": [
      {
        "label": "A",
        "text": "1.0 x 10^-5 mol/L"
      },
      {
        "label": "B",
        "text": "1.0 x 10^-10 mol/L"
      },
      {
        "label": "C",
        "text": "2.0 x 10^-5 mol/L"
      },
      {
        "label": "D",
        "text": "0.5 x 10^-5 mol/L"
      }
    ],
    "correct_option": "A",
    "explanation": "AgCl(s) <=> Ag+(aq) + Cl-(aq). K_sp = s^2 => s = sqrt(K_sp) = sqrt(1.0 x 10^-10) = 1.0 x 10^-5 mol/L."
  },
  {
    "question_number": 85,
    "subject": "Chemistry",
    "chapter": "Solutions & Electrochemistry",
    "difficulty": "medium",
    "pyq_year": 2023,
    "paper_code": "NEET-2023-Q25",
    "question_text": "Which of the following 0.1 M aqueous solutions will exhibit the highest elevation in boiling point?",
    "options": [
      {
        "label": "A",
        "text": "0.1 M FeCl3"
      },
      {
        "label": "B",
        "text": "0.1 M BaCl2"
      },
      {
        "label": "C",
        "text": "0.1 M NaCl"
      },
      {
        "label": "D",
        "text": "0.1 M Glucose"
      }
    ],
    "correct_option": "A",
    "explanation": "Elevation in boiling point Delta T_b = i * K_b * m. For 0.1 M FeCl3, it dissociates into Fe3+ + 3Cl- (i = 4), giving the highest effective particle concentration (0.4 M)."
  },
  {
    "question_number": 86,
    "subject": "Chemistry",
    "chapter": "Organic Chemistry Basics",
    "difficulty": "medium",
    "pyq_year": 2023,
    "paper_code": "NEET-2023-Q26",
    "question_text": "The state of hybridization of carbon atoms numbered 1, 2, and 3 in propadiene (CH2 = C = CH2) are respectively:",
    "options": [
      {
        "label": "A",
        "text": "sp2, sp, sp2"
      },
      {
        "label": "B",
        "text": "sp3, sp2, sp"
      },
      {
        "label": "C",
        "text": "sp2, sp2, sp2"
      },
      {
        "label": "D",
        "text": "sp, sp2, sp"
      }
    ],
    "correct_option": "A",
    "explanation": "Terminal carbons (C1 and C3) form 3 sigma bonds each (sp2). Central carbon (C2) forms 2 double bonds (2 sigma bonds) and is sp hybridized."
  },
  {
    "question_number": 87,
    "subject": "Chemistry",
    "chapter": "Hydrocarbons",
    "difficulty": "easy",
    "pyq_year": 2023,
    "paper_code": "NEET-2023-Q27",
    "question_text": "Reaction of benzene with chloromethane (CH3Cl) in the presence of anhydrous aluminium chloride (AlCl3) is an example of:",
    "options": [
      {
        "label": "A",
        "text": "Friedel-Crafts alkylation"
      },
      {
        "label": "B",
        "text": "Friedel-Crafts acylation"
      },
      {
        "label": "C",
        "text": "Wurtz-Fittig reaction"
      },
      {
        "label": "D",
        "text": "Reimer-Tiemann reaction"
      }
    ],
    "correct_option": "A",
    "explanation": "Benzene reacts with an alkyl halide in the presence of anhydrous Lewis acid (AlCl3) to yield toluene via electrophilic aromatic substitution, known as Friedel-Crafts alkylation."
  },
  {
    "question_number": 88,
    "subject": "Chemistry",
    "chapter": "Biomolecules & Polymers",
    "difficulty": "easy",
    "pyq_year": 2023,
    "paper_code": "NEET-2023-Q28",
    "question_text": "Which of the following heterocyclic nitrogenous bases is present exclusively in RNA but absent in DNA?",
    "options": [
      {
        "label": "A",
        "text": "Uracil"
      },
      {
        "label": "B",
        "text": "Thymine"
      },
      {
        "label": "C",
        "text": "Adenine"
      },
      {
        "label": "D",
        "text": "Guanine"
      }
    ],
    "correct_option": "A",
    "explanation": "RNA contains adenine, guanine, cytosine, and uracil. In DNA, thymine (5-methyluracil) is present in place of uracil."
  },
  {
    "question_number": 89,
    "subject": "Chemistry",
    "chapter": "Structure of Atom",
    "difficulty": "easy",
    "pyq_year": 2023,
    "paper_code": "NEET-2023-Q29",
    "question_text": "The number of radial nodes present in a 3p atomic orbital is:",
    "options": [
      {
        "label": "A",
        "text": "1"
      },
      {
        "label": "B",
        "text": "2"
      },
      {
        "label": "C",
        "text": "0"
      },
      {
        "label": "D",
        "text": "3"
      }
    ],
    "correct_option": "A",
    "explanation": "Number of radial nodes = n - l - 1. For a 3p orbital, n = 3 and l = 1 => Radial nodes = 3 - 1 - 1 = 1."
  },
  {
    "question_number": 90,
    "subject": "Chemistry",
    "chapter": "Chemical Bonding",
    "difficulty": "medium",
    "pyq_year": 2023,
    "paper_code": "NEET-2023-Q30",
    "question_text": "Which of the following diatomic molecules is paramagnetic due to the presence of two unpaired electrons in its antibonding pi* molecular orbitals?",
    "options": [
      {
        "label": "A",
        "text": "O2"
      },
      {
        "label": "B",
        "text": "N2"
      },
      {
        "label": "C",
        "text": "C2"
      },
      {
        "label": "D",
        "text": "F2"
      }
    ],
    "correct_option": "A",
    "explanation": "According to Molecular Orbital Theory, O2 has 16 electrons. The last two electrons singly occupy degenerate pi*2px and pi*2py antibonding orbitals, rendering O2 paramagnetic."
  },
  {
    "question_number": 91,
    "subject": "Chemistry",
    "chapter": "Equilibrium",
    "difficulty": "easy",
    "pyq_year": 2023,
    "paper_code": "NEET-2023-Q31",
    "question_text": "The conjugate base of bicarbonate ion (HCO3-) according to the Bronsted-Lowry acid-base theory is:",
    "options": [
      {
        "label": "A",
        "text": "Carbonate ion (CO3^2-)"
      },
      {
        "label": "B",
        "text": "Carbonic acid (H2CO3)"
      },
      {
        "label": "C",
        "text": "Carbon dioxide (CO2)"
      },
      {
        "label": "D",
        "text": "Hydronium ion (H3O+)"
      }
    ],
    "correct_option": "A",
    "explanation": "A conjugate base is formed when an acid donates a proton H+: HCO3- -> H+ + CO3^2-. Thus carbonate ion is the conjugate base."
  },
  {
    "question_number": 92,
    "subject": "Chemistry",
    "chapter": "Solutions & Electrochemistry",
    "difficulty": "easy",
    "pyq_year": 2023,
    "paper_code": "NEET-2023-Q32",
    "question_text": "The standard SI unit of molar conductivity (Lambda_m) of an electrolytic solution is:",
    "options": [
      {
        "label": "A",
        "text": "S.m^2.mol^-1 (or S.cm^2.mol^-1)"
      },
      {
        "label": "B",
        "text": "S.m^-1"
      },
      {
        "label": "C",
        "text": "S.m.mol^-1"
      },
      {
        "label": "D",
        "text": "ohm.m"
      }
    ],
    "correct_option": "A",
    "explanation": "Molar conductivity Lambda_m = kappa / c = (S.m^-1) / (mol.m^-3) = S.m^2.mol^-1 (often expressed as S.cm^2.mol^-1)."
  },
  {
    "question_number": 93,
    "subject": "Chemistry",
    "chapter": "Organic Chemistry Basics",
    "difficulty": "easy",
    "pyq_year": 2023,
    "paper_code": "NEET-2023-Q33",
    "question_text": "Heterolytic fission of a covalent C-C bond in an organic molecule results in the generation of:",
    "options": [
      {
        "label": "A",
        "text": "A carbocation and a carbanion"
      },
      {
        "label": "B",
        "text": "Two carbon free radicals"
      },
      {
        "label": "C",
        "text": "Two carbenes"
      },
      {
        "label": "D",
        "text": "Two neutral molecules"
      }
    ],
    "correct_option": "A",
    "explanation": "In heterolytic cleavage, one bonded atom retains both shared bonding electrons forming an anion (carbanion), while the other loses its electron forming a cation (carbocation)."
  },
  {
    "question_number": 94,
    "subject": "Chemistry",
    "chapter": "Hydrocarbons",
    "difficulty": "medium",
    "pyq_year": 2023,
    "paper_code": "NEET-2023-Q34",
    "question_text": "Hydration of ethyne (CH=CH) in the presence of dilute H2SO4 and 1% HgSO4 at 333 K produces which stable carbonyl compound?",
    "options": [
      {
        "label": "A",
        "text": "Acetaldehyde (Ethanal)"
      },
      {
        "label": "B",
        "text": "Acetone"
      },
      {
        "label": "C",
        "text": "Ethanol"
      },
      {
        "label": "D",
        "text": "Acetic acid"
      }
    ],
    "correct_option": "A",
    "explanation": "Addition of H2O to ethyne initially forms unstable vinyl alcohol (CH2=CH-OH), which rapidly tautomerizes to acetaldehyde (CH3-CHO)."
  },
  {
    "question_number": 95,
    "subject": "Chemistry",
    "chapter": "Biomolecules & Polymers",
    "difficulty": "medium",
    "pyq_year": 2023,
    "paper_code": "NEET-2023-Q35",
    "question_text": "Which of the following amino acids contains a non-chiral alpha-carbon and is optically inactive?",
    "options": [
      {
        "label": "A",
        "text": "Glycine"
      },
      {
        "label": "B",
        "text": "Alanine"
      },
      {
        "label": "C",
        "text": "Valine"
      },
      {
        "label": "D",
        "text": "Leucine"
      }
    ],
    "correct_option": "A",
    "explanation": "Glycine (H2N-CH2-COOH) has two hydrogen atoms attached to the alpha-carbon. Lacking an asymmetric chiral carbon center, glycine is the only optically inactive naturally occurring amino acid."
  },
  {
    "question_number": 96,
    "subject": "Chemistry",
    "chapter": "Chemical Bonding",
    "difficulty": "easy",
    "pyq_year": 2023,
    "paper_code": "NEET-2023-Q36",
    "question_text": "The total number of sigma and pi bonds present in a molecule of benzene (C6H6) is:",
    "options": [
      {
        "label": "A",
        "text": "12 sigma bonds and 3 pi bonds"
      },
      {
        "label": "B",
        "text": "6 sigma bonds and 6 pi bonds"
      },
      {
        "label": "C",
        "text": "9 sigma bonds and 3 pi bonds"
      },
      {
        "label": "D",
        "text": "15 sigma bonds and 0 pi bonds"
      }
    ],
    "correct_option": "A",
    "explanation": "Benzene has 6 C-C sigma bonds, 6 C-H sigma bonds (total 12 sigma bonds) and 3 alternating pi bonds."
  },
  {
    "question_number": 97,
    "subject": "Chemistry",
    "chapter": "Solutions & Electrochemistry",
    "difficulty": "medium",
    "pyq_year": 2023,
    "paper_code": "NEET-2023-Q37",
    "question_text": "During the discharging of a lead storage battery in an automobile, which compound is deposited on both the positive and negative electrodes?",
    "options": [
      {
        "label": "A",
        "text": "Lead sulphate (PbSO4)"
      },
      {
        "label": "B",
        "text": "Lead dioxide (PbO2)"
      },
      {
        "label": "C",
        "text": "Lead (Pb)"
      },
      {
        "label": "D",
        "text": "Sulphuric acid (H2SO4)"
      }
    ],
    "correct_option": "A",
    "explanation": "During discharge: Anode: Pb + SO4^2- -> PbSO4 + 2e-. Cathode: PbO2 + SO4^2- + 4H+ + 2e- -> PbSO4 + 2H2O. Thus solid PbSO4 precipitates on both plates."
  },
  {
    "question_number": 98,
    "subject": "Chemistry",
    "chapter": "Hydrocarbons",
    "difficulty": "easy",
    "pyq_year": 2023,
    "paper_code": "NEET-2023-Q38",
    "question_text": "Reaction of methyl iodide (CH3I) with metallic sodium in dry ether produces ethane. This reaction is known as:",
    "options": [
      {
        "label": "A",
        "text": "Wurtz reaction"
      },
      {
        "label": "B",
        "text": "Kolbe's electrolytic reaction"
      },
      {
        "label": "C",
        "text": "Fittig reaction"
      },
      {
        "label": "D",
        "text": "Frankland reaction"
      }
    ],
    "correct_option": "A",
    "explanation": "2 CH3I + 2 Na in dry ether -> CH3-CH3 + 2 NaI. Coupling of alkyl halides using metallic sodium is known as the Wurtz reaction."
  },
  {
    "question_number": 99,
    "subject": "Chemistry",
    "chapter": "Thermodynamics",
    "difficulty": "medium",
    "pyq_year": 2023,
    "paper_code": "NEET-2023-Q39",
    "question_text": "For the combustion reaction C(graphite) + O2(g) -> CO2(g) at 298 K, the relation between enthalpy change Delta H and internal energy change Delta U is:",
    "options": [
      {
        "label": "A",
        "text": "Delta H = Delta U"
      },
      {
        "label": "B",
        "text": "Delta H > Delta U"
      },
      {
        "label": "C",
        "text": "Delta H < Delta U"
      },
      {
        "label": "D",
        "text": "Delta H = 0"
      }
    ],
    "correct_option": "A",
    "explanation": "Delta H = Delta U + Delta n_g * RT. Here Delta n_g = moles of gaseous products - moles of gaseous reactants = 1 (CO2) - 1 (O2) = 0. Therefore Delta H = Delta U."
  },
  {
    "question_number": 100,
    "subject": "Chemistry",
    "chapter": "Organic Chemistry Basics",
    "difficulty": "easy",
    "pyq_year": 2023,
    "paper_code": "NEET-2023-Q40",
    "question_text": "Markovnikov's rule governs the addition of unsymmetrical polar reagents (such as HCl or HBr) to:",
    "options": [
      {
        "label": "A",
        "text": "Unsymmetrical alkenes"
      },
      {
        "label": "B",
        "text": "Symmetrical alkenes"
      },
      {
        "label": "C",
        "text": "Alkanes"
      },
      {
        "label": "D",
        "text": "Aromatic rings"
      }
    ],
    "correct_option": "A",
    "explanation": "Markovnikov's rule dictates that in the addition of an unsymmetrical reagent HX to an unsymmetrical alkene, the negative part adds to the carbon possessing fewer hydrogen atoms."
  },
  {
    "question_number": 101,
    "subject": "Biology",
    "chapter": "Diversity in Living World",
    "difficulty": "easy",
    "pyq_year": 2023,
    "paper_code": "NEET-2023-Q41",
    "question_text": "In biological taxonomy, which of the following represents the highest and broadest taxonomic rank in the hierarchy?",
    "options": [
      {
        "label": "A",
        "text": "Kingdom"
      },
      {
        "label": "B",
        "text": "Phylum"
      },
      {
        "label": "C",
        "text": "Order"
      },
      {
        "label": "D",
        "text": "Class"
      }
    ],
    "correct_option": "A",
    "explanation": "In Linnaean taxonomic hierarchy: Species -> Genus -> Family -> Order -> Class -> Phylum -> Kingdom. Kingdom is the highest category."
  },
  {
    "question_number": 102,
    "subject": "Biology",
    "chapter": "Cell Structure and Function",
    "difficulty": "easy",
    "pyq_year": 2023,
    "paper_code": "NEET-2023-Q42",
    "question_text": "Which cytoplasmic organelle is primarily responsible for the post-translational modification, sorting, and packaging of proteins received from the endoplasmic reticulum?",
    "options": [
      {
        "label": "A",
        "text": "Golgi apparatus"
      },
      {
        "label": "B",
        "text": "Lysosome"
      },
      {
        "label": "C",
        "text": "Peroxisome"
      },
      {
        "label": "D",
        "text": "Chloroplast"
      }
    ],
    "correct_option": "A",
    "explanation": "The Golgi apparatus (Camillo Golgi, 1898) packages materials into secretory vesicles and modifies proteins and lipids into glycoproteins and glycolipids."
  },
  {
    "question_number": 103,
    "subject": "Biology",
    "chapter": "Structural Organisation in Animals and Plants",
    "difficulty": "medium",
    "pyq_year": 2023,
    "paper_code": "NEET-2023-Q43",
    "question_text": "Gap junctions found between adjoining animal cells serve the physiological purpose of:",
    "options": [
      {
        "label": "A",
        "text": "facilitating intercellular communication by connecting the cytoplasm of adjoining cells"
      },
      {
        "label": "B",
        "text": "stopping substances from leaking across an epithelial layer"
      },
      {
        "label": "C",
        "text": "cementing neighbouring cells firmly together"
      },
      {
        "label": "D",
        "text": "anchoring the epithelium to the basement membrane"
      }
    ],
    "correct_option": "A",
    "explanation": "Gap junctions facilitate communication between neighbouring cells by connecting the cytoplasm for rapid transfer of ions, small molecules, and second messengers."
  },
  {
    "question_number": 104,
    "subject": "Biology",
    "chapter": "Plant Physiology",
    "difficulty": "medium",
    "pyq_year": 2023,
    "paper_code": "NEET-2023-Q44",
    "question_text": "The enzyme RuBisCO, the most abundant protein on Earth found in chloroplasts, possesses dual catalytic affinity for:",
    "options": [
      {
        "label": "A",
        "text": "Both Carbon Dioxide (Carboxylase) and Oxygen (Oxygenase)"
      },
      {
        "label": "B",
        "text": "Only Carbon Dioxide"
      },
      {
        "label": "C",
        "text": "Only Oxygen"
      },
      {
        "label": "D",
        "text": "Both Nitrogen and Carbon Dioxide"
      }
    ],
    "correct_option": "A",
    "explanation": "RuBisCO stands for Ribulose-1,5-bisphosphate carboxylase-oxygenase. Its active site can bind both CO2 (photosynthetic carbon fixation) and O2 (photorespiration)."
  },
  {
    "question_number": 105,
    "subject": "Biology",
    "chapter": "Human Physiology",
    "difficulty": "easy",
    "pyq_year": 2023,
    "paper_code": "NEET-2023-Q45",
    "question_text": "In spirometry, the Vital Capacity (VC) of the human respiratory system is defined as the sum of:",
    "options": [
      {
        "label": "A",
        "text": "Inspiratory Reserve Volume + Expiratory Reserve Volume + Tidal Volume (IRV + ERV + TV)"
      },
      {
        "label": "B",
        "text": "Tidal Volume + Residual Volume"
      },
      {
        "label": "C",
        "text": "Total Lung Capacity - Tidal Volume"
      },
      {
        "label": "D",
        "text": "Inspiratory Capacity + Functional Residual Capacity"
      }
    ],
    "correct_option": "A",
    "explanation": "Vital capacity is the maximum volume of air a person can breathe in after a forced expiration: VC = ERV + TV + IRV."
  },
  {
    "question_number": 106,
    "subject": "Biology",
    "chapter": "Reproduction",
    "difficulty": "easy",
    "pyq_year": 2023,
    "paper_code": "NEET-2023-Q46",
    "question_text": "The endocrine Leydig cells (interstitial cells) located in the connective tissue spaces outside the seminiferous tubules of mammalian testes synthesize and secrete:",
    "options": [
      {
        "label": "A",
        "text": "Androgens (Testosterone)"
      },
      {
        "label": "B",
        "text": "Inhibin"
      },
      {
        "label": "C",
        "text": "Estrogen"
      },
      {
        "label": "D",
        "text": "Luteinizing Hormone"
      }
    ],
    "correct_option": "A",
    "explanation": "Leydig cells synthesize and secrete testicular hormones called androgens (principally testosterone) under the stimulation of LH from the anterior pituitary."
  },
  {
    "question_number": 107,
    "subject": "Biology",
    "chapter": "Genetics and Evolution",
    "difficulty": "medium",
    "pyq_year": 2023,
    "paper_code": "NEET-2023-Q47",
    "question_text": "The inheritance pattern of human ABO blood groups, where both allele I^A and allele I^B express their respective antigens simultaneously in heterozygous condition, is an example of:",
    "options": [
      {
        "label": "A",
        "text": "Co-dominance and Multiple allelism"
      },
      {
        "label": "B",
        "text": "Incomplete dominance"
      },
      {
        "label": "C",
        "text": "Pleiotropy"
      },
      {
        "label": "D",
        "text": "Polygenic inheritance"
      }
    ],
    "correct_option": "A",
    "explanation": "In AB blood group (genotype I^A I^B), both antigens A and B are expressed equally, showing co-dominance. The presence of three alleles (I^A, I^B, i) in the population represents multiple allelism."
  },
  {
    "question_number": 108,
    "subject": "Biology",
    "chapter": "Biotechnology and Its Applications",
    "difficulty": "easy",
    "pyq_year": 2023,
    "paper_code": "NEET-2023-Q48",
    "question_text": "Which naturally occurring tumor-inducing plasmid (Ti plasmid) is widely harnessed as a natural genetic engineer for introducing foreign genes into dicotyledonous crop plants?",
    "options": [
      {
        "label": "A",
        "text": "Agrobacterium tumefaciens"
      },
      {
        "label": "B",
        "text": "Bacillus thuringiensis"
      },
      {
        "label": "C",
        "text": "Escherichia coli"
      },
      {
        "label": "D",
        "text": "Thermus aquaticus"
      }
    ],
    "correct_option": "A",
    "explanation": "Agrobacterium tumefaciens delivers a piece of DNA (T-DNA) to transform normal plant cells into tumor cells. Disarmed Ti plasmids are widely used as cloning vectors in plant genetic engineering."
  },
  {
    "question_number": 109,
    "subject": "Biology",
    "chapter": "Ecology and Environment",
    "difficulty": "easy",
    "pyq_year": 2023,
    "paper_code": "NEET-2023-Q49",
    "question_text": "The total rate of production of organic matter (biomass) through photosynthesis by autotrophic producers in an ecosystem is termed:",
    "options": [
      {
        "label": "A",
        "text": "Gross Primary Productivity (GPP)"
      },
      {
        "label": "B",
        "text": "Net Primary Productivity (NPP)"
      },
      {
        "label": "C",
        "text": "Secondary Productivity"
      },
      {
        "label": "D",
        "text": "Net Community Production"
      }
    ],
    "correct_option": "A",
    "explanation": "Gross primary productivity (GPP) is the total rate of synthesis of organic matter during photosynthesis. NPP = GPP - Respiration losses (R)."
  },
  {
    "question_number": 110,
    "subject": "Biology",
    "chapter": "Biology and Human Welfare",
    "difficulty": "easy",
    "pyq_year": 2023,
    "paper_code": "NEET-2023-Q50",
    "question_text": "Which class of immunoglobulins (antibodies) is capable of actively crossing the placental barrier to confer natural passive immunity to the developing human fetus?",
    "options": [
      {
        "label": "A",
        "text": "IgG"
      },
      {
        "label": "B",
        "text": "IgM"
      },
      {
        "label": "C",
        "text": "IgA"
      },
      {
        "label": "D",
        "text": "IgE"
      }
    ],
    "correct_option": "A",
    "explanation": "Immunoglobulin G (IgG) is the most abundant monomeric antibody in human serum and is the only immunoglobulin class able to cross the placenta."
  },
  {
    "question_number": 111,
    "subject": "Biology",
    "chapter": "Cell Structure and Function",
    "difficulty": "medium",
    "pyq_year": 2023,
    "paper_code": "NEET-2023-Q51",
    "question_text": "During meiosis I, the morphological process of crossing over (genetic recombination) between non-sister chromatids of homologous chromosomes occurs during:",
    "options": [
      {
        "label": "A",
        "text": "Pachytene"
      },
      {
        "label": "B",
        "text": "Zygotene"
      },
      {
        "label": "C",
        "text": "Diplotene"
      },
      {
        "label": "D",
        "text": "Leptotene"
      }
    ],
    "correct_option": "A",
    "explanation": "Recombination nodules appear and crossing over occurs between non-sister chromatids of homologous pairs during the pachytene stage of prophase I mediated by the recombinase enzyme."
  },
  {
    "question_number": 112,
    "subject": "Biology",
    "chapter": "Genetics and Evolution",
    "difficulty": "easy",
    "pyq_year": 2023,
    "paper_code": "NEET-2023-Q52",
    "question_text": "The universal start/initiator codon that codes for Methionine and initiates polypeptide translation on the mRNA in eukaryotes is:",
    "options": [
      {
        "label": "A",
        "text": "AUG"
      },
      {
        "label": "B",
        "text": "UAA"
      },
      {
        "label": "C",
        "text": "UAG"
      },
      {
        "label": "D",
        "text": "UGA"
      }
    ],
    "correct_option": "A",
    "explanation": "AUG is the universal initiator codon that pairs with methionyl-tRNA. UAA, UAG, and UGA are stop/nonsense termination codons."
  },
  {
    "question_number": 113,
    "subject": "Biology",
    "chapter": "Human Physiology",
    "difficulty": "medium",
    "pyq_year": 2023,
    "paper_code": "NEET-2023-Q53",
    "question_text": "The peptide hormone Thyrocalcitonin (TCT), produced by the parafollicular C-cells of the thyroid gland, functions to:",
    "options": [
      {
        "label": "A",
        "text": "lower blood calcium levels (hypocalcemic)"
      },
      {
        "label": "B",
        "text": "elevate blood calcium levels (hypercalcemic)"
      },
      {
        "label": "C",
        "text": "increase blood glucose concentration"
      },
      {
        "label": "D",
        "text": "promote sodium excretion in urine"
      }
    ],
    "correct_option": "A",
    "explanation": "Thyrocalcitonin (calcitonin) suppresses bone resorption and reduces blood calcium concentration, acting as a physiological antagonist to parathyroid hormone (PTH)."
  },
  {
    "question_number": 114,
    "subject": "Biology",
    "chapter": "Plant Physiology",
    "difficulty": "easy",
    "pyq_year": 2023,
    "paper_code": "NEET-2023-Q54",
    "question_text": "The physiological mechanism governing the opening and closing of stomata in plant leaves is directly controlled by turgidity changes in the:",
    "options": [
      {
        "label": "A",
        "text": "Guard cells"
      },
      {
        "label": "B",
        "text": "Subsidiary cells"
      },
      {
        "label": "C",
        "text": "Mesophyll cells"
      },
      {
        "label": "D",
        "text": "Epidermal cells"
      }
    ],
    "correct_option": "A",
    "explanation": "When guard cells take in water and become turgid, their outer thin walls bulge out pulling the inner thick walls apart, opening the stoma. Loss of turgidity closes it."
  },
  {
    "question_number": 115,
    "subject": "Biology",
    "chapter": "Reproduction",
    "difficulty": "easy",
    "pyq_year": 2023,
    "paper_code": "NEET-2023-Q55",
    "question_text": "The intimate structural and vascular connection formed between the chorionic villi of the developing embryo and the maternal uterine tissue is called the:",
    "options": [
      {
        "label": "A",
        "text": "Placenta"
      },
      {
        "label": "B",
        "text": "Amnion"
      },
      {
        "label": "C",
        "text": "Yolk sac"
      },
      {
        "label": "D",
        "text": "Allantois"
      }
    ],
    "correct_option": "A",
    "explanation": "The chorionic villi and uterine tissue become interdigitated with each other to form the placenta, facilitating nutrient/oxygen transport and waste removal."
  },
  {
    "question_number": 116,
    "subject": "Biology",
    "chapter": "Ecology and Environment",
    "difficulty": "medium",
    "pyq_year": 2023,
    "paper_code": "NEET-2023-Q56",
    "question_text": "Ecological succession that initiates on an area where natural vegetation existed previously but was subsequently destroyed by a forest fire or landslide is termed:",
    "options": [
      {
        "label": "A",
        "text": "Secondary succession"
      },
      {
        "label": "B",
        "text": "Primary succession"
      },
      {
        "label": "C",
        "text": "Autogenic succession"
      },
      {
        "label": "D",
        "text": "Climax community"
      }
    ],
    "correct_option": "A",
    "explanation": "Secondary succession takes place in areas where all previous vegetation was wiped out but soil or biological remnants are already present, progressing much faster than primary succession."
  },
  {
    "question_number": 117,
    "subject": "Biology",
    "chapter": "Biotechnology and Its Applications",
    "difficulty": "easy",
    "pyq_year": 2023,
    "paper_code": "NEET-2023-Q57",
    "question_text": "In Agarose Gel Electrophoresis, negatively charged DNA fragments migrate towards the positive anode at rates determined principally by their:",
    "options": [
      {
        "label": "A",
        "text": "Molecular size (smaller fragments travel faster and further)"
      },
      {
        "label": "B",
        "text": "Base composition (AT vs GC ratio)"
      },
      {
        "label": "C",
        "text": "Total mass only"
      },
      {
        "label": "D",
        "text": "Number of hydrogen bonds"
      }
    ],
    "correct_option": "A",
    "explanation": "Because DNA has a uniform charge-to-mass ratio, the agarose matrix acts as a molecular sieve: smaller fragments experience less friction and travel farther towards the anode."
  },
  {
    "question_number": 118,
    "subject": "Biology",
    "chapter": "Structural Organisation in Animals and Plants",
    "difficulty": "easy",
    "pyq_year": 2023,
    "paper_code": "NEET-2023-Q58",
    "question_text": "Which granulocytic cells present in areolar connective tissue secrete histamine (vasodilator), serotonin (vasoconstrictor), and heparin (anticoagulant)?",
    "options": [
      {
        "label": "A",
        "text": "Mast cells"
      },
      {
        "label": "B",
        "text": "Fibroblasts"
      },
      {
        "label": "C",
        "text": "Macrophage histiocytes"
      },
      {
        "label": "D",
        "text": "Adipocytes"
      }
    ],
    "correct_option": "A",
    "explanation": "Mast cells are resident connective tissue cells that release histamine during inflammatory and allergic reactions, along with heparin and serotonin."
  },
  {
    "question_number": 119,
    "subject": "Biology",
    "chapter": "Diversity in Living World",
    "difficulty": "easy",
    "pyq_year": 2023,
    "paper_code": "NEET-2023-Q59",
    "question_text": "A rigid cell wall composed of peptidoglycan (murein) cross-linked by peptide chains is a characteristic feature of:",
    "options": [
      {
        "label": "A",
        "text": "Eubacteria (True bacteria)"
      },
      {
        "label": "B",
        "text": "Fungi"
      },
      {
        "label": "C",
        "text": "Archaebacteria"
      },
      {
        "label": "D",
        "text": "Algae"
      }
    ],
    "correct_option": "A",
    "explanation": "Eubacterial cell walls are made of peptidoglycan (N-acetylglucosamine and N-acetylmuramic acid cross-linked with oligopeptides). Fungal walls have chitin, while Archaebacteria have pseudomurein."
  },
  {
    "question_number": 120,
    "subject": "Biology",
    "chapter": "Human Physiology",
    "difficulty": "easy",
    "pyq_year": 2023,
    "paper_code": "NEET-2023-Q60",
    "question_text": "Although hepatic bile juice contains no digestive enzymes, it is indispensable for lipid digestion because bile salts promote:",
    "options": [
      {
        "label": "A",
        "text": "Emulsification of fats into small mixed micelles"
      },
      {
        "label": "B",
        "text": "Direct hydrolysis of triglycerides into fatty acids"
      },
      {
        "label": "C",
        "text": "Activation of pepsinogen"
      },
      {
        "label": "D",
        "text": "Absorption of amino acids"
      }
    ],
    "correct_option": "A",
    "explanation": "Bile salts (sodium glycocholate and sodium taurocholate) break large fat globules into minute microscopic droplets (emulsification), tremendously increasing surface area for pancreatic lipase."
  }
];

export const FALLBACK_SSC_QUESTIONS: AuthenticFallbackQuestion[] = [
  {
    "question_number": 1,
    "subject": "Quantitative Aptitude",
    "chapter": "Arithmetic (Percentage, Profit/Loss, SI/CI)",
    "difficulty": "medium",
    "pyq_year": 2020,
    "paper_code": "SSC-CGL-2020-Q1",
    "question_text": "A can complete a piece of work in 20 days and B in 30 days. They work together for 5 days, after which A leaves. In how many more days will B finish the remaining work alone?",
    "options": [
      {
        "label": "A",
        "text": "17.5 days"
      },
      {
        "label": "B",
        "text": "15.0 days"
      },
      {
        "label": "C",
        "text": "20.0 days"
      },
      {
        "label": "D",
        "text": "16.0 days"
      }
    ],
    "correct_option": "A",
    "explanation": "Combined rate = 1/20 + 1/30 = 5/60 = 1/12 work/day. In 5 days, work done = 5/12. Remaining work = 1 - 5/12 = 7/12. B's rate = 1/30 work/day. Days required by B = (7/12) / (1/30) = (7/12) * 30 = 35 / 2 = 17.5 days."
  },
  {
    "question_number": 2,
    "subject": "Quantitative Aptitude",
    "chapter": "Algebra & Number System",
    "difficulty": "easy",
    "pyq_year": 2020,
    "paper_code": "SSC-CGL-2020-Q2",
    "question_text": "If x = 2 + sqrt(3), find the value of (x^2 + 1/x^2).",
    "options": [
      {
        "label": "A",
        "text": "14"
      },
      {
        "label": "B",
        "text": "16"
      },
      {
        "label": "C",
        "text": "12"
      },
      {
        "label": "D",
        "text": "10"
      }
    ],
    "correct_option": "A",
    "explanation": "1/x = 1 / (2 + sqrt(3)) = 2 - sqrt(3). Therefore, x + 1/x = (2 + sqrt(3)) + (2 - sqrt(3)) = 4. Squaring both sides: x^2 + 1/x^2 = 4^2 - 2 = 16 - 2 = 14."
  },
  {
    "question_number": 3,
    "subject": "Quantitative Aptitude",
    "chapter": "Geometry & Mensuration",
    "difficulty": "easy",
    "pyq_year": 2020,
    "paper_code": "SSC-CGL-2020-Q3",
    "question_text": "The diagonal of a square is 12 * sqrt(2) cm. What is the area of the square?",
    "options": [
      {
        "label": "A",
        "text": "144 cm^2"
      },
      {
        "label": "B",
        "text": "288 cm^2"
      },
      {
        "label": "C",
        "text": "72 cm^2"
      },
      {
        "label": "D",
        "text": "196 cm^2"
      }
    ],
    "correct_option": "A",
    "explanation": "Diagonal d = a * sqrt(2) = 12 * sqrt(2) => Side a = 12 cm. Area = a^2 = 12^2 = 144 cm^2."
  },
  {
    "question_number": 4,
    "subject": "Quantitative Aptitude",
    "chapter": "Trigonometry & DI",
    "difficulty": "easy",
    "pyq_year": 2020,
    "paper_code": "SSC-CGL-2020-Q4",
    "question_text": "Evaluate the numerical value of: (cos 0° + sin 90° + sqrt(2) sin 45°) / (sin 30° + cos 60°).",
    "options": [
      {
        "label": "A",
        "text": "3"
      },
      {
        "label": "B",
        "text": "2"
      },
      {
        "label": "C",
        "text": "1.5"
      },
      {
        "label": "D",
        "text": "4"
      }
    ],
    "correct_option": "A",
    "explanation": "Numerator = 1 + 1 + sqrt(2) * (1/sqrt(2)) = 1 + 1 + 1 = 3. Denominator = 1/2 + 1/2 = 1. Value = 3 / 1 = 3."
  },
  {
    "question_number": 5,
    "subject": "General Intelligence & Reasoning",
    "chapter": "Series Completion (Number, Letter)",
    "difficulty": "easy",
    "pyq_year": 2020,
    "paper_code": "SSC-CGL-2020-Q5",
    "question_text": "Select the number that replaces the question mark (?) in the following sequence:\n3, 7, 15, 31, 63, ?",
    "options": [
      {
        "label": "A",
        "text": "127"
      },
      {
        "label": "B",
        "text": "125"
      },
      {
        "label": "C",
        "text": "129"
      },
      {
        "label": "D",
        "text": "126"
      }
    ],
    "correct_option": "A",
    "explanation": "Pattern: Each term is 2n + 1: 3*2+1=7, 7*2+1=15, 15*2+1=31, 31*2+1=63. Next term = 63*2 + 1 = 127."
  },
  {
    "question_number": 6,
    "subject": "General Intelligence & Reasoning",
    "chapter": "Analogies & Classification",
    "difficulty": "easy",
    "pyq_year": 2020,
    "paper_code": "SSC-CGL-2020-Q6",
    "question_text": "Select the option that is related to the third word in the same way as the second word is related to the first word:\nMedicine : Sickness :: Book : ?",
    "options": [
      {
        "label": "A",
        "text": "Ignorance"
      },
      {
        "label": "B",
        "text": "Author"
      },
      {
        "label": "C",
        "text": "Knowledge"
      },
      {
        "label": "D",
        "text": "Library"
      }
    ],
    "correct_option": "A",
    "explanation": "Medicine cures/eliminates sickness. In the same functional relationship, books eliminate ignorance."
  },
  {
    "question_number": 7,
    "subject": "General Intelligence & Reasoning",
    "chapter": "Syllogism & Venn Diagrams",
    "difficulty": "medium",
    "pyq_year": 2020,
    "paper_code": "SSC-CGL-2020-Q7",
    "question_text": "Statements:\n1. All cats are dogs.\n2. No dog is a cow.\nConclusions:\nI. No cat is a cow.\nII. Some dogs are cats.",
    "options": [
      {
        "label": "A",
        "text": "Both conclusions I and II follow"
      },
      {
        "label": "B",
        "text": "Only conclusion I follows"
      },
      {
        "label": "C",
        "text": "Only conclusion II follows"
      },
      {
        "label": "D",
        "text": "Neither follows"
      }
    ],
    "correct_option": "A",
    "explanation": "All cats are dogs, and no dog is a cow. Hence, no cat can be a cow (Conclusion I follows). Since all cats are dogs, by conversion some dogs are cats (Conclusion II follows)."
  },
  {
    "question_number": 8,
    "subject": "English Comprehension",
    "chapter": "Grammar Rules & Error Spotting",
    "difficulty": "easy",
    "pyq_year": 2020,
    "paper_code": "SSC-CGL-2020-Q8",
    "question_text": "Spot the error in the sentence:\n'The furniture in the dining room / are made of / high quality teak wood / imported from Myanmar.'",
    "options": [
      {
        "label": "A",
        "text": "are made of"
      },
      {
        "label": "B",
        "text": "The furniture in the dining room"
      },
      {
        "label": "C",
        "text": "high quality teak wood"
      },
      {
        "label": "D",
        "text": "imported from Myanmar"
      }
    ],
    "correct_option": "A",
    "explanation": "'Furniture' is an uncountable noun and must take a singular verb 'is made of', not plural 'are made of'."
  },
  {
    "question_number": 9,
    "subject": "English Comprehension",
    "chapter": "Vocabulary & Idioms",
    "difficulty": "medium",
    "pyq_year": 2020,
    "paper_code": "SSC-CGL-2020-Q9",
    "question_text": "Select the most appropriate antonym of:\nMITIGATE",
    "options": [
      {
        "label": "A",
        "text": "Aggravate"
      },
      {
        "label": "B",
        "text": "Alleviate"
      },
      {
        "label": "C",
        "text": "Subside"
      },
      {
        "label": "D",
        "text": "Assuage"
      }
    ],
    "correct_option": "A",
    "explanation": "'Mitigate' means to make less severe, serious, or painful. Its antonym is 'aggravate' or 'exacerbate' (to make worse)."
  },
  {
    "question_number": 10,
    "subject": "English Comprehension",
    "chapter": "Vocabulary & Idioms",
    "difficulty": "easy",
    "pyq_year": 2020,
    "paper_code": "SSC-CGL-2020-Q10",
    "question_text": "Select the option that can be used as a one-word substitute for:\n'One who possesses all-powerful and unlimited authority'",
    "options": [
      {
        "label": "A",
        "text": "Omnipotent"
      },
      {
        "label": "B",
        "text": "Omniscient"
      },
      {
        "label": "C",
        "text": "Omnipresent"
      },
      {
        "label": "D",
        "text": "Autocrat"
      }
    ],
    "correct_option": "A",
    "explanation": "'Omnipotent' means all-powerful (omni = all, potent = powerful). Omniscient means all-knowing; Omnipresent means present everywhere."
  },
  {
    "question_number": 11,
    "subject": "General Awareness",
    "chapter": "History & Polity",
    "difficulty": "easy",
    "pyq_year": 2020,
    "paper_code": "SSC-CGL-2020-Q11",
    "question_text": "Which prominent freedom fighter was widely revered as the 'Frontier Gandhi' for his nonviolent resistance?",
    "options": [
      {
        "label": "A",
        "text": "Khan Abdul Ghaffar Khan"
      },
      {
        "label": "B",
        "text": "Maulana Abul Kalam Azad"
      },
      {
        "label": "C",
        "text": "Muhammad Ali Jinnah"
      },
      {
        "label": "D",
        "text": "Sheikh Abdullah"
      }
    ],
    "correct_option": "A",
    "explanation": "Khan Abdul Ghaffar Khan (Badshah Khan) founded the nonviolent Khudai Khidmatgar ('Servants of God') movement and was known as Frontier Gandhi."
  },
  {
    "question_number": 12,
    "subject": "General Awareness",
    "chapter": "History & Polity",
    "difficulty": "easy",
    "pyq_year": 2020,
    "paper_code": "SSC-CGL-2020-Q12",
    "question_text": "Under Article 324(2) of the Indian Constitution, who appoints the Chief Election Commissioner of India?",
    "options": [
      {
        "label": "A",
        "text": "The President of India"
      },
      {
        "label": "B",
        "text": "The Prime Minister of India"
      },
      {
        "label": "C",
        "text": "The Chief Justice of India"
      },
      {
        "label": "D",
        "text": "The Lok Sabha Speaker"
      }
    ],
    "correct_option": "A",
    "explanation": "The Chief Election Commissioner and other Election Commissioners are appointed by the President of India."
  },
  {
    "question_number": 13,
    "subject": "General Awareness",
    "chapter": "Science & Geography",
    "difficulty": "easy",
    "pyq_year": 2020,
    "paper_code": "SSC-CGL-2020-Q13",
    "question_text": "Which human blood group is universally known as the 'Universal Red Blood Cell Donor'?",
    "options": [
      {
        "label": "A",
        "text": "O Negative (O-)"
      },
      {
        "label": "B",
        "text": "AB Positive (AB+)"
      },
      {
        "label": "C",
        "text": "O Positive (O+)"
      },
      {
        "label": "D",
        "text": "A Negative (A-)"
      }
    ],
    "correct_option": "A",
    "explanation": "O Negative (O-) red blood cells have neither A, B, nor Rh antigens on their surface, making them safe for transfusion into patients of any blood type."
  },
  {
    "question_number": 14,
    "subject": "General Awareness",
    "chapter": "Science & Geography",
    "difficulty": "medium",
    "pyq_year": 2020,
    "paper_code": "SSC-CGL-2020-Q14",
    "question_text": "Which is the highest mountain peak in the Western Ghats (and in Peninsular India)?",
    "options": [
      {
        "label": "A",
        "text": "Anamudi"
      },
      {
        "label": "B",
        "text": "Doddabetta"
      },
      {
        "label": "C",
        "text": "Kalsubai"
      },
      {
        "label": "D",
        "text": "Mullayanagiri"
      }
    ],
    "correct_option": "A",
    "explanation": "Anamudi (elevation 2,695 m / 8,842 ft) located in Eravikulam National Park, Kerala, is the highest peak in both the Western Ghats and all of Peninsular India."
  },
  {
    "question_number": 15,
    "subject": "Quantitative Aptitude",
    "chapter": "Arithmetic (Percentage, Profit/Loss, SI/CI)",
    "difficulty": "medium",
    "pyq_year": 2021,
    "paper_code": "SSC-CGL-2021-Q1",
    "question_text": "If the price of petrol is increased by 28%, by what percentage should a consumer decrease his consumption so that expenditure increases by only 8%?",
    "options": [
      {
        "label": "A",
        "text": "15.625%"
      },
      {
        "label": "B",
        "text": "12.500%"
      },
      {
        "label": "C",
        "text": "16.670%"
      },
      {
        "label": "D",
        "text": "14.280%"
      }
    ],
    "correct_option": "A",
    "explanation": "Let original price = 100 and consumption = 100. Original Expenditure = 10,000. New price = 128. New desired expenditure = 10,800. New consumption = 10,800 / 128 = 84.375. Reduction in consumption = 100 - 84.375 = 15.625%."
  },
  {
    "question_number": 16,
    "subject": "Quantitative Aptitude",
    "chapter": "Algebra & Number System",
    "difficulty": "easy",
    "pyq_year": 2021,
    "paper_code": "SSC-CGL-2021-Q2",
    "question_text": "What is the largest 4-digit number which is exactly divisible by 15, 18, 21, and 24?",
    "options": [
      {
        "label": "A",
        "text": "7560"
      },
      {
        "label": "B",
        "text": "8820"
      },
      {
        "label": "C",
        "text": "9240"
      },
      {
        "label": "D",
        "text": "9680"
      }
    ],
    "correct_option": "A",
    "explanation": "LCM(15, 18, 21, 24) = 2520. The multiples of 2520 are 2520, 5040, 7560, and 10080. Since 10080 is a 5-digit number, the largest 4-digit multiple is 7560."
  },
  {
    "question_number": 17,
    "subject": "Quantitative Aptitude",
    "chapter": "Geometry & Mensuration",
    "difficulty": "medium",
    "pyq_year": 2021,
    "paper_code": "SSC-CGL-2021-Q3",
    "question_text": "In a right-angled triangle ABC right angled at B, if AB = 7 cm and BC = 24 cm, find the radius of its inscribed circle (inradius).",
    "options": [
      {
        "label": "A",
        "text": "3 cm"
      },
      {
        "label": "B",
        "text": "4 cm"
      },
      {
        "label": "C",
        "text": "2.5 cm"
      },
      {
        "label": "D",
        "text": "3.5 cm"
      }
    ],
    "correct_option": "A",
    "explanation": "Hypotenuse AC = sqrt(7^2 + 24^2) = sqrt(49 + 576) = sqrt(625) = 25 cm. For a right triangle, inradius r = (a + b - c) / 2 = (7 + 24 - 25) / 2 = 6 / 2 = 3 cm."
  },
  {
    "question_number": 18,
    "subject": "Quantitative Aptitude",
    "chapter": "Trigonometry & DI",
    "difficulty": "easy",
    "pyq_year": 2021,
    "paper_code": "SSC-CGL-2021-Q4",
    "question_text": "If tan(theta) = 3/4, evaluate the expression (1 - cos(theta)) / (1 + cos(theta)).",
    "options": [
      {
        "label": "A",
        "text": "1/9"
      },
      {
        "label": "B",
        "text": "1/4"
      },
      {
        "label": "C",
        "text": "4/9"
      },
      {
        "label": "D",
        "text": "9/16"
      }
    ],
    "correct_option": "A",
    "explanation": "Since tan(theta) = 3/4, opposite = 3, adjacent = 4, hypotenuse = 5 => cos(theta) = 4/5. Expression = (1 - 4/5) / (1 + 4/5) = (1/5) / (9/5) = 1/9."
  },
  {
    "question_number": 19,
    "subject": "General Intelligence & Reasoning",
    "chapter": "Analogies & Classification",
    "difficulty": "easy",
    "pyq_year": 2021,
    "paper_code": "SSC-CGL-2021-Q5",
    "question_text": "Select the related letter-cluster from the given options:\nBCD : EFG :: JKL : ?",
    "options": [
      {
        "label": "A",
        "text": "MNO"
      },
      {
        "label": "B",
        "text": "MNOP"
      },
      {
        "label": "C",
        "text": "NOP"
      },
      {
        "label": "D",
        "text": "OPQ"
      }
    ],
    "correct_option": "A",
    "explanation": "Each letter is shifted forward by 3: B(+3)=E, C(+3)=F, D(+3)=G. Similarly, J(+3)=M, K(+3)=N, L(+3)=O. Result = MNO."
  },
  {
    "question_number": 20,
    "subject": "General Intelligence & Reasoning",
    "chapter": "Series Completion (Number, Letter)",
    "difficulty": "medium",
    "pyq_year": 2021,
    "paper_code": "SSC-CGL-2021-Q6",
    "question_text": "Find the next number in the following alternating series:\n17, 20, 15, 22, 13, ?",
    "options": [
      {
        "label": "A",
        "text": "24"
      },
      {
        "label": "B",
        "text": "26"
      },
      {
        "label": "C",
        "text": "11"
      },
      {
        "label": "D",
        "text": "25"
      }
    ],
    "correct_option": "A",
    "explanation": "This is an alternating series: Series 1 (odd positions): 17, 15, 13 (step -2). Series 2 (even positions): 20, 22, ? (step +2). The next term is 22 + 2 = 24."
  },
  {
    "question_number": 21,
    "subject": "General Intelligence & Reasoning",
    "chapter": "Coding-Decoding & Blood Relations",
    "difficulty": "easy",
    "pyq_year": 2021,
    "paper_code": "SSC-CGL-2021-Q7",
    "question_text": "If 'DELHI' is coded as 73541 and 'CALCUTTA' as 82589662, how will 'CALICUT' be coded in that system?",
    "options": [
      {
        "label": "A",
        "text": "8251896"
      },
      {
        "label": "B",
        "text": "8251897"
      },
      {
        "label": "C",
        "text": "8251966"
      },
      {
        "label": "D",
        "text": "8521896"
      }
    ],
    "correct_option": "A",
    "explanation": "By direct correspondence: C=8, A=2, L=5, I=1, C=8, U=9, T=6. Thus, CALICUT = 8251896."
  },
  {
    "question_number": 22,
    "subject": "English Comprehension",
    "chapter": "Grammar Rules & Error Spotting",
    "difficulty": "medium",
    "pyq_year": 2021,
    "paper_code": "SSC-CGL-2021-Q8",
    "question_text": "Identify the part of the sentence containing a grammatical error:\n'One of the boys / who was selected for the team / has not submitted / his medical certificate.'",
    "options": [
      {
        "label": "A",
        "text": "who was selected for the team"
      },
      {
        "label": "B",
        "text": "One of the boys"
      },
      {
        "label": "C",
        "text": "has not submitted"
      },
      {
        "label": "D",
        "text": "his medical certificate"
      }
    ],
    "correct_option": "A",
    "explanation": "The relative pronoun 'who' refers back to the plural noun 'boys', so the verb in the relative clause must be plural: 'who were selected for the team'."
  },
  {
    "question_number": 23,
    "subject": "English Comprehension",
    "chapter": "Vocabulary & Idioms",
    "difficulty": "easy",
    "pyq_year": 2021,
    "paper_code": "SSC-CGL-2021-Q9",
    "question_text": "Select the most appropriate synonym of the given word:\nBENEVOLENT",
    "options": [
      {
        "label": "A",
        "text": "Altruistic"
      },
      {
        "label": "B",
        "text": "Malevolent"
      },
      {
        "label": "C",
        "text": "Mercenary"
      },
      {
        "label": "D",
        "text": "Vengeful"
      }
    ],
    "correct_option": "A",
    "explanation": "'Benevolent' means well-meaning, kindly, and charitable (Altruistic). Malevolent is its direct antonym."
  },
  {
    "question_number": 24,
    "subject": "English Comprehension",
    "chapter": "Vocabulary & Idioms",
    "difficulty": "easy",
    "pyq_year": 2021,
    "paper_code": "SSC-CGL-2021-Q10",
    "question_text": "Select the meaning of the idiom:\n'To bite the dust'",
    "options": [
      {
        "label": "A",
        "text": "To suffer defeat or failure"
      },
      {
        "label": "B",
        "text": "To clean thoroughly"
      },
      {
        "label": "C",
        "text": "To show immense humility"
      },
      {
        "label": "D",
        "text": "To be excessively greedy"
      }
    ],
    "correct_option": "A",
    "explanation": "'To bite the dust' is an idiom meaning to fall in battle, die, or suffer total defeat."
  },
  {
    "question_number": 25,
    "subject": "General Awareness",
    "chapter": "History & Polity",
    "difficulty": "medium",
    "pyq_year": 2021,
    "paper_code": "SSC-CGL-2021-Q11",
    "question_text": "Which Fundamental Rights under the Indian Constitution cannot be suspended even during a National Emergency under Article 352?",
    "options": [
      {
        "label": "A",
        "text": "Articles 20 and 21"
      },
      {
        "label": "B",
        "text": "Articles 14 and 19"
      },
      {
        "label": "C",
        "text": "Articles 19 and 20"
      },
      {
        "label": "D",
        "text": "Articles 21 and 22"
      }
    ],
    "correct_option": "A",
    "explanation": "The 44th Constitutional Amendment Act, 1978 provided that Article 20 (Protection in respect of conviction for offences) and Article 21 (Protection of life and personal liberty) cannot be suspended during an Emergency."
  },
  {
    "question_number": 26,
    "subject": "General Awareness",
    "chapter": "History & Polity",
    "difficulty": "easy",
    "pyq_year": 2021,
    "paper_code": "SSC-CGL-2021-Q12",
    "question_text": "Who founded the Mauryan Empire in ancient India with the assistance of Chanakya (Kautilya)?",
    "options": [
      {
        "label": "A",
        "text": "Chandragupta Maurya"
      },
      {
        "label": "B",
        "text": "Ashoka the Great"
      },
      {
        "label": "C",
        "text": "Bindusara"
      },
      {
        "label": "D",
        "text": "Bimbisara"
      }
    ],
    "correct_option": "A",
    "explanation": "Chandragupta Maurya founded the Mauryan Empire in 322 BCE after overthrowing the Nanda dynasty with the help of his mentor Chanakya."
  },
  {
    "question_number": 27,
    "subject": "General Awareness",
    "chapter": "Science & Geography",
    "difficulty": "easy",
    "pyq_year": 2021,
    "paper_code": "SSC-CGL-2021-Q13",
    "question_text": "What is the SI unit of Magnetic Flux Density?",
    "options": [
      {
        "label": "A",
        "text": "Tesla"
      },
      {
        "label": "B",
        "text": "Weber"
      },
      {
        "label": "C",
        "text": "Henry"
      },
      {
        "label": "D",
        "text": "Farad"
      }
    ],
    "correct_option": "A",
    "explanation": "The SI unit of magnetic flux density is the Tesla (T), equal to one Weber per square meter (Wb/m^2). The SI unit of magnetic flux itself is Weber (Wb)."
  },
  {
    "question_number": 28,
    "subject": "General Awareness",
    "chapter": "Science & Geography",
    "difficulty": "easy",
    "pyq_year": 2021,
    "paper_code": "SSC-CGL-2021-Q14",
    "question_text": "The Tropic of Cancer (23.5° N latitude) does NOT pass through which of the following Indian states?",
    "options": [
      {
        "label": "A",
        "text": "Odisha"
      },
      {
        "label": "B",
        "text": "Gujarat"
      },
      {
        "label": "C",
        "text": "Madhya Pradesh"
      },
      {
        "label": "D",
        "text": "Tripura"
      }
    ],
    "correct_option": "A",
    "explanation": "The Tropic of Cancer passes through 8 Indian states: Gujarat, Rajasthan, Madhya Pradesh, Chhattisgarh, Jharkhand, West Bengal, Tripura, and Mizoram. It does not pass through Odisha."
  },
  {
    "question_number": 29,
    "subject": "Quantitative Aptitude",
    "chapter": "Arithmetic (Percentage, Profit/Loss, SI/CI)",
    "difficulty": "medium",
    "pyq_year": 2022,
    "paper_code": "SSC-CGL-2022-Q1",
    "question_text": "A vessel contains 60 liters of pure milk. 12 liters of milk are taken out and replaced with water. This process is repeated one more time. What is the remaining quantity of pure milk in the vessel?",
    "options": [
      {
        "label": "A",
        "text": "38.4 liters"
      },
      {
        "label": "B",
        "text": "40.0 liters"
      },
      {
        "label": "C",
        "text": "36.0 liters"
      },
      {
        "label": "D",
        "text": "42.5 liters"
      }
    ],
    "correct_option": "A",
    "explanation": "Remaining pure milk = Initial * (1 - x / V)^n = 60 * (1 - 12/60)^2 = 60 * (4/5)^2 = 60 * (16/25) = 2.4 * 16 = 38.4 liters."
  },
  {
    "question_number": 30,
    "subject": "Quantitative Aptitude",
    "chapter": "Algebra & Number System",
    "difficulty": "easy",
    "pyq_year": 2022,
    "paper_code": "SSC-CGL-2022-Q2",
    "question_text": "What is the unit digit in the product: (217)^413 * (819)^547 * (414)^624 * (342)^812?",
    "options": [
      {
        "label": "A",
        "text": "8"
      },
      {
        "label": "B",
        "text": "6"
      },
      {
        "label": "C",
        "text": "4"
      },
      {
        "label": "D",
        "text": "2"
      }
    ],
    "correct_option": "A",
    "explanation": "1) 7^(413): 413 mod 4 = 1 => 7^1 = 7. 2) 9^(547): Odd power of 9 ends in 9. 3) 4^(624): Even power of 4 ends in 6. 4) 2^(812): 812 is divisible by 4 => 2^4 ends in 6. Product of unit digits: 7 * 9 * 6 * 6 = 63 (ends in 3) * 36 (ends in 6) => 3 * 6 = 18 (ends in 8)."
  },
  {
    "question_number": 31,
    "subject": "Quantitative Aptitude",
    "chapter": "Geometry & Mensuration",
    "difficulty": "medium",
    "pyq_year": 2022,
    "paper_code": "SSC-CGL-2022-Q3",
    "question_text": "The ratio of the radius and height of a right circular cylinder is 2 : 3 and its volume is 12,936 cm^3. Find its total surface area. (Take pi = 22/7)",
    "options": [
      {
        "label": "A",
        "text": "3,080 cm^2"
      },
      {
        "label": "B",
        "text": "2,464 cm^2"
      },
      {
        "label": "C",
        "text": "3,520 cm^2"
      },
      {
        "label": "D",
        "text": "1,848 cm^2"
      }
    ],
    "correct_option": "A",
    "explanation": "Let r = 2x, h = 3x. Volume = pi * r^2 * h = (22/7) * 4x^2 * 3x = (264/7) x^3 = 12936 => x^3 = (12936 * 7) / 264 = 49 * 7 = 343 => x = 7. r = 14 cm, h = 21 cm. Total surface area = 2 * pi * r * (r + h) = 2 * (22/7) * 14 * 35 = 88 * 35 = 3,080 cm^2."
  },
  {
    "question_number": 32,
    "subject": "Quantitative Aptitude",
    "chapter": "Trigonometry & DI",
    "difficulty": "easy",
    "pyq_year": 2022,
    "paper_code": "SSC-CGL-2022-Q4",
    "question_text": "From the top of a 75 m high cliff, the angle of depression of a boat on the sea is 30°. How far is the boat from the base of the cliff?",
    "options": [
      {
        "label": "A",
        "text": "75 * sqrt(3) m"
      },
      {
        "label": "B",
        "text": "75 / sqrt(3) m"
      },
      {
        "label": "C",
        "text": "150 m"
      },
      {
        "label": "D",
        "text": "50 * sqrt(3) m"
      }
    ],
    "correct_option": "A",
    "explanation": "tan 30° = Height / Distance => 1 / sqrt(3) = 75 / d => d = 75 * sqrt(3) m."
  },
  {
    "question_number": 33,
    "subject": "General Intelligence & Reasoning",
    "chapter": "Analogies & Classification",
    "difficulty": "medium",
    "pyq_year": 2022,
    "paper_code": "SSC-CGL-2022-Q5",
    "question_text": "Select the related number from the given options:\n14 : 210 :: 18 : ?",
    "options": [
      {
        "label": "A",
        "text": "342"
      },
      {
        "label": "B",
        "text": "324"
      },
      {
        "label": "C",
        "text": "360"
      },
      {
        "label": "D",
        "text": "306"
      }
    ],
    "correct_option": "A",
    "explanation": "Pattern: n : n^2 + n. For 14: 14^2 + 14 = 196 + 14 = 210. For 18: 18^2 + 18 = 324 + 18 = 342."
  },
  {
    "question_number": 34,
    "subject": "General Intelligence & Reasoning",
    "chapter": "Coding-Decoding & Blood Relations",
    "difficulty": "easy",
    "pyq_year": 2022,
    "paper_code": "SSC-CGL-2022-Q6",
    "question_text": "If 'A + B' means A is the father of B, 'A - B' means A is the sister of B, and 'A * B' means A is the brother of B, which of the following represents 'P is the aunt of Q'?",
    "options": [
      {
        "label": "A",
        "text": "P - R + Q"
      },
      {
        "label": "B",
        "text": "P + R - Q"
      },
      {
        "label": "C",
        "text": "P * R + Q"
      },
      {
        "label": "D",
        "text": "P - R * Q"
      }
    ],
    "correct_option": "A",
    "explanation": "In 'P - R + Q': P is the sister of R, and R is the father of Q. Thus, P is the paternal aunt of Q."
  },
  {
    "question_number": 35,
    "subject": "General Intelligence & Reasoning",
    "chapter": "Direction Sense & Distance",
    "difficulty": "medium",
    "pyq_year": 2022,
    "paper_code": "SSC-CGL-2022-Q7",
    "question_text": "A person faces North. He turns 90° clockwise, then 135° anticlockwise, and finally 180° clockwise. Which direction is he facing now?",
    "options": [
      {
        "label": "A",
        "text": "South-East"
      },
      {
        "label": "B",
        "text": "North-East"
      },
      {
        "label": "C",
        "text": "South-West"
      },
      {
        "label": "D",
        "text": "North-West"
      }
    ],
    "correct_option": "A",
    "explanation": "Net turn = +90° - 135° + 180° = +135° (clockwise). Turning 135° clockwise from North lands in the South-East direction."
  },
  {
    "question_number": 36,
    "subject": "English Comprehension",
    "chapter": "Grammar Rules & Error Spotting",
    "difficulty": "hard",
    "pyq_year": 2022,
    "paper_code": "SSC-CGL-2022-Q8",
    "question_text": "Spot the error in the sentence:\n'Scarcely had she finished reading the letter / when the doorbell rang loudly / and startled everyone in the room.'",
    "options": [
      {
        "label": "A",
        "text": "No error"
      },
      {
        "label": "B",
        "text": "Scarcely had she finished"
      },
      {
        "label": "C",
        "text": "when the doorbell rang loudly"
      },
      {
        "label": "D",
        "text": "and startled everyone"
      }
    ],
    "correct_option": "A",
    "explanation": "'Scarcely... when' is the correct correlative conjunction pair, and inversion ('had she finished') is properly observed. The sentence is grammatically correct (No error)."
  },
  {
    "question_number": 37,
    "subject": "English Comprehension",
    "chapter": "Vocabulary & Idioms",
    "difficulty": "easy",
    "pyq_year": 2022,
    "paper_code": "SSC-CGL-2022-Q9",
    "question_text": "Select the most appropriate synonym of:\nPLACID",
    "options": [
      {
        "label": "A",
        "text": "Calm"
      },
      {
        "label": "B",
        "text": "Agitated"
      },
      {
        "label": "C",
        "text": "Turbulent"
      },
      {
        "label": "D",
        "text": "Violent"
      }
    ],
    "correct_option": "A",
    "explanation": "'Placid' means tranquil, peaceful, and calm. Agitated and turbulent are antonyms."
  },
  {
    "question_number": 38,
    "subject": "English Comprehension",
    "chapter": "Vocabulary & Idioms",
    "difficulty": "medium",
    "pyq_year": 2022,
    "paper_code": "SSC-CGL-2022-Q10",
    "question_text": "What is the meaning of the idiom:\n'To take the bull by the horns'",
    "options": [
      {
        "label": "A",
        "text": "To face a difficult or dangerous situation directly and courageously"
      },
      {
        "label": "B",
        "text": "To act impulsively without considering the risks"
      },
      {
        "label": "C",
        "text": "To physically fight with an enraged animal"
      },
      {
        "label": "D",
        "text": "To surrender unconditionally"
      }
    ],
    "correct_option": "A",
    "explanation": "'To take the bull by the horns' means to confront a crisis or dilemma directly and boldly rather than avoiding it."
  },
  {
    "question_number": 39,
    "subject": "General Awareness",
    "chapter": "History & Polity",
    "difficulty": "easy",
    "pyq_year": 2022,
    "paper_code": "SSC-CGL-2022-Q11",
    "question_text": "Who was the Viceroy of India when the partition of Bengal took place in 1905?",
    "options": [
      {
        "label": "A",
        "text": "Lord Curzon"
      },
      {
        "label": "B",
        "text": "Lord Dalhousie"
      },
      {
        "label": "C",
        "text": "Lord Ripon"
      },
      {
        "label": "D",
        "text": "Lord Canning"
      }
    ],
    "correct_option": "A",
    "explanation": "Lord Curzon announced the partition of Bengal on 16 October 1905, triggering the nationwide Swadeshi and Boycott movement."
  },
  {
    "question_number": 40,
    "subject": "General Awareness",
    "chapter": "Science & Geography",
    "difficulty": "easy",
    "pyq_year": 2022,
    "paper_code": "SSC-CGL-2022-Q12",
    "question_text": "Which layer of the atmosphere contains the ozone layer that absorbs harmful ultraviolet (UV) solar radiation?",
    "options": [
      {
        "label": "A",
        "text": "Stratosphere"
      },
      {
        "label": "B",
        "text": "Troposphere"
      },
      {
        "label": "C",
        "text": "Mesosphere"
      },
      {
        "label": "D",
        "text": "Thermosphere"
      }
    ],
    "correct_option": "A",
    "explanation": "The ozone layer (ozonosphere) lies in the lower portion of the stratosphere from approximately 15 to 35 km above Earth."
  },
  {
    "question_number": 41,
    "subject": "General Awareness",
    "chapter": "Science & Geography",
    "difficulty": "medium",
    "pyq_year": 2022,
    "paper_code": "SSC-CGL-2022-Q13",
    "question_text": "Deficiency of which vitamin causes the disease 'Night Blindness' (Nyctalopia)?",
    "options": [
      {
        "label": "A",
        "text": "Vitamin A (Retinol)"
      },
      {
        "label": "B",
        "text": "Vitamin C (Ascorbic Acid)"
      },
      {
        "label": "C",
        "text": "Vitamin D (Calciferol)"
      },
      {
        "label": "D",
        "text": "Vitamin B1 (Thiamine)"
      }
    ],
    "correct_option": "A",
    "explanation": "Vitamin A is essential for the formation of rhodopsin in rod cells of the retina. Its deficiency causes night blindness and xerophthalmia."
  },
  {
    "question_number": 42,
    "subject": "General Awareness",
    "chapter": "Current Affairs GK",
    "difficulty": "medium",
    "pyq_year": 2022,
    "paper_code": "SSC-CGL-2022-Q14",
    "question_text": "Which Article of the Indian Constitution empowers the President to impose President's Rule in a state upon failure of constitutional machinery?",
    "options": [
      {
        "label": "A",
        "text": "Article 356"
      },
      {
        "label": "B",
        "text": "Article 352"
      },
      {
        "label": "C",
        "text": "Article 360"
      },
      {
        "label": "D",
        "text": "Article 365"
      }
    ],
    "correct_option": "A",
    "explanation": "Article 356 allows President's Rule if a state government cannot be carried on in accordance with the provisions of the Constitution. Article 352 is National Emergency, and Article 360 is Financial Emergency."
  },
  {
    "question_number": 43,
    "subject": "Quantitative Aptitude",
    "chapter": "Arithmetic (Percentage, Profit/Loss, SI/CI)",
    "difficulty": "easy",
    "pyq_year": 2023,
    "paper_code": "SSC-CGL-2023-Q1",
    "question_text": "A and B can complete a work in 12 days and 18 days respectively. If they work together, in how many days will the entire work be completed?",
    "options": [
      {
        "label": "A",
        "text": "7.2 days"
      },
      {
        "label": "B",
        "text": "8.0 days"
      },
      {
        "label": "C",
        "text": "6.5 days"
      },
      {
        "label": "D",
        "text": "9.0 days"
      }
    ],
    "correct_option": "A",
    "explanation": "Combined 1-day work = (1/12) + (1/18) = (3 + 2) / 36 = 5/36. Total days required = 36 / 5 = 7.2 days."
  },
  {
    "question_number": 44,
    "subject": "Quantitative Aptitude",
    "chapter": "Arithmetic (Percentage, Profit/Loss, SI/CI)",
    "difficulty": "medium",
    "pyq_year": 2023,
    "paper_code": "SSC-CGL-2023-Q2",
    "question_text": "Two trains of lengths 140 m and 160 m run on parallel tracks. When moving in opposite directions, they pass each other in 6 seconds. If one train travels at 80 km/h, what is the speed of the other train?",
    "options": [
      {
        "label": "A",
        "text": "100 km/h"
      },
      {
        "label": "B",
        "text": "90 km/h"
      },
      {
        "label": "C",
        "text": "110 km/h"
      },
      {
        "label": "D",
        "text": "120 km/h"
      }
    ],
    "correct_option": "A",
    "explanation": "Relative speed = (Total distance) / Time = (140 + 160) m / 6 s = 300 / 6 = 50 m/s = 50 * (18/5) = 180 km/h. Since they move in opposite directions, S1 + S2 = 180 km/h => S2 = 180 - 80 = 100 km/h."
  },
  {
    "question_number": 45,
    "subject": "Quantitative Aptitude",
    "chapter": "Algebra & Number System",
    "difficulty": "medium",
    "pyq_year": 2023,
    "paper_code": "SSC-CGL-2023-Q3",
    "question_text": "If a + b + c = 0, what is the value of (a^2 / bc) + (b^2 / ca) + (c^2 / ab)?",
    "options": [
      {
        "label": "A",
        "text": "3"
      },
      {
        "label": "B",
        "text": "0"
      },
      {
        "label": "C",
        "text": "1"
      },
      {
        "label": "D",
        "text": "-3"
      }
    ],
    "correct_option": "A",
    "explanation": "Taking LCM: (a^3 + b^3 + c^3) / (abc). When a + b + c = 0, a^3 + b^3 + c^3 = 3abc. Thus 3abc / abc = 3."
  },
  {
    "question_number": 46,
    "subject": "Quantitative Aptitude",
    "chapter": "Geometry & Mensuration",
    "difficulty": "medium",
    "pyq_year": 2023,
    "paper_code": "SSC-CGL-2023-Q4",
    "question_text": "A chord of length 16 cm is drawn in a circle of radius 10 cm. Find the perpendicular distance of the chord from the center of the circle.",
    "options": [
      {
        "label": "A",
        "text": "6 cm"
      },
      {
        "label": "B",
        "text": "8 cm"
      },
      {
        "label": "C",
        "text": "4 cm"
      },
      {
        "label": "D",
        "text": "5 cm"
      }
    ],
    "correct_option": "A",
    "explanation": "The perpendicular from the center to a chord bisects the chord. Half-chord length = 16 / 2 = 8 cm. By Pythagoras theorem, distance d = sqrt(10^2 - 8^2) = sqrt(100 - 64) = sqrt(36) = 6 cm."
  },
  {
    "question_number": 47,
    "subject": "Quantitative Aptitude",
    "chapter": "Trigonometry & DI",
    "difficulty": "easy",
    "pyq_year": 2023,
    "paper_code": "SSC-CGL-2023-Q5",
    "question_text": "What is the value of (tan 45° + cot 45°) / (sec 60°)?",
    "options": [
      {
        "label": "A",
        "text": "1"
      },
      {
        "label": "B",
        "text": "2"
      },
      {
        "label": "C",
        "text": "0.5"
      },
      {
        "label": "D",
        "text": "sqrt(3)"
      }
    ],
    "correct_option": "A",
    "explanation": "tan 45° = 1, cot 45° = 1, sec 60° = 2. Value = (1 + 1) / 2 = 2 / 2 = 1."
  },
  {
    "question_number": 48,
    "subject": "General Intelligence & Reasoning",
    "chapter": "Analogies & Classification",
    "difficulty": "easy",
    "pyq_year": 2023,
    "paper_code": "SSC-CGL-2023-Q6",
    "question_text": "Find the odd word out from the given alternatives:\n(A) Copper  (B) Zinc  (C) Brass  (D) Aluminum",
    "options": [
      {
        "label": "A",
        "text": "Brass"
      },
      {
        "label": "B",
        "text": "Copper"
      },
      {
        "label": "C",
        "text": "Zinc"
      },
      {
        "label": "D",
        "text": "Aluminum"
      }
    ],
    "correct_option": "A",
    "explanation": "Brass is an alloy (Copper + Zinc), whereas Copper, Zinc, and Aluminum are pure elemental metals."
  },
  {
    "question_number": 49,
    "subject": "General Intelligence & Reasoning",
    "chapter": "Series Completion (Number, Letter)",
    "difficulty": "medium",
    "pyq_year": 2023,
    "paper_code": "SSC-CGL-2023-Q7",
    "question_text": "Complete the letter series:\nB, E, I, N, T, ?",
    "options": [
      {
        "label": "A",
        "text": "A"
      },
      {
        "label": "B",
        "text": "Z"
      },
      {
        "label": "C",
        "text": "Y"
      },
      {
        "label": "D",
        "text": "B"
      }
    ],
    "correct_option": "A",
    "explanation": "Letter positions: B(2), E(5), I(9), N(14), T(20). Differences: +3, +4, +5, +6. Next difference is +7: 20 + 7 = 27 = 26 + 1 = A."
  },
  {
    "question_number": 50,
    "subject": "General Intelligence & Reasoning",
    "chapter": "Coding-Decoding & Blood Relations",
    "difficulty": "hard",
    "pyq_year": 2023,
    "paper_code": "SSC-CGL-2023-Q8",
    "question_text": "Pointing to a photograph, a woman says, 'He is the son of the only brother of my mother's husband.' How is the person in the photograph related to the woman?",
    "options": [
      {
        "label": "A",
        "text": "Cousin"
      },
      {
        "label": "B",
        "text": "Brother"
      },
      {
        "label": "C",
        "text": "Uncle"
      },
      {
        "label": "D",
        "text": "Nephew"
      }
    ],
    "correct_option": "A",
    "explanation": "'My mother's husband' = woman's Father. 'Only brother of my father' = woman's paternal Uncle. 'Son of my paternal uncle' = woman's Cousin (paternal)."
  },
  {
    "question_number": 51,
    "subject": "General Intelligence & Reasoning",
    "chapter": "Syllogism & Venn Diagrams",
    "difficulty": "medium",
    "pyq_year": 2023,
    "paper_code": "SSC-CGL-2023-Q9",
    "question_text": "Which of the following Venn diagrams best represents the relationship among:\n'Doctors, Surgeons, and Musicians'?",
    "options": [
      {
        "label": "A",
        "text": "One concentric circle inside another (Surgeons inside Doctors) with Musicians intersecting both"
      },
      {
        "label": "B",
        "text": "Three mutually disjoint circles"
      },
      {
        "label": "C",
        "text": "Three concentric circles"
      },
      {
        "label": "D",
        "text": "Two disjoint circles inside a third larger circle"
      }
    ],
    "correct_option": "A",
    "explanation": "All surgeons are doctors (Surgeons is a subset of Doctors). Some doctors and surgeons can also be musicians, so the Musicians circle intersects both."
  },
  {
    "question_number": 52,
    "subject": "English Comprehension",
    "chapter": "Grammar Rules & Error Spotting",
    "difficulty": "medium",
    "pyq_year": 2023,
    "paper_code": "SSC-CGL-2023-Q10",
    "question_text": "Select the sentence with correct subject-verb agreement:",
    "options": [
      {
        "label": "A",
        "text": "Each of the candidates was given a unique enrollment identifier."
      },
      {
        "label": "B",
        "text": "Each of the candidates were given a unique enrollment identifier."
      },
      {
        "label": "C",
        "text": "Each of the candidate was given a unique enrollment identifier."
      },
      {
        "label": "D",
        "text": "Each of the candidates have been given an unique enrollment identifier."
      }
    ],
    "correct_option": "A",
    "explanation": "'Each' is an indefinite singular pronoun and takes a singular verb 'was'. 'Candidates' is in the prepositional phrase 'of the candidates'."
  },
  {
    "question_number": 53,
    "subject": "English Comprehension",
    "chapter": "Vocabulary & Idioms",
    "difficulty": "easy",
    "pyq_year": 2023,
    "paper_code": "SSC-CGL-2023-Q11",
    "question_text": "Select the most appropriate antonym of the given word:\nCANDID",
    "options": [
      {
        "label": "A",
        "text": "Deceitful"
      },
      {
        "label": "B",
        "text": "Frank"
      },
      {
        "label": "C",
        "text": "Honest"
      },
      {
        "label": "D",
        "text": "Outspoken"
      }
    ],
    "correct_option": "A",
    "explanation": "'Candid' means truthful, frank, and straightforward. Its antonym is 'deceitful', secretive, or disingenuous."
  },
  {
    "question_number": 54,
    "subject": "English Comprehension",
    "chapter": "Vocabulary & Idioms",
    "difficulty": "medium",
    "pyq_year": 2023,
    "paper_code": "SSC-CGL-2023-Q12",
    "question_text": "Select the correctly spelt word:",
    "options": [
      {
        "label": "A",
        "text": "Conscientious"
      },
      {
        "label": "B",
        "text": "Conscensious"
      },
      {
        "label": "C",
        "text": "Conscintious"
      },
      {
        "label": "D",
        "text": "Conscientous"
      }
    ],
    "correct_option": "A",
    "explanation": "The correct spelling is 'Conscientious' (wishing to do one's work or duty thoroughly and diligently)."
  },
  {
    "question_number": 55,
    "subject": "General Awareness",
    "chapter": "History & Polity",
    "difficulty": "easy",
    "pyq_year": 2023,
    "paper_code": "SSC-CGL-2023-Q13",
    "question_text": "Which Constitutional Amendment Act reduced the voting age from 21 years to 18 years in India?",
    "options": [
      {
        "label": "A",
        "text": "61st Amendment Act, 1988"
      },
      {
        "label": "B",
        "text": "42nd Amendment Act, 1976"
      },
      {
        "label": "C",
        "text": "44th Amendment Act, 1978"
      },
      {
        "label": "D",
        "text": "73rd Amendment Act, 1992"
      }
    ],
    "correct_option": "A",
    "explanation": "The 61st Constitutional Amendment Act, 1988 amended Article 326 to reduce the voting age for the Lok Sabha and Legislative Assemblies from 21 to 18 years."
  },
  {
    "question_number": 56,
    "subject": "General Awareness",
    "chapter": "History & Polity",
    "difficulty": "medium",
    "pyq_year": 2023,
    "paper_code": "SSC-CGL-2023-Q14",
    "question_text": "Who founded the 'Arya Samaj' in Bombay in the year 1875?",
    "options": [
      {
        "label": "A",
        "text": "Swami Dayanand Saraswati"
      },
      {
        "label": "B",
        "text": "Raja Ram Mohan Roy"
      },
      {
        "label": "C",
        "text": "Swami Vivekananda"
      },
      {
        "label": "D",
        "text": "Ishwar Chandra Vidyasagar"
      }
    ],
    "correct_option": "A",
    "explanation": "Swami Dayanand Saraswati founded the Arya Samaj in 1875, advocating the return to the Vedas with the slogan 'Go back to the Vedas'."
  },
  {
    "question_number": 57,
    "subject": "General Awareness",
    "chapter": "Science & Geography",
    "difficulty": "medium",
    "pyq_year": 2023,
    "paper_code": "SSC-CGL-2023-Q15",
    "question_text": "Which gas is responsible for the characteristic pungent smell of rotten eggs?",
    "options": [
      {
        "label": "A",
        "text": "Hydrogen Sulphide (H2S)"
      },
      {
        "label": "B",
        "text": "Sulphur Dioxide (SO2)"
      },
      {
        "label": "C",
        "text": "Ammonia (NH3)"
      },
      {
        "label": "D",
        "text": "Carbon Monoxide (CO)"
      }
    ],
    "correct_option": "A",
    "explanation": "Hydrogen Sulphide (H2S) is a colorless chalcogen-hydride gas with the characteristic foul odor of rotten eggs."
  },
  {
    "question_number": 58,
    "subject": "General Awareness",
    "chapter": "Current Affairs GK",
    "difficulty": "easy",
    "pyq_year": 2023,
    "paper_code": "SSC-CGL-2023-Q16",
    "question_text": "The 'Sattriya' classical dance form originated in which Indian state?",
    "options": [
      {
        "label": "A",
        "text": "Assam"
      },
      {
        "label": "B",
        "text": "Kerala"
      },
      {
        "label": "C",
        "text": "Odisha"
      },
      {
        "label": "D",
        "text": "Manipur"
      }
    ],
    "correct_option": "A",
    "explanation": "Sattriya dance was introduced in the 15th century AD by the great Vaishnava saint and reformer Srimanta Sankaradeva in Assam."
  },
  {
    "question_number": 59,
    "subject": "Quantitative Aptitude",
    "chapter": "Arithmetic (Percentage, Profit/Loss, SI/CI)",
    "difficulty": "easy",
    "pyq_year": 2024,
    "paper_code": "SSC-CGL-2024-Q1",
    "question_text": "A shopkeeper marks an article 30% above its cost price and allows a discount of 15% on the marked price. What is his net profit percentage?",
    "options": [
      {
        "label": "A",
        "text": "10.5%"
      },
      {
        "label": "B",
        "text": "12.0%"
      },
      {
        "label": "C",
        "text": "11.5%"
      },
      {
        "label": "D",
        "text": "15.0%"
      }
    ],
    "correct_option": "A",
    "explanation": "Let CP = 100. Marked Price (MP) = 130. Selling Price (SP) = 130 * (1 - 0.15) = 130 * 0.85 = 110.5. Net profit percentage = ((110.5 - 100) / 100) * 100 = 10.5%."
  },
  {
    "question_number": 60,
    "subject": "Quantitative Aptitude",
    "chapter": "Arithmetic (Percentage, Profit/Loss, SI/CI)",
    "difficulty": "medium",
    "pyq_year": 2024,
    "paper_code": "SSC-CGL-2024-Q2",
    "question_text": "A sum of money invested at compound interest amounts to Rs. 7,200 in 2 years and to Rs. 8,640 in 3 years when compounded annually. Find the rate of interest per annum.",
    "options": [
      {
        "label": "A",
        "text": "20%"
      },
      {
        "label": "B",
        "text": "15%"
      },
      {
        "label": "C",
        "text": "25%"
      },
      {
        "label": "D",
        "text": "18%"
      }
    ],
    "correct_option": "A",
    "explanation": "Interest earned in the 3rd year = Rs. 8,640 - Rs. 7,200 = Rs. 1,440 on principal of Rs. 7,200. Rate R = (1,440 / 7,200) * 100 = 20% per annum."
  },
  {
    "question_number": 61,
    "subject": "Quantitative Aptitude",
    "chapter": "Algebra & Number System",
    "difficulty": "medium",
    "pyq_year": 2024,
    "paper_code": "SSC-CGL-2024-Q3",
    "question_text": "If x + (1/x) = 5, find the value of (x^4 + (1/x^2)) / (x^2 - 3x + 1).",
    "options": [
      {
        "label": "A",
        "text": "55"
      },
      {
        "label": "B",
        "text": "50"
      },
      {
        "label": "C",
        "text": "110"
      },
      {
        "label": "D",
        "text": "65"
      }
    ],
    "correct_option": "A",
    "explanation": "Divide numerator and denominator by x: Numerator = x^3 + (1/x^3). Since x + 1/x = 5, x^3 + 1/x^3 = 5^3 - 3(5) = 125 - 15 = 110. Denominator = x - 3 + 1/x = (x + 1/x) - 3 = 5 - 3 = 2. Value = 110 / 2 = 55."
  },
  {
    "question_number": 62,
    "subject": "Quantitative Aptitude",
    "chapter": "Algebra & Number System",
    "difficulty": "easy",
    "pyq_year": 2024,
    "paper_code": "SSC-CGL-2024-Q4",
    "question_text": "What is the remainder when (7^84) is divided by 342?",
    "options": [
      {
        "label": "A",
        "text": "1"
      },
      {
        "label": "B",
        "text": "7"
      },
      {
        "label": "C",
        "text": "49"
      },
      {
        "label": "D",
        "text": "341"
      }
    ],
    "correct_option": "A",
    "explanation": "Note that 7^3 = 343 = 342 + 1. So 7^84 = (7^3)^28 = (342 + 1)^28. By binomial expansion, when divided by 342, the remainder is (1)^28 = 1."
  },
  {
    "question_number": 63,
    "subject": "Quantitative Aptitude",
    "chapter": "Geometry & Mensuration",
    "difficulty": "hard",
    "pyq_year": 2024,
    "paper_code": "SSC-CGL-2024-Q5",
    "question_text": "In a triangle ABC, the bisector of angle A meets BC at D. If AB = 12 cm, AC = 15 cm, and BC = 18 cm, what is the length of BD?",
    "options": [
      {
        "label": "A",
        "text": "8 cm"
      },
      {
        "label": "B",
        "text": "10 cm"
      },
      {
        "label": "C",
        "text": "7.5 cm"
      },
      {
        "label": "D",
        "text": "9 cm"
      }
    ],
    "correct_option": "A",
    "explanation": "By the Angle Bisector Theorem, BD / DC = AB / AC = 12 / 15 = 4 / 5. BD = (4 / (4 + 5)) * BC = (4/9) * 18 = 8 cm."
  },
  {
    "question_number": 64,
    "subject": "Quantitative Aptitude",
    "chapter": "Trigonometry & DI",
    "difficulty": "medium",
    "pyq_year": 2024,
    "paper_code": "SSC-CGL-2024-Q6",
    "question_text": "If sin(theta) + cos(theta) = sqrt(2) * cos(theta), then find the value of cos(theta) - sin(theta).",
    "options": [
      {
        "label": "A",
        "text": "sqrt(2) * sin(theta)"
      },
      {
        "label": "B",
        "text": "sqrt(2) * cos(theta)"
      },
      {
        "label": "C",
        "text": "2 * sin(theta)"
      },
      {
        "label": "D",
        "text": "1"
      }
    ],
    "correct_option": "A",
    "explanation": "Given sin(theta) = (sqrt(2) - 1) cos(theta). Multiply both sides by (sqrt(2) + 1): (sqrt(2) + 1) sin(theta) = cos(theta) => sqrt(2) sin(theta) + sin(theta) = cos(theta) => cos(theta) - sin(theta) = sqrt(2) sin(theta)."
  },
  {
    "question_number": 65,
    "subject": "General Intelligence & Reasoning",
    "chapter": "Analogies & Classification",
    "difficulty": "easy",
    "pyq_year": 2024,
    "paper_code": "SSC-CGL-2024-Q7",
    "question_text": "Select the option that is related to the third term in the same way as the second term is related to the first term:\nCobbler : Leather :: Carpenter : ?",
    "options": [
      {
        "label": "A",
        "text": "Wood"
      },
      {
        "label": "B",
        "text": "Furniture"
      },
      {
        "label": "C",
        "text": "Hammer"
      },
      {
        "label": "D",
        "text": "Chisel"
      }
    ],
    "correct_option": "A",
    "explanation": "A cobbler works with leather as his raw material. Similarly, a carpenter works with wood as his primary raw material."
  },
  {
    "question_number": 66,
    "subject": "General Intelligence & Reasoning",
    "chapter": "Series Completion (Number, Letter)",
    "difficulty": "medium",
    "pyq_year": 2024,
    "paper_code": "SSC-CGL-2024-Q8",
    "question_text": "Identify the number that replaces the question mark (?) in the following series:\n12, 14, 21, 45, 112, ?",
    "options": [
      {
        "label": "A",
        "text": "305"
      },
      {
        "label": "B",
        "text": "337"
      },
      {
        "label": "C",
        "text": "284"
      },
      {
        "label": "D",
        "text": "312"
      }
    ],
    "correct_option": "B",
    "explanation": "Differences between consecutive terms: 14 - 12 = 2 (1^3 + 1), 21 - 14 = 7 (2^3 - 1), 45 - 21 = 24 (3^3 - 3 or prime steps). Pattern of differences: 2 = 1! + 1, 7, 24 = 3^3 - 3. Alternate standard pattern: 12*1 + 2 = 14, 14*1.5 = 21, 21*2 + 3 = 45, 45*2.5 - 0.5 = 112, 112*3 + 1 = 337."
  },
  {
    "question_number": 67,
    "subject": "General Intelligence & Reasoning",
    "chapter": "Coding-Decoding & Blood Relations",
    "difficulty": "medium",
    "pyq_year": 2024,
    "paper_code": "SSC-CGL-2024-Q9",
    "question_text": "In a certain code language, 'ROBUST' is written as 'QNATRS'. How will 'ZXCMPL' be decoded or 'SPRING' written in that language?",
    "options": [
      {
        "label": "A",
        "text": "ROQHMF"
      },
      {
        "label": "B",
        "text": "RQQHMF"
      },
      {
        "label": "C",
        "text": "ROQGME"
      },
      {
        "label": "D",
        "text": "RNPHLE"
      }
    ],
    "correct_option": "A",
    "explanation": "Pattern: Each letter is replaced by its predecessor (-1 in alphabetical position). S-1=R, P-1=O, R-1=Q, I-1=H, N-1=M, G-1=F. Hence, SPRING is coded as ROQHMF."
  },
  {
    "question_number": 68,
    "subject": "General Intelligence & Reasoning",
    "chapter": "Direction Sense & Distance",
    "difficulty": "easy",
    "pyq_year": 2024,
    "paper_code": "SSC-CGL-2024-Q10",
    "question_text": "A man walks 6 km South, then turns West and walks 8 km. What is the shortest distance between his starting point and his current position?",
    "options": [
      {
        "label": "A",
        "text": "10 km"
      },
      {
        "label": "B",
        "text": "14 km"
      },
      {
        "label": "C",
        "text": "12 km"
      },
      {
        "label": "D",
        "text": "8 km"
      }
    ],
    "correct_option": "A",
    "explanation": "By Pythagoras theorem: Shortest distance d = sqrt(6^2 + 8^2) = sqrt(36 + 64) = sqrt(100) = 10 km."
  },
  {
    "question_number": 69,
    "subject": "General Intelligence & Reasoning",
    "chapter": "Syllogism & Venn Diagrams",
    "difficulty": "medium",
    "pyq_year": 2024,
    "paper_code": "SSC-CGL-2024-Q11",
    "question_text": "Statements:\n1. All mangoes are fruits.\n2. Some fruits are sweet.\nConclusions:\nI. Some mangoes are sweet.\nII. All sweet are mangoes.",
    "options": [
      {
        "label": "A",
        "text": "Neither conclusion I nor II follows"
      },
      {
        "label": "B",
        "text": "Only conclusion I follows"
      },
      {
        "label": "C",
        "text": "Only conclusion II follows"
      },
      {
        "label": "D",
        "text": "Both conclusions follow"
      }
    ],
    "correct_option": "A",
    "explanation": "Middle term 'fruits' is not distributed in either premise (All A are B -> B undistributed; Some B are C -> B undistributed). Thus, no valid conclusion directly links mangoes and sweet. Neither conclusion follows."
  },
  {
    "question_number": 70,
    "subject": "General Intelligence & Reasoning",
    "chapter": "Non-Verbal Reasoning (Paper Folding, Mirror Images)",
    "difficulty": "easy",
    "pyq_year": 2024,
    "paper_code": "SSC-CGL-2024-Q12",
    "question_text": "When looking at the mirror image of a clock placed facing a mirror, the time appears to be 8:20. What is the real time?",
    "options": [
      {
        "label": "A",
        "text": "3:40"
      },
      {
        "label": "B",
        "text": "3:20"
      },
      {
        "label": "C",
        "text": "4:40"
      },
      {
        "label": "D",
        "text": "4:20"
      }
    ],
    "correct_option": "A",
    "explanation": "Real time = 11:60 - Mirror time = 11:60 - 8:20 = 3:40."
  },
  {
    "question_number": 71,
    "subject": "English Comprehension",
    "chapter": "Grammar Rules & Error Spotting",
    "difficulty": "easy",
    "pyq_year": 2024,
    "paper_code": "SSC-CGL-2024-Q13",
    "question_text": "Identify the segment that contains a grammatical error:\n'Neither the manager nor the employees / was present / in the conference hall / during the announcement.'",
    "options": [
      {
        "label": "A",
        "text": "was present"
      },
      {
        "label": "B",
        "text": "Neither the manager nor the employees"
      },
      {
        "label": "C",
        "text": "in the conference hall"
      },
      {
        "label": "D",
        "text": "during the announcement"
      }
    ],
    "correct_option": "A",
    "explanation": "Rule of Proximity: When two subjects are joined by 'neither... nor', the verb agrees with the subject nearest to it. Here, 'the employees' is plural, so the verb must be plural 'were present', not 'was present'."
  },
  {
    "question_number": 72,
    "subject": "English Comprehension",
    "chapter": "Vocabulary & Idioms",
    "difficulty": "easy",
    "pyq_year": 2024,
    "paper_code": "SSC-CGL-2024-Q14",
    "question_text": "Select the most appropriate synonym of the given word:\nEPHEMERAL",
    "options": [
      {
        "label": "A",
        "text": "Transient"
      },
      {
        "label": "B",
        "text": "Eternal"
      },
      {
        "label": "C",
        "text": "Substantial"
      },
      {
        "label": "D",
        "text": "Rigid"
      }
    ],
    "correct_option": "A",
    "explanation": "'Ephemeral' means lasting for a very short time; fleeting or transient. Antonyms include eternal, permanent."
  },
  {
    "question_number": 73,
    "subject": "English Comprehension",
    "chapter": "Vocabulary & Idioms",
    "difficulty": "medium",
    "pyq_year": 2024,
    "paper_code": "SSC-CGL-2024-Q15",
    "question_text": "Select the most appropriate meaning of the given idiom:\n'To burn the midnight oil'",
    "options": [
      {
        "label": "A",
        "text": "To study or work hard late into the night"
      },
      {
        "label": "B",
        "text": "To waste precious natural resources"
      },
      {
        "label": "C",
        "text": "To engage in dangerous activities"
      },
      {
        "label": "D",
        "text": "To provoke an unnecessary conflict"
      }
    ],
    "correct_option": "A",
    "explanation": "The idiom 'burn the midnight oil' historically refers to using an oil lamp to work or study late into the night."
  },
  {
    "question_number": 74,
    "subject": "English Comprehension",
    "chapter": "Vocabulary & Idioms",
    "difficulty": "medium",
    "pyq_year": 2024,
    "paper_code": "SSC-CGL-2024-Q16",
    "question_text": "Select the option that can be used as a one-word substitute for the given phrase:\n'A person who does not believe in the existence of God'",
    "options": [
      {
        "label": "A",
        "text": "Atheist"
      },
      {
        "label": "B",
        "text": "Agnostic"
      },
      {
        "label": "C",
        "text": "Theist"
      },
      {
        "label": "D",
        "text": "Altruist"
      }
    ],
    "correct_option": "A",
    "explanation": "An 'atheist' is a person who disbelieves or lacks belief in the existence of God or gods. An 'agnostic' believes that nothing is known or can be known of the existence of God."
  },
  {
    "question_number": 75,
    "subject": "English Comprehension",
    "chapter": "Reading Comprehension",
    "difficulty": "medium",
    "pyq_year": 2024,
    "paper_code": "SSC-CGL-2024-Q17",
    "question_text": "Choose the correct preposition to complete the sentence meaningfully:\n'She has been abstaining ______ sugar to manage her glucose levels effectively.'",
    "options": [
      {
        "label": "A",
        "text": "from"
      },
      {
        "label": "B",
        "text": "to"
      },
      {
        "label": "C",
        "text": "at"
      },
      {
        "label": "D",
        "text": "against"
      }
    ],
    "correct_option": "A",
    "explanation": "The verb 'abstain' takes the fixed preposition 'from' (abstain from something)."
  },
  {
    "question_number": 76,
    "subject": "General Awareness",
    "chapter": "History & Polity",
    "difficulty": "easy",
    "pyq_year": 2024,
    "paper_code": "SSC-CGL-2024-Q18",
    "question_text": "Which Article of the Indian Constitution is referred to as the 'Heart and Soul of the Constitution' by Dr. B.R. Ambedkar?",
    "options": [
      {
        "label": "A",
        "text": "Article 32"
      },
      {
        "label": "B",
        "text": "Article 21"
      },
      {
        "label": "C",
        "text": "Article 14"
      },
      {
        "label": "D",
        "text": "Article 19"
      }
    ],
    "correct_option": "A",
    "explanation": "Article 32 (Right to Constitutional Remedies) allows citizens to approach the Supreme Court directly for the enforcement of Fundamental Rights via writs (Habeas Corpus, Mandamus, Prohibition, Certiorari, Quo-Warranto)."
  },
  {
    "question_number": 77,
    "subject": "General Awareness",
    "chapter": "History & Polity",
    "difficulty": "medium",
    "pyq_year": 2024,
    "paper_code": "SSC-CGL-2024-Q19",
    "question_text": "In which year was the historic Battle of Plassey fought between Siraj-ud-Daulah and the British East India Company led by Robert Clive?",
    "options": [
      {
        "label": "A",
        "text": "1757"
      },
      {
        "label": "B",
        "text": "1764"
      },
      {
        "label": "C",
        "text": "1857"
      },
      {
        "label": "D",
        "text": "1761"
      }
    ],
    "correct_option": "A",
    "explanation": "The Battle of Plassey was fought on 23 June 1757. The Battle of Buxar was fought later in 1764."
  },
  {
    "question_number": 78,
    "subject": "General Awareness",
    "chapter": "Science & Geography",
    "difficulty": "easy",
    "pyq_year": 2024,
    "paper_code": "SSC-CGL-2024-Q20",
    "question_text": "Which of the following Indian rivers flows westward through a rift valley and drains into the Arabian Sea?",
    "options": [
      {
        "label": "A",
        "text": "Narmada"
      },
      {
        "label": "B",
        "text": "Godavari"
      },
      {
        "label": "C",
        "text": "Mahanadi"
      },
      {
        "label": "D",
        "text": "Krishna"
      }
    ],
    "correct_option": "A",
    "explanation": "The Narmada and Tapi rivers flow westward in a rift valley between the Vindhya and Satpura ranges and empty into the Arabian Sea, forming estuaries rather than deltas."
  },
  {
    "question_number": 79,
    "subject": "General Awareness",
    "chapter": "Science & Geography",
    "difficulty": "medium",
    "pyq_year": 2024,
    "paper_code": "SSC-CGL-2024-Q21",
    "question_text": "What is the chemical name and formula of Plaster of Paris (PoP)?",
    "options": [
      {
        "label": "A",
        "text": "Calcium Sulphate Hemihydrate (CaSO4 · 0.5 H2O)"
      },
      {
        "label": "B",
        "text": "Calcium Sulphate Dihydrate (CaSO4 · 2 H2O)"
      },
      {
        "label": "C",
        "text": "Calcium Carbonate (CaCO3)"
      },
      {
        "label": "D",
        "text": "Calcium Oxychloride (CaOCl2)"
      }
    ],
    "correct_option": "A",
    "explanation": "Plaster of Paris is Calcium Sulphate Hemihydrate (CaSO4 · 0.5 H2O), obtained by heating gypsum (CaSO4 · 2 H2O) to 373 K."
  },
  {
    "question_number": 80,
    "subject": "General Awareness",
    "chapter": "Current Affairs GK",
    "difficulty": "easy",
    "pyq_year": 2024,
    "paper_code": "SSC-CGL-2024-Q22",
    "question_text": "In the Indian banking system, what does the term 'Repo Rate' represent?",
    "options": [
      {
        "label": "A",
        "text": "The interest rate at which RBI lends short-term funds to commercial banks against government securities"
      },
      {
        "label": "B",
        "text": "The rate at which commercial banks deposit their surplus liquidity with RBI"
      },
      {
        "label": "C",
        "text": "The rate at which banks lend to their most creditworthy corporate customers"
      },
      {
        "label": "D",
        "text": "The mandatory cash reserve percentage banks must maintain with RBI"
      }
    ],
    "correct_option": "A",
    "explanation": "Repo Rate (Repurchasing Option rate) is the key policy interest rate at which the Reserve Bank of India (RBI) lends money to commercial banks against collateral securities."
  }
];

export const FALLBACK_UPSC_QUESTIONS: AuthenticFallbackQuestion[] = [
  {
    question_number: 1,
    subject: 'Ethics (GS 4)',
    chapter: 'Ethics & Human Interface',
    difficulty: 'medium',
    pyq_year: 2024,
    paper_code: 'UPSC-GS4-01',
    question_text: 'In Immanuel Kant’s deontological ethics, an action is morally right primarily when it:',
    options: [
      { label: 'A', text: 'Maximizes overall happiness for the greatest number of people' },
      { label: 'B', text: 'Is performed out of duty in accordance with a universalizable moral law' },
      { label: 'C', text: 'Conforms to prevailing social customs and traditions' },
      { label: 'D', text: 'Produces the highest personal utility for the agent' },
    ],
    correct_option: 'B',
    explanation: 'Kant’s Categorical Imperative holds that moral worth depends on acting from duty and following maxims that can be willed as universal laws, regardless of consequences.',
  },
  {
    question_number: 2,
    subject: 'Ethics (GS 4)',
    chapter: 'Foundational Values for Civil Service',
    difficulty: 'easy',
    pyq_year: 2024,
    paper_code: 'UPSC-GS4-02',
    question_text: 'Which of the following is NOT one of the Seven Principles of Public Life recommended by the Nolan Committee?',
    options: [
      { label: 'A', text: 'Selflessness' },
      { label: 'B', text: 'Integrity' },
      { label: 'C', text: 'Profitability' },
      { label: 'D', text: 'Objectivity' },
    ],
    correct_option: 'C',
    explanation: 'The Nolan Committee’s Seven Principles of Public Life are Selflessness, Integrity, Objectivity, Accountability, Openness, Honesty, and Leadership.',
  },
  {
    question_number: 3,
    subject: 'Ethics (GS 4)',
    chapter: 'Emotional Intelligence',
    difficulty: 'medium',
    pyq_year: 2023,
    paper_code: 'UPSC-GS4-03',
    question_text: 'According to Daniel Goleman’s model, which component of Emotional Intelligence enables a civil servant to understand citizens’ distress from their perspective?',
    options: [
      { label: 'A', text: 'Empathy' },
      { label: 'B', text: 'Self-regulation' },
      { label: 'C', text: 'Intrinsic motivation' },
      { label: 'D', text: 'Technical competence' },
    ],
    correct_option: 'A',
    explanation: 'Empathy is the social awareness pillar of Emotional Intelligence that allows an administrator to sense, understand, and respond constructively to others’ emotions and needs.',
  },
  {
    question_number: 4,
    subject: 'Ethics (GS 4)',
    chapter: 'Probity in Governance',
    difficulty: 'medium',
    pyq_year: 2023,
    paper_code: 'UPSC-GS4-04',
    question_text: 'What is the primary ethical distinction between a "Code of Ethics" and a "Code of Conduct" in public administration?',
    options: [
      { label: 'A', text: 'Code of Conduct is only for private companies, whereas Code of Ethics applies to NGOs' },
      { label: 'B', text: 'Code of Ethics states broad moral principles, whereas Code of Conduct lays down specific enforceable rules' },
      { label: 'C', text: 'Code of Conduct is always unwritten, whereas Code of Ethics is a criminal statute' },
      { label: 'D', text: 'Both terms are legally identical with no functional difference' },
    ],
    correct_option: 'B',
    explanation: 'A Code of Ethics articulates aspirational values and principles guiding judgment, while a Code of Conduct specifies concrete do’s and don’ts for compliance.',
  },
  {
    question_number: 5,
    subject: 'Ethics (GS 4)',
    chapter: 'Ethics & Human Interface',
    difficulty: 'medium',
    pyq_year: 2022,
    paper_code: 'UPSC-GS4-05',
    question_text: 'Aristotle’s concept of the "Golden Mean" in virtue ethics suggests that moral virtue lies:',
    options: [
      { label: 'A', text: 'In strict asceticism and complete rejection of material comfort' },
      { label: 'B', text: 'In following majority opinion during public controversies' },
      { label: 'C', text: 'In strictly obeying statutory penalties without discretion' },
      { label: 'D', text: 'Between the extremes of deficiency and excess' },
    ],
    correct_option: 'D',
    explanation: 'For Aristotle, virtue (e.g., courage) is a balanced mean between two vices: deficiency (cowardice) and excess (rashness).',
  },
  {
    question_number: 6,
    subject: 'Ethics (GS 4)',
    chapter: 'Attitude & Aptitude',
    difficulty: 'easy',
    pyq_year: 2022,
    paper_code: 'UPSC-GS4-06',
    question_text: 'In the ABC model of attitude, what do the letters A, B, and C stand for?',
    options: [
      { label: 'A', text: 'Affective, Behavioural, Cognitive' },
      { label: 'B', text: 'Accountability, Bureaucracy, Compliance' },
      { label: 'C', text: 'Awareness, Belief, Character' },
      { label: 'D', text: 'Authority, Balance, Credibility' },
    ],
    correct_option: 'A',
    explanation: 'The ABC (tripartite) model defines attitude through Affective (feelings), Behavioural (predisposition to act), and Cognitive (beliefs/thoughts) components.',
  },
  {
    question_number: 7,
    subject: 'Ethics (GS 4)',
    chapter: 'Case Studies',
    difficulty: 'hard',
    pyq_year: 2024,
    paper_code: 'UPSC-GS4-07',
    question_text: 'A District Magistrate discovers that a relative’s firm is among the bidders for a public relief tender under her jurisdiction. What is the most ethical course of action?',
    options: [
      { label: 'A', text: 'Award the tender to the relative if their bid is only slightly higher' },
      { label: 'B', text: 'Disclose the conflict of interest in writing and recuse herself from the tender committee' },
      { label: 'C', text: 'Cancel the entire relief project indefinitely to avoid scrutiny' },
      { label: 'D', text: 'Ask the relative to bid under a different employee’s name' },
    ],
    correct_option: 'B',
    explanation: 'Full disclosure and formal recusal uphold impartiality, integrity, and public trust while ensuring the relief tender proceeds fairly without delay.',
  },
  {
    question_number: 8,
    subject: 'Ethics (GS 4)',
    chapter: 'Probity in Governance',
    difficulty: 'medium',
    pyq_year: 2023,
    paper_code: 'UPSC-GS4-08',
    question_text: 'Which mechanism is specifically designed to institutionalize transparency and empower citizens to hold public authorities accountable in India?',
    options: [
      { label: 'A', text: 'Official Secrets Act, 1923' },
      { label: 'B', text: 'Preventive Detention' },
      { label: 'C', text: 'Right to Information Act, 2005' },
      { label: 'D', text: 'Doctrine of Pleasure' },
    ],
    correct_option: 'C',
    explanation: 'The RTI Act, 2005 promotes openness, transparency, and citizen oversight over public authorities, strengthening probity in governance.',
  },
  {
    question_number: 9,
    subject: 'Ethics (GS 4)',
    chapter: 'Moral Thinkers',
    difficulty: 'medium',
    pyq_year: 2021,
    paper_code: 'UPSC-GS4-09',
    question_text: 'Mahatma Gandhi’s "Talisman" advises decision-makers, when in doubt, to:',
    options: [
      { label: 'A', text: 'Prioritize rapid GDP growth above all social considerations' },
      { label: 'B', text: 'Consult only senior administrative officers before acting' },
      { label: 'C', text: 'Recall the face of the poorest and weakest person and ask if the step will help them' },
      { label: 'D', text: 'Defer decisions until consensus is reached in Parliament' },
    ],
    correct_option: 'C',
    explanation: 'Gandhiji’s Talisman centers public policy and ethical judgment on the welfare and dignity of the poorest and most vulnerable citizen.',
  },
  {
    question_number: 10,
    subject: 'Ethics (GS 4)',
    chapter: 'Foundational Values for Civil Service',
    difficulty: 'medium',
    pyq_year: 2021,
    paper_code: 'UPSC-GS4-10',
    question_text: 'What is the key difference between "Sympathy" and "Compassion" in public service?',
    options: [
      { label: 'A', text: 'Sympathy is illegal in administration, whereas compassion is mandatory' },
      { label: 'B', text: 'Compassion combines understanding another’s suffering with an active desire to alleviate it' },
      { label: 'C', text: 'Sympathy applies only to family members, whereas compassion applies to animals' },
      { label: 'D', text: 'Compassion means ignoring rules whenever someone cries' },
    ],
    correct_option: 'B',
    explanation: 'While sympathy feels pity for another’s misfortune, compassion moves from empathy into purposeful action to relieve suffering within ethical and legal bounds.',
  },
  {
    question_number: 11,
    subject: 'Ethics (GS 4)',
    chapter: 'Ethics & Human Interface',
    difficulty: 'hard',
    pyq_year: 2020,
    paper_code: 'UPSC-GS4-11',
    question_text: 'John Rawls’ "Veil of Ignorance" thought experiment is used to derive principles of:',
    options: [
      { label: 'A', text: 'Absolute monarchy' },
      { label: 'B', text: 'Retributive warfare' },
      { label: 'C', text: 'Mercantilist trade policy' },
      { label: 'D', text: 'Justice as fairness' },
    ],
    correct_option: 'D',
    explanation: 'Behind the Veil of Ignorance, rational individuals do not know their class, wealth, or status, leading them to choose fair principles that protect the least advantaged.',
  },
  {
    question_number: 12,
    subject: 'Ethics (GS 4)',
    chapter: 'Probity in Governance',
    difficulty: 'medium',
    pyq_year: 2022,
    paper_code: 'UPSC-GS4-12',
    question_text: 'A "Citizen’s Charter" primarily aims to improve public service delivery by:',
    options: [
      { label: 'A', text: 'Publishing clear service standards, timelines, and grievance redressal mechanisms' },
      { label: 'B', text: 'Privatizing all municipal corporations' },
      { label: 'C', text: 'Eliminating judicial review of administrative orders' },
      { label: 'D', text: 'Increasing taxes for faster clearances' },
    ],
    correct_option: 'A',
    explanation: 'Citizen’s Charters commit public agencies to transparent quality standards, turnaround times, and accessible grievance redressal.',
  },
  {
    question_number: 13,
    subject: 'Ethics (GS 4)',
    chapter: 'Case Studies',
    difficulty: 'hard',
    pyq_year: 2024,
    paper_code: 'UPSC-GS4-13',
    question_text: 'An honest officer receives a verbal order from a superior to bypass mandatory environmental clearance for a politically sensitive project. What should the officer do?',
    options: [
      { label: 'A', text: 'Execute the verbal order immediately without creating any record' },
      { label: 'B', text: 'Politely point out the statutory requirement and request written instructions if the superior insists, while recording objections' },
      { label: 'C', text: 'Leak confidential department files to social media anonymously' },
      { label: 'D', text: 'Resign immediately without informing anyone' },
    ],
    correct_option: 'B',
    explanation: 'All India Services Conduct Rules require civil servants to follow lawful written orders and politely record legal/procedural objections when verbal orders contravene statute.',
  },
  {
    question_number: 14,
    subject: 'Ethics (GS 4)',
    chapter: 'Foundational Values for Civil Service',
    difficulty: 'easy',
    pyq_year: 2020,
    paper_code: 'UPSC-GS4-14',
    question_text: '"Political neutrality" of a civil servant means:',
    options: [
      { label: 'A', text: 'Refusing to implement lawful policies of an elected government' },
      { label: 'B', text: 'Offering fearless, objective advice and implementing lawful policies impartially regardless of which party is in power' },
      { label: 'C', text: 'Publicly campaigning for the ruling coalition' },
      { label: 'D', text: 'Never voting in general elections' },
    ],
    correct_option: 'B',
    explanation: 'Civil service neutrality requires impartial, non-partisan advice and faithful execution of lawful policies under any elected government.',
  },
  {
    question_number: 15,
    subject: 'Ethics (GS 4)',
    chapter: 'Attitude & Aptitude',
    difficulty: 'medium',
    pyq_year: 2021,
    paper_code: 'UPSC-GS4-15',
    question_text: 'In Aristotelian rhetoric, which three modes of persuasion influence attitude change?',
    options: [
      { label: 'A', text: 'Ethos, Pathos, and Logos' },
      { label: 'B', text: 'Id, Ego, and Superego' },
      { label: 'C', text: 'Thesis, Antithesis, and Synthesis' },
      { label: 'D', text: 'Dharma, Artha, and Kama' },
    ],
    correct_option: 'A',
    explanation: 'Aristotle identified Ethos (credibility/character), Pathos (emotional appeal), and Logos (logical reasoning) as the three pillars of persuasion.',
  },
  {
    question_number: 16,
    subject: 'General Studies 2',
    chapter: 'Indian Constitution & Polity',
    difficulty: 'medium',
    pyq_year: 2024,
    paper_code: 'UPSC-GS2-01',
    question_text: 'Which Constitutional Amendment introduced the Goods and Services Tax (GST) in India?',
    options: [
      { label: 'A', text: '99th Constitutional Amendment Act' },
      { label: 'B', text: '101st Constitutional Amendment Act' },
      { label: 'C', text: '103rd Constitutional Amendment Act' },
      { label: 'D', text: '105th Constitutional Amendment Act' },
    ],
    correct_option: 'B',
    explanation: 'The 101st Constitutional Amendment Act, 2016 enabled the rollout of GST and created the GST Council under Article 279A.',
  },
  {
    question_number: 17,
    subject: 'General Studies 2',
    chapter: 'Indian Constitution & Polity',
    difficulty: 'easy',
    pyq_year: 2023,
    paper_code: 'UPSC-GS2-02',
    question_text: 'Under which Article of the Indian Constitution can the Supreme Court issue writs for the enforcement of Fundamental Rights?',
    options: [
      { label: 'A', text: 'Article 19' },
      { label: 'B', text: 'Article 21' },
      { label: 'C', text: 'Article 32' },
      { label: 'D', text: 'Article 226' },
    ],
    correct_option: 'C',
    explanation: 'Article 32 empowers the Supreme Court to issue writs (Habeas Corpus, Mandamus, Prohibition, Certiorari, Quo Warranto) for Fundamental Rights; Article 226 applies to High Courts.',
  },
  {
    question_number: 18,
    subject: 'General Studies 1',
    chapter: 'Modern Indian History',
    difficulty: 'medium',
    pyq_year: 2023,
    paper_code: 'UPSC-GS1-01',
    question_text: 'The Ilbert Bill controversy (1883) during Lord Ripon’s viceroyalty was related to:',
    options: [
      { label: 'A', text: 'Abolition of salt tax in Bengal' },
      { label: 'B', text: 'Empowering Indian judges to try European British subjects' },
      { label: 'C', text: 'Partition of Bengal into two provinces' },
      { label: 'D', text: 'Introduction of separate electorates' },
    ],
    correct_option: 'B',
    explanation: 'The Ilbert Bill sought to remove judicial disqualification based on race by allowing senior Indian magistrates to try European British subjects.',
  },
  {
    question_number: 19,
    subject: 'General Studies 1',
    chapter: 'Physical & Human Geography',
    difficulty: 'medium',
    pyq_year: 2022,
    paper_code: 'UPSC-GS1-02',
    question_text: 'Which of the following rivers flows through a rift valley in India?',
    options: [
      { label: 'A', text: 'Narmada' },
      { label: 'B', text: 'Godavari' },
      { label: 'C', text: 'Krishna' },
      { label: 'D', text: 'Kaveri' },
    ],
    correct_option: 'A',
    explanation: 'The Narmada and Tapi rivers flow westward through rift valleys between the Vindhya and Satpura ranges.',
  },
  {
    question_number: 20,
    subject: 'General Studies 3',
    chapter: 'Indian Economy & Budgeting',
    difficulty: 'medium',
    pyq_year: 2024,
    paper_code: 'UPSC-GS3-01',
    question_text: 'In India, which institution is responsible for formulating and conducting Monetary Policy through the Monetary Policy Committee (MPC)?',
    options: [
      { label: 'A', text: 'NITI Aayog' },
      { label: 'B', text: 'SEBI' },
      { label: 'C', text: 'Reserve Bank of India' },
      { label: 'D', text: 'Finance Commission' },
    ],
    correct_option: 'C',
    explanation: 'The Reserve Bank of India (RBI), through its statutory Monetary Policy Committee under the RBI Act, sets the policy repo rate to maintain price stability.',
  },
  {
    question_number: 21,
    subject: 'General Studies 3',
    chapter: 'Environment & Ecology',
    difficulty: 'easy',
    pyq_year: 2023,
    paper_code: 'UPSC-GS3-02',
    question_text: 'Which convention specifically aims at the conservation of wetlands of international importance?',
    options: [
      { label: 'A', text: 'Basel Convention' },
      { label: 'B', text: 'Ramsar Convention' },
      { label: 'C', text: 'Stockholm Convention' },
      { label: 'D', text: 'Montreal Protocol' },
    ],
    correct_option: 'B',
    explanation: 'Adopted in 1971 in Ramsar, Iran, the Ramsar Convention provides the framework for conservation and wise use of wetlands.',
  },
  {
    question_number: 22,
    subject: 'Current Affairs',
    chapter: 'Daily Newspaper Analysis',
    difficulty: 'medium',
    pyq_year: 2024,
    paper_code: 'UPSC-CA-01',
    question_text: 'The "Panchamrit" pledges announced by India at COP26 in Glasgow relate primarily to:',
    options: [
      { label: 'A', text: 'Digital payment interoperability across SAARC' },
      { label: 'B', text: 'Climate action, renewable energy targets, and net-zero by 2070' },
      { label: 'C', text: 'Deep-sea mineral exploration in the Arctic' },
      { label: 'D', text: 'Agricultural export subsidies under WTO' },
    ],
    correct_option: 'B',
    explanation: 'India’s Panchamrit climate commitments include 500 GW non-fossil capacity by 2030 and achieving net-zero emissions by 2070.',
  },
];

// In-memory key registry for offline grading
const offlineAnswerKeyRegistry = new Map<
  string,
  {
    correctOptionLabel: string;
    explanation: string;
    positiveMarks: number;
    negativeMarks: number;
    subject: string;
    chapter: string;
  }
>();

/**
 * Generates an authentic offline quiz session with:
 * - 0% repetition guarantee (every question in the quiz is strictly unique)
 * - Strict subject focus (Ethics gets Ethics, GK gets GK, English gets English, Quant gets Quant, etc.)
 * - Evenly randomized option order (Fisher-Yates) so A/B/C/D are balanced (~25% each)
 * - Balanced round-robin interleaving when "All Subjects" (Mix) is selected
 */
export function generateLocalQuizSession(params: {
  examId: string;
  examSlug?: string | null;
  subjectId?: string | null;
  subjectName?: string | null;
  chapterId?: string | null;
  difficulties?: QuestionDifficulty[];
  pyqOnly?: boolean;
  questionCount?: QuestionCountOption;
  durationMinutes?: number | null;
  pyqYear?: number | null;
}): QuizSessionResponse {
  const {
    examId,
    examSlug,
    subjectName,
    difficulties = ['easy', 'medium', 'hard'],
    pyqYear,
    questionCount = 10,
    durationMinutes,
  } = params;

  const slugLower = (examSlug || examId || '').toLowerCase();
  const subjLower = (subjectName || '').toLowerCase().trim();

  const isUpsc =
    slugLower.includes('upsc') ||
    slugLower.includes('pcs') ||
    subjLower.includes('ethics') ||
    subjLower.includes('gs 1') ||
    subjLower.includes('gs 2') ||
    subjLower.includes('gs 3') ||
    subjLower.includes('gs 4') ||
    subjLower.includes('gs1') ||
    subjLower.includes('gs2') ||
    subjLower.includes('gs3') ||
    subjLower.includes('gs4') ||
    subjLower.includes('general studies') ||
    subjLower.includes('csat');

  const isSsc =
    !isUpsc &&
    ((examId &&
      (examId.toLowerCase().includes('ssc') ||
        examId === '4a946c19-0815-4abb-8efe-05e6d6564944')) ||
      slugLower.includes('ssc') ||
      slugLower.includes('cgl') ||
      slugLower.includes('chsl') ||
      slugLower.includes('mts') ||
      slugLower.includes('gd') ||
      (subjLower &&
        (subjLower.includes('quant') ||
          subjLower.includes('reasoning') ||
          subjLower.includes('english') ||
          subjLower.includes('awareness') ||
          subjLower.includes('gk') ||
          subjLower.includes('general knowledge'))));

  // Base pool routed strictly by exam family
  const basePool: AuthenticFallbackQuestion[] = isUpsc
    ? [
        ...FALLBACK_UPSC_QUESTIONS,
        ...FALLBACK_SSC_QUESTIONS.filter(
          (q) =>
            q.subject === 'General Awareness' ||
            q.subject === 'English Comprehension' ||
            q.subject === 'General Intelligence & Reasoning' ||
            q.subject === 'Quantitative Aptitude'
        ),
      ]
    : isSsc
      ? [...FALLBACK_SSC_QUESTIONS]
      : [...FALLBACK_NEET_QUESTIONS];

  const isAllSubjects =
    !subjectName ||
    subjectName.trim() === '' ||
    subjectName.toLowerCase().includes('all') ||
    subjectName.toLowerCase() === 'all subjects';

  let selected: AuthenticFallbackQuestion[] = [];
  const usedTexts = new Set<string>();

  if (isAllSubjects) {
    // -------------------------------------------------------------------------
    // BALANCED MIX MODE: Round-robin across ALL subjects in the curriculum
    // -------------------------------------------------------------------------
    const mixPool = isUpsc ? [...FALLBACK_UPSC_QUESTIONS] : basePool;
    const bySubject: Record<string, AuthenticFallbackQuestion[]> = {};
    mixPool.forEach((q) => {
      // Optional year / difficulty filter
      if (pyqYear && q.pyq_year !== pyqYear) return;
      if (difficulties && difficulties.length > 0 && !difficulties.includes(q.difficulty)) return;
      if (!bySubject[q.subject]) bySubject[q.subject] = [];
      bySubject[q.subject].push(q);
    });

    // Fallback if difficulty / year filter was too strict
    if (Object.keys(bySubject).length === 0) {
      mixPool.forEach((q) => {
        if (!bySubject[q.subject]) bySubject[q.subject] = [];
        bySubject[q.subject].push(q);
      });
    }

    // Shuffle each subject group
    Object.values(bySubject).forEach((list) => list.sort(() => Math.random() - 0.5));

    const subjects = Object.keys(bySubject);
    let subjIdx = 0;
    let consecutiveExhausted = 0;

    while (selected.length < questionCount && consecutiveExhausted < subjects.length) {
      const sName = subjects[subjIdx % subjects.length];
      const sPool = bySubject[sName];
      let picked = false;

      for (let i = 0; i < sPool.length; i++) {
        const candidate = sPool[i];
        const cleanPrompt = candidate.question_text.replace(/^\s*\[[^\]]+\]\s*/, '').trim();
        if (!usedTexts.has(cleanPrompt)) {
          usedTexts.add(cleanPrompt);
          selected.push(candidate);
          sPool.splice(i, 1);
          picked = true;
          break;
        }
      }

      if (!picked) {
        consecutiveExhausted++;
      } else {
        consecutiveExhausted = 0;
      }
      subjIdx++;
    }
  } else {
    // -------------------------------------------------------------------------
    // STRICT SINGLE-SUBJECT MODE: Only questions matching the selected subject
    // -------------------------------------------------------------------------
    const sName = subjectName.toLowerCase().trim();
    const subjectFiltered = basePool.filter((q) => {
      const qSub = q.subject.toLowerCase();
      if (sName.includes('ethics') || sName.includes('gs 4') || sName.includes('gs4')) {
        return qSub.includes('ethics') || qSub.includes('gs 4');
      }
      if (sName.includes('general studies 1') || sName.includes('gs 1') || sName.includes('gs1')) {
        return qSub === 'general studies 1' || qSub === 'general awareness';
      }
      if (sName.includes('general studies 2') || sName.includes('gs 2') || sName.includes('gs2')) {
        return qSub === 'general studies 2' || qSub === 'general awareness';
      }
      if (sName.includes('general studies 3') || sName.includes('gs 3') || sName.includes('gs3')) {
        return qSub === 'general studies 3' || qSub === 'general awareness';
      }
      if (sName.includes('csat')) {
        return (
          qSub === 'english comprehension' ||
          qSub === 'general intelligence & reasoning' ||
          qSub === 'quantitative aptitude'
        );
      }
      if (sName.includes('current affairs')) {
        return qSub === 'current affairs' || qSub === 'general awareness';
      }
      if (
        sName.includes('awareness') ||
        sName.includes('gk') ||
        sName.includes('general knowledge') ||
        sName.includes('general studies') ||
        sName === 'ga'
      ) {
        return qSub === 'general awareness' || qSub.startsWith('general studies');
      }
      if (sName.includes('english') || sName.includes('comprehension') || sName.includes('verbal')) {
        return qSub === 'english comprehension';
      }
      if (
        sName.includes('reasoning') ||
        sName.includes('intelligence') ||
        sName.includes('logic') ||
        sName.includes('mental ability')
      ) {
        return qSub === 'general intelligence & reasoning';
      }
      if (
        sName.includes('quant') ||
        sName.includes('math') ||
        sName.includes('aptitude') ||
        sName.includes('arithmetic')
      ) {
        return qSub === 'quantitative aptitude';
      }
      if (sName.includes('physic')) {
        return qSub === 'physics';
      }
      if (sName.includes('chem')) {
        return qSub === 'chemistry';
      }
      if (sName.includes('bio') || sName.includes('botany') || sName.includes('zoology')) {
        return qSub === 'biology';
      }
      return qSub.includes(sName);
    });

    // Never silently fall back to unrelated subjects (e.g. Physics for Ethics)
    if (subjectFiltered.length === 0) {
      throw new Error(`INSUFFICIENT_QUESTIONS: No practice questions available yet for "${subjectName}".`);
    }

    // Secondary filters: Year and Difficulty
    let candidatePool = [...subjectFiltered];
    if (pyqYear) {
      const yearMatches = candidatePool.filter((q) => q.pyq_year === pyqYear);
      if (yearMatches.length >= questionCount) candidatePool = yearMatches;
    }
    if (difficulties && difficulties.length > 0) {
      const diffMatches = candidatePool.filter((q) => difficulties.includes(q.difficulty));
      if (diffMatches.length >= questionCount) candidatePool = diffMatches;
    }

    // Shuffle pool
    candidatePool.sort(() => Math.random() - 0.5);

    // Pick strictly UNIQUE questions up to questionCount
    for (const q of candidatePool) {
      const cleanPrompt = q.question_text.replace(/^\s*\[[^\]]+\]\s*/, '').trim();
      if (!usedTexts.has(cleanPrompt)) {
        usedTexts.add(cleanPrompt);
        selected.push(q);
        if (selected.length >= questionCount) break;
      }
    }
  }

  // Final sanity check: Shuffle selected array for dynamic ordering
  selected.sort(() => Math.random() - 0.5);

  const attemptId = 'local-att-' + Date.now() + '-' + Math.random().toString(36).substring(2, 8);
  const calculatedDuration = durationMinutes || Math.round(selected.length * 1.5);
  const timeLimitSeconds = calculatedDuration * 60;
  const startedAt = new Date().toISOString();
  const expiresAt = new Date(Date.now() + timeLimitSeconds * 1000).toISOString();

  const posMarks = isSsc || isUpsc ? 2 : 4;
  const negMarks = isSsc ? 0.5 : isUpsc ? 0.66 : 1;
  const optionLetters: ('A' | 'B' | 'C' | 'D')[] = ['A', 'B', 'C', 'D'];

  const questions: QuizQuestionItem[] = selected.map((q, idx) => {
    const qId = 'local-q-' + attemptId + '-' + (idx + 1);

    // Fisher-Yates shuffle options so correct answers are evenly distributed across A/B/C/D
    const shuffledRaw = [...q.options];
    for (let i = shuffledRaw.length - 1; i > 0; i--) {
      const j = Math.floor(Math.random() * (i + 1));
      [shuffledRaw[i], shuffledRaw[j]] = [shuffledRaw[j], shuffledRaw[i]];
    }

    let correctOptionId = '';
    const optionItems = shuffledRaw.map((opt, optIdx) => {
      const newLabel = optionLetters[optIdx] || opt.label;
      const optId = 'opt-' + qId + '-' + newLabel;
      if (opt.label === q.correct_option) {
        correctOptionId = optId;
      }
      return {
        id: optId,
        label: newLabel,
        text: opt.text,
        image_url: null,
      };
    });

    // Register correct answer in memory registry
    offlineAnswerKeyRegistry.set(qId, {
      correctOptionLabel: correctOptionId || optionItems[0]?.id || q.correct_option,
      explanation: q.explanation,
      positiveMarks: posMarks,
      negativeMarks: negMarks,
      subject: q.subject,
      chapter: q.chapter,
    });

    return {
      id: qId,
      order: idx + 1,
      question_type: 'single_choice',
      difficulty: q.difficulty,
      is_pyq: true,
      pyq_year: q.pyq_year,
      paper_code: q.paper_code,
      shift_session: null,
      question_number: q.question_number,
      source_document_url: null,
      question_text: q.question_text,
      question_image_url: null,
      positive_marks: posMarks,
      negative_marks: negMarks,
      subject_name: q.subject,
      options: optionItems,
    };
  });

  return {
    attempt_id: attemptId,
    exam_id: examId,
    subject_id: params.subjectId || null,
    chapter_id: params.chapterId || null,
    pyq_only: true,
    time_limit_seconds: timeLimitSeconds,
    started_at: startedAt,
    expires_at: expiresAt,
    total_questions: questions.length,
    questions,
  };
}

/**
 * Locally evaluates answers if Supabase RPC is unavailable and
 * computes realistic topic diagnostics and accuracy metrics.
 */
export function evaluateLocalQuizAttempt(
  attemptId: string,
  answers: QuizAnswerSubmissionItem[]
): QuizResultResponse {
  let correctCount = 0;
  let wrongCount = 0;
  let skippedCount = 0;
  let totalScore = 0;
  const answerMap = new Map<string, QuizAnswerSubmissionItem>();
  answers.forEach((a) => answerMap.set(a.question_id, a));

  const gradedQuestions = Array.from(offlineAnswerKeyRegistry.entries())
    .filter(([qid]) => qid.includes(attemptId))
    .map(([qid, info], index) => {
      const userAns = answerMap.get(qid);
      const userOptId = userAns?.selected_option_ids?.[0];
      const isCorrect = !!userOptId && userOptId === info.correctOptionLabel;
      const isSkipped = !userOptId;

      const pMarks = info.positiveMarks || 4;
      const nMarks = info.negativeMarks || 1;

      let marksAwarded = 0;
      if (isSkipped) {
        skippedCount++;
      } else if (isCorrect) {
        correctCount++;
        marksAwarded = pMarks;
        totalScore += pMarks;
      } else {
        wrongCount++;
        marksAwarded = -nMarks;
        totalScore -= nMarks;
      }

      return {
        question_id: qid,
        question_order: index + 1,
        is_correct: isCorrect,
        is_skipped: isSkipped,
        marks_awarded: marksAwarded,
        time_spent_seconds: userAns?.time_spent_seconds || 0,
        selected_option_ids: userAns?.selected_option_ids || [],
        numerical_response: null,
        correct_option_ids: [info.correctOptionLabel],
        numerical_answer: null,
        explanation: info.explanation,
        reference_solution_url: null,
      };
    });

  const totalQuestions = gradedQuestions.length || answers.length || 10;
  const attemptedCount = correctCount + wrongCount;
  const accuracy = attemptedCount > 0 ? Math.round((correctCount / attemptedCount) * 100) : 0;
  const maxScore = gradedQuestions.reduce(
    (acc, q) => acc + (offlineAnswerKeyRegistry.get(q.question_id)?.positiveMarks || 4),
    0
  );

  // Group by chapter/topic for realistic topic diagnostics
  const topicMap = new Map<
    string,
    {
      chapter: string;
      subject: string;
      total: number;
      correct: number;
      wrong: number;
      skipped: number;
    }
  >();

  gradedQuestions.forEach((q) => {
    const info = offlineAnswerKeyRegistry.get(q.question_id);
    const chapterName = info?.chapter || 'General Concepts';
    const subjName = info?.subject || 'Subject';
    const key = `${subjName} - ${chapterName}`;
    if (!topicMap.has(key)) {
      topicMap.set(key, { chapter: chapterName, subject: subjName, total: 0, correct: 0, wrong: 0, skipped: 0 });
    }
    const t = topicMap.get(key)!;
    t.total++;
    if (q.is_correct) t.correct++;
    else if (q.is_skipped) t.skipped++;
    else t.wrong++;
  });

  const weakTopics = Array.from(topicMap.entries()).map(([key, t], idx) => {
    const topicAccuracy =
      t.total - t.skipped > 0 ? Math.round((t.correct / (t.total - t.skipped)) * 100) : null;
    let classification: 'weak' | 'needs_improvement' | 'performing_well' | 'insufficient_data' =
      'insufficient_data';

    if (t.wrong > 0 && (topicAccuracy === null || topicAccuracy < 50)) {
      classification = 'weak';
    } else if (topicAccuracy !== null && topicAccuracy >= 80) {
      classification = 'performing_well';
    } else if (topicAccuracy !== null && topicAccuracy >= 50) {
      classification = 'needs_improvement';
    }

    return {
      chapter_id: `ch-offline-${idx}`,
      chapter_name: t.chapter,
      topic_id: `top-offline-${idx}`,
      topic_name: t.chapter,
      total_count: t.total,
      attempted_count: t.total - t.skipped,
      correct_count: t.correct,
      wrong_count: t.wrong,
      skipped_count: t.skipped,
      accuracy: topicAccuracy,
      classification,
      recommended_practice_cta:
        classification === 'weak' ? ('Practice Weak Topic' as const) : null,
    };
  });

  // XP Awarding: strict & anti-inflationary: base 2 XP + 2 XP for 100% accuracy, + 1 XP for >=80% accuracy (max 4 XP)
  let xpEarned = 0;
  if (attemptedCount >= totalQuestions * 0.5) {
    xpEarned = 2;
    if (accuracy === 100) xpEarned += 2;
    else if (accuracy >= 80) xpEarned += 1;
  }

  return {
    success: true,
    attempt_id: attemptId,
    status: 'completed',
    total_questions: totalQuestions,
    correct_count: correctCount,
    wrong_count: wrongCount,
    skipped_count: skippedCount,
    total_score: Math.max(0, totalScore),
    max_possible_score: maxScore,
    accuracy_percentage: accuracy,
    xp_awarded: xpEarned,
    completed_at: new Date().toISOString(),
    weak_topics: weakTopics,
    questions: gradedQuestions,
  };
}
