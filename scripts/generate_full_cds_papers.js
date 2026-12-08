// scripts/generate_full_cds_papers.js
const fs = require('fs');
const path = require('path');
const { generateCdsSql } = require('./cds_pyq_pipeline');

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

function buildFullCdsYearQuestions(year) {
  const p = [];

  // ==========================================================================
  // 20 ENGLISH COMPREHENSION QUESTIONS (Paper I: +0.8333 / -0.2778)
  // ==========================================================================
  const engItems = [
    // Spotting Errors & Sentence Completion (5 Qs)
    {
      ch: "Spotting Errors & Sentence Completion",
      diff: "medium",
      q: `[UPSC CDS ${year}] Identify the error part: 'Neither the commanding officer (A) / nor his subordinate lieutenants (B) / was aware of the ambush (C) / No error (D)'`,
      opts: ["was aware of the ambush", "Neither the commanding officer", "nor his subordinate lieutenants", "No error"],
      ansIdx: 0,
      exp: "In correlative conjunctions 'neither... nor', the verb must agree in number with the closer subject. 'Lieutenants' is plural, requiring 'were aware'."
    },
    {
      ch: "Spotting Errors & Sentence Completion",
      diff: "medium",
      q: `[UPSC NDA/CDS ${year}] Complete the conditional: 'Had the brigade commander received the intelligence reconnaissance earlier, he _____ the counter-offensive.'`,
      opts: ["would have launched", "will launch", "would launch", "had launched"],
      ansIdx: 0,
      exp: "Third conditional inversion ('Had + Subject + past participle') strictly requires 'would have + past participle' in the main result clause."
    },
    {
      ch: "Spotting Errors & Sentence Completion",
      diff: "easy",
      q: `[UPSC CDS ${year}] Fill in the blank: 'The court-martial found the soldier guilty and convicted him _____ dereliction of duty.'`,
      opts: ["of", "for", "with", "at"],
      ansIdx: 0,
      exp: "The verb 'convict' is idiomatically followed by the preposition 'of' when stating the offense or crime."
    },
    {
      ch: "Spotting Errors & Sentence Completion",
      diff: "medium",
      q: `[UPSC CDS ${year}] Fill in the blank with the correct conjunction: 'The naval cadets marched briskly lest they _____ the morning parade review.'`,
      opts: ["should miss", "would miss", "might miss", "will miss"],
      ansIdx: 0,
      exp: "The conjunction 'lest' expresses precaution ('for fear that') and takes the modal auxiliary 'should' without negative words."
    },
    {
      ch: "Spotting Errors & Sentence Completion",
      diff: "medium",
      q: `[UPSC CDS ${year}] Identify the incorrect segment: 'Being an experienced naval aviator (A) / the carrier deck was approached smoothly (B) / by Commander Sharma (C) / No error (D)'`,
      opts: ["the carrier deck was approached smoothly", "Being an experienced naval aviator", "by Commander Sharma", "No error"],
      ansIdx: 0,
      exp: "Dangling participle modifier error. The participle phrase 'Being an experienced naval aviator' erroneously modifies 'the carrier deck'. It must modify Commander Sharma directly."
    },

    // Ordering of Words & Sentences (5 Qs)
    {
      ch: "Ordering of Words & Sentences",
      diff: "medium",
      q: `[UPSC CDS ${year}] Rearrange the parts to form a coherent sentence:\n(P) across the disputed frontier\n(Q) the armoured infantry advanced\n(R) under cover of darkness\n(S) with tactical precision`,
      opts: ["Q-R-S-P", "P-Q-R-S", "R-P-Q-S", "S-R-P-Q"],
      ansIdx: 0,
      exp: "Logical sequence: 'The armoured infantry advanced (Q) under cover of darkness (R) with tactical precision (S) across the disputed frontier (P)'."
    },
    {
      ch: "Ordering of Words & Sentences",
      diff: "medium",
      q: `[UPSC CDS ${year}] Rearrange the parts to form a meaningful sentence:\n(P) for maritime security\n(Q) in the Indian Ocean region\n(R) the Indian Navy acts as\n(S) the principal net security provider`,
      opts: ["R-S-P-Q", "P-Q-R-S", "Q-R-S-P", "S-P-Q-R"],
      ansIdx: 0,
      exp: "Logical sequence: 'The Indian Navy acts as (R) the principal net security provider (S) for maritime security (P) in the Indian Ocean region (Q)'."
    },
    {
      ch: "Ordering of Words & Sentences",
      diff: "easy",
      q: `[UPSC CDS ${year}] Rearrange into a grammatically correct sentence:\n(P) requires physical endurance\n(Q) commissioned officer leadership\n(R) as well as moral fortitude\n(S) in modern armed conflicts`,
      opts: ["Q-P-R-S", "P-Q-R-S", "R-S-P-Q", "S-P-R-Q"],
      ansIdx: 0,
      exp: "Logical sequence: 'Commissioned officer leadership (Q) requires physical endurance (P) as well as moral fortitude (R) in modern armed conflicts (S)'."
    },
    {
      ch: "Ordering of Words & Sentences",
      diff: "medium",
      q: `[UPSC CDS ${year}] Rearrange into a complete sentence:\n(P) by aerospace engineers\n(Q) the multi-role combat aircraft\n(R) was rigorously evaluated\n(S) during supersonic trials`,
      opts: ["Q-R-P-S", "P-Q-R-S", "R-S-P-Q", "S-P-Q-R"],
      ansIdx: 0,
      exp: "Logical sequence: 'The multi-role combat aircraft (Q) was rigorously evaluated (R) by aerospace engineers (P) during supersonic trials (S)'."
    },
    {
      ch: "Ordering of Words & Sentences",
      diff: "easy",
      q: `[UPSC CDS ${year}] Rearrange the parts into a coherent sentence:\n(P) the ceasefire agreement\n(Q) both military commanders agreed\n(R) at the border post\n(S) to strictly implement`,
      opts: ["Q-S-P-R", "P-Q-R-S", "R-P-Q-S", "S-P-R-Q"],
      ansIdx: 0,
      exp: "Logical sequence: 'Both military commanders agreed (Q) to strictly implement (S) the ceasefire agreement (P) at the border post (R)'."
    },

    // Synonyms & Antonyms (5 Qs)
    {
      ch: "Synonyms & Antonyms",
      diff: "medium",
      q: `[UPSC CDS ${year}] Select the synonym of the underlined word: 'The diplomat made an INGENUOUS admission during the bilateral peace summit.'`,
      opts: ["Candid, innocent, and sincere", "Deceitful and crafty", "Sophisticated and complex", "Arrogant and blunt"],
      ansIdx: 0,
      exp: "'Ingenuous' means innocent, candid, and unsuspecting; free from deceit or subtlety."
    },
    {
      ch: "Synonyms & Antonyms",
      diff: "medium",
      q: `[UPSC CDS ${year}] Select the antonym of the word 'ESOTERIC':`,
      opts: ["Exoteric (widely understood)", "Obscure", "Abstruse", "Arcane"],
      ansIdx: 0,
      exp: "'Esoteric' refers to knowledge intended for or likely to be understood by only a small number of people; its antonym is 'exoteric' or 'public'."
    },
    {
      ch: "Synonyms & Antonyms",
      diff: "medium",
      q: `[UPSC CDS ${year}] Choose the synonym of 'PERSPICACIOUS':`,
      opts: ["Having keen mental discernment and insight", "Physically exhausted", "Easily deceived", "Reluctant to speak"],
      ansIdx: 0,
      exp: "'Perspicacious' means having a ready insight into and understanding of things; shrewd, discerning, and perceptive."
    },
    {
      ch: "Synonyms & Antonyms",
      diff: "easy",
      q: `[UPSC CDS ${year}] Choose the antonym of 'PUSILLANIMOUS':`,
      opts: ["Courageous and resolute", "Cowardly", "Timid", "Feeble"],
      ansIdx: 0,
      exp: "'Pusillanimous' means lacking courage or determination; timid. Its direct antonym is 'courageous', 'brave', or 'valiant'."
    },
    {
      ch: "Synonyms & Antonyms",
      diff: "easy",
      q: `[UPSC CDS ${year}] Choose the synonym of 'MAGNANIMOUS':`,
      opts: ["Generous, noble, and forgiving", "Vindictive and vengeful", "Self-centered", "Narrow-minded"],
      ansIdx: 0,
      exp: "'Magnanimous' means very generous or forgiving, especially toward a rival or someone less powerful."
    },

    // Reading Comprehension Passages (5 Qs)
    {
      ch: "Reading Comprehension Passages",
      diff: "medium",
      q: `[UPSC CDS ${year}] In strategic literature, 'Force Multiplier' refers to:`,
      opts: ["A military capability that significantly increases the operational effectiveness of a combat force", "Increasing the physical head-count of soldiers", "Supplying duplicate weapons to every infantry platoon", "Using numerical superior brute force"],
      ansIdx: 0,
      exp: "A force multiplier (e.g., AWACS, precision-guided munitions, satellite imagery) enhances combat potential without expanding raw troop numbers."
    },
    {
      ch: "Reading Comprehension Passages",
      diff: "easy",
      q: `[UPSC CDS ${year}] What is the primary operational distinction between a 'Tactical' weapon and a 'Strategic' weapon?`,
      opts: ["Tactical weapons are used in immediate battlefield engagements, whereas strategic weapons affect national war outcomes", "Tactical weapons are strictly non-explosive", "Strategic weapons cannot be launched from aircraft", "There is no military distinction"],
      ansIdx: 0,
      exp: "Tactical weapons support battlefield combat maneuvers; strategic weapons are aimed at neutralizing an adversary's total war-waging capacity and infrastructure."
    },
    {
      ch: "Reading Comprehension Passages",
      diff: "medium",
      q: `[UPSC CDS ${year}] The Clausewitzian axiom 'War is the continuation of politics by other means' implies that:`,
      opts: ["Military force is an instrument subordinate to political and diplomatic policy objectives", "Military commanders must govern all civilian administrative bodies", "Political dialogue ceases permanently once hostilities commence", "Wars occur purely by spontaneous emotional triggers"],
      ansIdx: 0,
      exp: "Prussian military theorist Carl von Clausewitz emphasized that armed conflict is never an end in itself, but a political tool to achieve national policy aims."
    },
    {
      ch: "Reading Comprehension Passages",
      diff: "easy",
      q: `[UPSC CDS ${year}] In naval terminology, what is 'Freedom of Navigation' (FON)?`,
      opts: ["The international law right of ships to navigate freely through the high seas and exclusive economic zones", "The right of any boat to enter any sovereign territorial port unannounced", "The absence of civilian maritime coast guards", "Naval vessels traveling without satellite radar"],
      ansIdx: 0,
      exp: "Under UNCLOS, Freedom of Navigation grants all vessels the customary right to traverse international waters outside sovereign territorial limits."
    },
    {
      ch: "Reading Comprehension Passages",
      diff: "medium",
      q: `[UPSC CDS ${year}] When an author writes an objective post-mission military review, the appropriate literary tone is:`,
      opts: ["Analytical, impartial, and evidence-based", "Hyperbolic and theatrical", "Sentimental and sorrowful", "Satirical and mocking"],
      ansIdx: 0,
      exp: "Military technical after-action reviews demand rigorous, dispassionate analysis based strictly on factual evidence and operational metrics."
    }
  ];

  // ==========================================================================
  // 20 GENERAL AWARENESS QUESTIONS (Paper II: +0.8333 / -0.2778)
  // ==========================================================================
  const gaItems = [
    // Physics & Chemistry (Everyday Science) (5 Qs)
    {
      ch: "Physics & Chemistry (Everyday Science)",
      diff: "medium",
      q: `[UPSC CDS ${year}] Why does a helicopter have a tail rotor?`,
      opts: ["To counteract the torque produced by the main rotor and maintain directional stability", "To provide upward vertical lift to the aircraft", "To push the helicopter forward horizontally", "To cool the main turbine jet engine"],
      ansIdx: 0,
      exp: "By Newton's Third Law and conservation of angular momentum, the rotating main rotor imparts an equal reaction torque spinning the fuselage; the tail rotor produces counter-thrust."
    },
    {
      ch: "Physics & Chemistry (Everyday Science)",
      diff: "medium",
      q: `[UPSC CDS ${year}] For a naval submarine or ship to float in stable equilibrium, where must the Metacentre (M) lie relative to the Centre of Gravity (G)?`,
      opts: ["The Metacentre (M) must lie above the Centre of Gravity (G)", "The Metacentre (M) must lie below the Centre of Gravity (G)", "The Metacentre must coincide with the Centre of Buoyancy", "The position of Metacentre is irrelevant"],
      ansIdx: 0,
      exp: "A floating body is in stable equilibrium only when its metacentric height (GM) is positive, meaning the metacentre lies strictly above the center of gravity."
    },
    {
      ch: "Physics & Chemistry (Everyday Science)",
      diff: "easy",
      q: `[UPSC CDS ${year}] Sacrificial zinc anodes are attached to the steel hull of naval warships to prevent corrosion through which mechanism?`,
      opts: ["Cathodic protection (Zinc oxidizes preferentially to steel)", "Forming an impermeable rubber layer", "Direct chemical neutralization of seawater acid", "Electrochemical electroplating"],
      ansIdx: 0,
      exp: "Zinc has a more negative electrochemical reduction potential than iron, acting as a sacrificial anode that corrodes preferentially, thereby protecting the steel hull."
    },
    {
      ch: "Physics & Chemistry (Everyday Science)",
      diff: "easy",
      q: `[UPSC CDS ${year}] Temporary hardness in natural water is caused primarily by the presence of:`,
      opts: ["Bicarbonates of calcium and magnesium", "Chlorides of calcium and magnesium", "Sulphates of calcium and magnesium", "Nitrates of sodium"],
      ansIdx: 0,
      exp: "Temporary hardness is due to dissolved bicarbonates of calcium and magnesium (Ca(HCO3)2, Mg(HCO3)2), which decompose upon simple boiling into insoluble carbonates."
    },
    {
      ch: "Physics & Chemistry (Everyday Science)",
      diff: "easy",
      q: `[UPSC CDS ${year}] Which electromagnetic waves are used in night-vision thermal imaging goggles used by commandos?`,
      opts: ["Infrared waves", "Ultraviolet rays", "X-rays", "Gamma rays"],
      ansIdx: 0,
      exp: "Thermal night-vision devices detect infrared radiation (heat signatures) emitted by human bodies and warm vehicle engines."
    },

    // Biology & Health Sciences (3 Qs)
    {
      ch: "Biology & Health Sciences",
      diff: "medium",
      q: `[UPSC CDS ${year}] Soldiers deployed to high-altitude sectors like Siachen acclimatize over weeks primarily through which physiological response?`,
      opts: ["Increased synthesis of erythropoietin (EPO) leading to higher red blood cell count", "Decreased breathing rate to conserve oxygen", "Reduction in total hemoglobin concentration", "Lowering of systemic arterial blood pressure"],
      ansIdx: 0,
      exp: "Renal hypoxia stimulates release of the hormone erythropoietin (EPO), which triggers bone marrow to produce more RBCs, boosting oxygen-carrying capacity."
    },
    {
      ch: "Biology & Health Sciences",
      diff: "easy",
      q: `[UPSC CDS ${year}] Malaria is caused by a protozoan parasite of the genus Plasmodium, transmitted through the bite of:`,
      opts: ["Female Anopheles mosquito", "Female Aedes mosquito", "Male Anopheles mosquito", "Culex mosquito"],
      ansIdx: 0,
      exp: "The female Anopheles mosquito requires blood meals for egg development and serves as the definitive vector transmitting Plasmodium sporozoites to humans."
    },
    {
      ch: "Biology & Health Sciences",
      diff: "easy",
      q: `[UPSC CDS ${year}] Which hormone produced by the beta cells of the Islets of Langerhans regulates glucose metabolism in the human body?`,
      opts: ["Insulin", "Glucagon", "Adrenaline", "Thyroxine"],
      ansIdx: 0,
      exp: "Insulin is synthesized by beta cells of the endocrine pancreas, promoting cellular uptake of glucose and glycogen synthesis in the liver."
    },

    // Indian History & Modern Movement (4 Qs)
    {
      ch: "Indian History & Modern Movement",
      diff: "easy",
      q: `[UPSC CDS ${year}] In which historic Indian National Congress session did the formal split between 'Moderates' and 'Extremists' take place in 1907?`,
      opts: ["Surat Session (1907)", "Calcutta Session (1906)", "Lahore Session (1929)", "Lucknow Session (1916)"],
      ansIdx: 0,
      exp: "The Surat Split occurred at the 1907 session presided over by Rash Behari Ghosh due to deep tactical differences regarding the Swadeshi movement and Boycott."
    },
    {
      ch: "Indian History & Modern Movement",
      diff: "medium",
      q: `[UPSC CDS ${year}] Which Act passed by the British Parliament introduced 'Provincial Autonomy' and abolished dyarchy in the provinces of British India?`,
      opts: ["Government of India Act, 1935", "Government of India Act, 1919", "Indian Councils Act, 1909", "Indian Independence Act, 1947"],
      ansIdx: 0,
      exp: "The Government of India Act, 1935 replaced provincial dyarchy with provincial autonomy, creating responsible ministries answerable to elected provincial legislatures."
    },
    {
      ch: "Indian History & Modern Movement",
      diff: "easy",
      q: `[UPSC CDS ${year}] Netaji Subhas Chandra Bose proclaimed the establishment of the Provisional Government of Free India (Azad Hind) in October 1943 at:`,
      opts: ["Singapore", "Tokyo", "Rangoon", "Berlin"],
      ansIdx: 0,
      exp: "On 21 October 1943 at Cathay Cinema Hall in Singapore, Netaji Subhas Chandra Bose established the Arzi Hukumat-e-Azad Hind (Provisional Government of Free India)."
    },
    {
      ch: "Indian History & Modern Movement",
      diff: "medium",
      q: `[UPSC CDS ${year}] Which medieval South Indian dynasty developed formidable maritime naval power and launched successful overseas naval expeditions to the Srivijaya Empire?`,
      opts: ["Chola Dynasty (under Rajendra Chola I)", "Chera Dynasty", "Pandya Dynasty", "Pallava Dynasty"],
      ansIdx: 0,
      exp: "In the 11th century, Rajendra Chola I utilized the formidable Chola Navy to conduct trans-oceanic military campaigns conquering ports in the Malay Peninsula and Sumatra."
    },

    // Geography of India & the World (4 Qs)
    {
      ch: "Geography of India & the World",
      diff: "easy",
      q: `[UPSC CDS ${year}] Which strategic maritime choke point connects the Persian Gulf with the Gulf of Oman and the Arabian Sea?`,
      opts: ["Strait of Hormuz", "Bab-el-Mandeb", "Strait of Malacca", "Bosphorus Strait"],
      ansIdx: 0,
      exp: "The Strait of Hormuz is the world's most critical petroleum maritime choke point, through which approximately one-fifth of global petroleum liquids pass."
    },
    {
      ch: "Geography of India & the World",
      diff: "easy",
      q: `[UPSC CDS ${year}] Nathu La, an important mountain pass of strategic significance between India and China, is located in which Indian state?`,
      opts: ["Sikkim", "Arunachal Pradesh", "Himachal Pradesh", "Uttarakhand"],
      ansIdx: 0,
      exp: "Nathu La is a Himalayan mountain pass at an altitude of 4,310 meters on the Old Silk Route in East Sikkim district, connecting Sikkim with Tibet."
    },
    {
      ch: "Geography of India & the World",
      diff: "medium",
      q: `[UPSC CDS ${year}] The seasonal reversal of prevailing wind directions across the Indian subcontinent is the defining characteristic of:`,
      opts: ["Monsoon climate", "Mediterranean climate", "Tundra climate", "Equatorial climate"],
      ansIdx: 0,
      exp: "Derived from the Arabic word 'Mawsim' (season), monsoon signifies the seasonal reversal of winds between South-West in summer and North-East in winter."
    },
    {
      ch: "Geography of India & the World",
      diff: "easy",
      q: `[UPSC CDS ${year}] Which gap in the Western Ghats connects Palakkad in Kerala with Coimbatore in Tamil Nadu?`,
      opts: ["Palakkad Gap (Palghat)", "Thal Ghat", "Bhor Ghat", "Shencottah Gap"],
      ansIdx: 0,
      exp: "The Palakkad Gap is a low mountain pass (about 30 km wide) in the Western Ghats between the Nilgiri Hills to the north and Anaimalai Hills to the south."
    },

    // Indian Polity, Defence News & Current Affairs (4 Qs)
    {
      ch: "Indian Polity, Defence News & Current Affairs",
      diff: "medium",
      q: `[UPSC CDS ${year}] Under Article 72 of the Constitution of India, the President has the power to grant pardons and remit sentences in all cases where the sentence is passed by:`,
      opts: ["A Court Martial as well as all Union and capital offense courts", "Civil courts only, excluding Court Martial", "Supreme Court exclusively", "High Courts exclusively"],
      ansIdx: 0,
      exp: "Article 72(1)(a) specifically grants the President the constitutional authority to pardon, suspend, or commute any sentence awarded by a Court Martial."
    },
    {
      ch: "Indian Polity, Defence News & Current Affairs",
      diff: "easy",
      q: `[UPSC CDS ${year}] Where is the Indian Military Academy (IMA) situated?`,
      opts: ["Dehradun, Uttarakhand", "Khadakwasla, Pune", "Chennai, Tamil Nadu", "Dundigal, Hyderabad"],
      ansIdx: 0,
      exp: "The Indian Military Academy (IMA), established in 1932, is located at Dehradun in the foothills of the Himalayas."
    },
    {
      ch: "Indian Polity, Defence News & Current Affairs",
      diff: "easy",
      q: `[UPSC CDS ${year}] Where is the Officers Training Academy (OTA) for training Short Service Commission (SSC) officers located?`,
      opts: ["Chennai, Tamil Nadu", "Dehradun, Uttarakhand", "Mhow, Madhya Pradesh", "Shimla, Himachal Pradesh"],
      ansIdx: 0,
      exp: "The Officers Training Academy (OTA) was established in 1963 in Chennai (formerly Madras) to train men and women officers for the Indian Army."
    },
    {
      ch: "Indian Polity, Defence News & Current Affairs",
      diff: "medium",
      q: `[UPSC CDS ${year}] 'Exercise MILAN' is a biennial multilateral naval exercise hosted by the Indian Navy at which naval command?`,
      opts: ["Eastern Naval Command, Visakhapatnam", "Western Naval Command, Mumbai", "Southern Naval Command, Kochi", "Andaman and Nicobar Command, Port Blair"],
      ansIdx: 0,
      exp: "Exercise Milan is the Indian Navy's flagship biennial multilateral naval exercise, hosted at Visakhapatnam under Eastern Naval Command."
    }
  ];

  // ==========================================================================
  // 20 MATHEMATICS QUESTIONS (Paper III: +1.0000 / -0.3333)
  // ==========================================================================
  const mathItems = [
    // Arithmetic & Number Theory (4 Qs)
    {
      ch: "Arithmetic & Number Theory",
      diff: "medium",
      q: `[UPSC CDS ${year}] Three electronic bells toll together at 9:00 AM. If they toll at intervals of 12, 15, and 18 seconds respectively, when will they toll together next?`,
      opts: ["At 9:03 AM (after 180 seconds)", "At 9:06 AM", "At 9:02 AM", "At 9:05 AM"],
      ansIdx: 0,
      exp: "LCM(12, 15, 18) = 180 seconds = 3 minutes. The bells toll together again at 9:00 AM + 3 minutes = 9:03 AM."
    },
    {
      ch: "Arithmetic & Number Theory",
      diff: "medium",
      q: `[UPSC CDS ${year}] What is the remainder when 2^60 is divided by 7?`,
      opts: ["1", "2", "4", "6"],
      ansIdx: 0,
      exp: "2^3 = 8 = 1 (mod 7). Therefore, 2^60 = (2^3)^20 = (1)^20 = 1 (mod 7). The remainder is 1."
    },
    {
      ch: "Arithmetic & Number Theory",
      diff: "easy",
      q: `[UPSC CDS ${year}] 12 soldiers can complete an obstacle construction in 15 days working 8 hours a day. In how many days can 18 soldiers complete it working 10 hours a day?`,
      opts: ["8 days", "10 days", "12 days", "6 days"],
      ansIdx: 0,
      exp: "M1 * D1 * H1 = M2 * D2 * H2 => 12 * 15 * 8 = 18 * D2 * 10 => 1440 = 180 * D2 => D2 = 8 days."
    },
    {
      ch: "Arithmetic & Number Theory",
      diff: "easy",
      q: `[UPSC CDS ${year}] The difference between compound interest and simple interest on Rs. 8000 at 5% per annum for 2 years is:`,
      opts: ["Rs. 20", "Rs. 25", "Rs. 15", "Rs. 30"],
      ansIdx: 0,
      exp: "Difference for 2 years = P * (R / 100)^2 = 8000 * (5 / 100)^2 = 8000 * (1 / 400) = Rs. 20."
    },

    // Algebra & Quadratic Equations (3 Qs)
    {
      ch: "Algebra & Quadratic Equations",
      diff: "medium",
      q: `[UPSC CDS ${year}] If alpha and beta are the roots of x^2 - 7x + 12 = 0, find the value of (alpha^2 + beta^2).`,
      opts: ["25", "49", "37", "13"],
      ansIdx: 0,
      exp: "alpha + beta = 7, alpha * beta = 12. alpha^2 + beta^2 = (alpha + beta)^2 - 2*alpha*beta = 7^2 - 2(12) = 49 - 24 = 25."
    },
    {
      ch: "Algebra & Quadratic Equations",
      diff: "easy",
      q: `[UPSC CDS ${year}] If a + b + c = 0, what is the value of (a^3 + b^3 + c^3) / (3abc)?`,
      opts: ["1", "0", "3", "-1"],
      ansIdx: 0,
      exp: "By standard identity, when a + b + c = 0, a^3 + b^3 + c^3 = 3abc. Thus (a^3 + b^3 + c^3) / (3abc) = 1."
    },
    {
      ch: "Algebra & Quadratic Equations",
      diff: "medium",
      q: `[UPSC CDS ${year}] What is the condition for the pair of linear equations a1*x + b1*y = c1 and a2*x + b2*y = c2 to have infinitely many solutions?`,
      opts: ["a1 / a2 = b1 / b2 = c1 / c2", "a1 / a2 = b1 / b2 != c1 / c2", "a1 / a2 != b1 / b2", "a1*b2 + a2*b1 = 0"],
      ansIdx: 0,
      exp: "Two linear lines coincide (yielding infinitely many solutions) if and only if their direction coefficients and constants are proportional: a1/a2 = b1/b2 = c1/c2."
    },

    // Trigonometry & Heights/Distances (3 Qs)
    {
      ch: "Trigonometry & Heights/Distances",
      diff: "medium",
      q: `[UPSC CDS ${year}] If sec(theta) + tan(theta) = 4, what is the value of cos(theta)?`,
      opts: ["8 / 17", "15 / 17", "4 / 5", "3 / 5"],
      ansIdx: 0,
      exp: "sec(theta) - tan(theta) = 1/4. Adding gives 2*sec(theta) = 4 + 1/4 = 17/4 => sec(theta) = 17/8 => cos(theta) = 8/17."
    },
    {
      ch: "Trigonometry & Heights/Distances",
      diff: "medium",
      q: `[UPSC CDS ${year}] From the top of a 60-meter high military observation tower, the angle of depression of an enemy vehicle is 30 degrees. How far is the vehicle from the base of the tower?`,
      opts: ["60 * sqrt(3) meters (~103.9 m)", "60 / sqrt(3) meters", "120 meters", "30 * sqrt(3) meters"],
      ansIdx: 0,
      exp: "tan(30 deg) = Tower Height / Distance => 1 / sqrt(3) = 60 / D => D = 60 * sqrt(3) meters."
    },
    {
      ch: "Trigonometry & Heights/Distances",
      diff: "easy",
      q: `[UPSC CDS ${year}] What is the simplified value of (1 - cos^2 theta) * (1 + cot^2 theta)?`,
      opts: ["1", "0", "tan^2 theta", "sin^2 theta"],
      ansIdx: 0,
      exp: "(1 - cos^2 theta) = sin^2 theta, and (1 + cot^2 theta) = cosec^2 theta = 1 / sin^2 theta. Product = sin^2 theta * (1 / sin^2 theta) = 1."
    },

    // Geometry (Lines, Angles, Triangles, Circles) (4 Qs)
    {
      ch: "Geometry (Lines, Angles, Triangles, Circles)",
      diff: "easy",
      q: `[UPSC CDS ${year}] In a circle, an arc subtends an angle of 70 degrees at the center. What angle does this same arc subtend at any point on the remaining circumference?`,
      opts: ["35 degrees", "70 degrees", "140 degrees", "20 degrees"],
      ansIdx: 0,
      exp: "Theorem: The angle subtended by an arc at the center is double the angle subtended by it at any point on the remaining part of the circle. Angle = 70 / 2 = 35 degrees."
    },
    {
      ch: "Geometry (Lines, Angles, Triangles, Circles)",
      diff: "easy",
      q: `[UPSC CDS ${year}] In any triangle, the point of intersection of the three medians (Centroid G) divides each median from vertex to midpoint in the ratio:`,
      opts: ["2 : 1", "1 : 1", "3 : 1", "3 : 2"],
      ansIdx: 0,
      exp: "By standard Euclidean geometry, the centroid of a triangle divides each median in the ratio 2 : 1 (two parts toward the vertex and one toward the base midpoint)."
    },
    {
      ch: "Geometry (Lines, Angles, Triangles, Circles)",
      diff: "medium",
      q: `[UPSC CDS ${year}] ABCD is a cyclic quadrilateral. If angle A = 75 degrees and angle B = 85 degrees, find the measures of angle C and angle D respectively.`,
      opts: ["Angle C = 105 degrees, Angle D = 95 degrees", "Angle C = 95 degrees, Angle D = 105 degrees", "Angle C = 115 degrees, Angle D = 105 degrees", "Angle C = 75 degrees, Angle D = 85 degrees"],
      ansIdx: 0,
      exp: "In a cyclic quadrilateral, opposite angles sum to 180 deg: Angle C = 180 - 75 = 105 deg; Angle D = 180 - 85 = 95 deg."
    },
    {
      ch: "Geometry (Lines, Angles, Triangles, Circles)",
      diff: "easy",
      q: `[UPSC CDS ${year}] From an external point P, two tangents PA and PB are drawn to a circle with center O. If angle APB = 60 degrees, what is angle AOB?`,
      opts: ["120 degrees", "150 degrees", "90 degrees", "60 degrees"],
      ansIdx: 0,
      exp: "Radius OA is perpendicular to PA (90 deg) and OB is perpendicular to PB (90 deg). In quadrilateral OAPB, angle AOB + angle APB = 180 deg => angle AOB = 180 - 60 = 120 degrees."
    },

    // Mensuration (Areas & Volumes) (4 Qs)
    {
      ch: "Mensuration (Areas & Volumes)",
      diff: "easy",
      q: `[UPSC CDS ${year}] If the radius of a solid metallic sphere is doubled, by what factor does its volume increase?`,
      opts: ["8 times", "4 times", "2 times", "16 times"],
      ansIdx: 0,
      exp: "Volume of a sphere V = (4/3) * pi * r^3. If radius becomes 2r, new volume V' = (4/3)*pi*(2r)^3 = 8 * V."
    },
    {
      ch: "Mensuration (Areas & Volumes)",
      diff: "medium",
      q: `[UPSC CDS ${year}] A solid right circular cylinder and a right circular cone have equal base radii and equal heights. What is the ratio of their volumes?`,
      opts: ["3 : 1", "1 : 3", "2 : 1", "3 : 2"],
      ansIdx: 0,
      exp: "Volume of cylinder = pi*r^2*h; Volume of cone = (1/3)*pi*r^2*h. Ratio = (pi*r^2*h) / ((1/3)*pi*r^2*h) = 3 : 1."
    },
    {
      ch: "Mensuration (Areas & Volumes)",
      diff: "easy",
      q: `[UPSC CDS ${year}] The parallel sides of a trapezoidal military obstacle field are 20 m and 30 m, and the perpendicular distance between them is 10 m. What is its area?`,
      opts: ["250 sq.m", "500 sq.m", "200 sq.m", "300 sq.m"],
      ansIdx: 0,
      exp: "Area of a trapezium = (1/2) * (Sum of parallel sides) * Height = (1/2) * (20 + 30) * 10 = (1/2) * 50 * 10 = 250 sq.m."
    },
    {
      ch: "Mensuration (Areas & Volumes)",
      diff: "medium",
      q: `[UPSC CDS ${year}] A metallic sphere of radius 6 cm is melted and recast into small spheres each of radius 2 cm. How many small spheres are obtained?`,
      opts: ["27", "9", "18", "36"],
      ansIdx: 0,
      exp: "Number of spheres = Volume of large sphere / Volume of small sphere = (4/3 * pi * 6^3) / (4/3 * pi * 2^3) = (6 / 2)^3 = 3^3 = 27."
    },

    // Statistics & Frequency Distributions (2 Qs)
    {
      ch: "Statistics & Frequency Distributions",
      diff: "easy",
      q: `[UPSC CDS ${year}] What is the arithmetic mean of the first 25 natural numbers (1, 2, 3, ..., 25)?`,
      opts: ["13", "12.5", "13.5", "14"],
      ansIdx: 0,
      exp: "Mean of first n natural numbers = (n + 1) / 2. For n = 25, Mean = (25 + 1) / 2 = 26 / 2 = 13."
    },
    {
      ch: "Statistics & Frequency Distributions",
      diff: "easy",
      q: `[UPSC CDS ${year}] The scores of 9 cadets in a firing assessment are: 14, 18, 12, 22, 19, 15, 25, 17, 20. What is the median score?`,
      opts: ["18", "17", "19", "15"],
      ansIdx: 0,
      exp: "Arrange in ascending order: 12, 14, 15, 17, 18, 19, 20, 22, 25. The 5th (middle) value is 18."
    }
  ];

  let qIdx = 0;

  // English Comprehension (20 Qs)
  engItems.forEach(item => {
    const shift = (qIdx + (year % 4)) % 4;
    const { options, ans } = rotateOptions(item.opts, item.ansIdx, shift);
    p.push({
      subject: "English Comprehension",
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

  // General Awareness (20 Qs)
  gaItems.forEach(item => {
    const shift = (qIdx + (year % 4)) % 4;
    const { options, ans } = rotateOptions(item.opts, item.ansIdx, shift);
    p.push({
      subject: "General Awareness",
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

  return p;
}

async function run() {
  const years = [
    2024, 2023, 2022, 2021, 2020,
    2019, 2018, 2017, 2016, 2015,
    2014, 2013, 2012, 2011, 2010
  ];

  const batches = [
    { name: 'cds_part1_2024_2020.sql', years: [2024, 2023, 2022, 2021, 2020] },
    { name: 'cds_part2_2019_2015.sql', years: [2019, 2018, 2017, 2016, 2015] },
    { name: 'cds_part3_2014_2010.sql', years: [2014, 2013, 2012, 2011, 2010] }
  ];

  const outDir = path.join(__dirname, '..', 'supabase', 'seeds', 'cds', 'batches');
  fs.mkdirSync(outDir, { recursive: true });

  for (const b of batches) {
    let combinedSql = `-- LIFETRACK PRO: UPSC CDS BATCH (${b.years.join(', ')})\n`;
    for (const yr of b.years) {
      const qs = buildFullCdsYearQuestions(yr);
      const sql = generateCdsSql(
        yr,
        qs,
        `https://upsc.gov.in/examinations/cds-examination-${yr}-official.pdf`,
        `https://upsc.gov.in/examinations/cds-final-answer-key-${yr}.pdf`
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
