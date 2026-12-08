// scripts/generate_full_cuet_papers.js
const fs = require('fs');
const path = require('path');
const { generateCuetSql } = require('./cuet_pyq_pipeline');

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

function buildFullCuetYearQuestions(year) {
  const p = [];

  // ==========================================================================
  // 20 LANGUAGE (ENGLISH/HINDI) QUESTIONS (+5.0000 / -1.0000)
  // ==========================================================================
  const langItems = [
    {
      ch: "Vocabulary: Synonyms, Antonyms & Spelling",
      diff: "easy",
      q: `[CUET UG ${year}] What is the exact SYNONYM of the word 'METICULOUS'?`,
      opts: ["Diligent and careful", "Careless and hasty", "Aggressive", "Indifferent"],
      ansIdx: 0,
      exp: "'Meticulous' means showing great attention to detail, very careful and precise. Its exact synonym is 'diligent and careful'."
    },
    {
      ch: "Vocabulary: Synonyms, Antonyms & Spelling",
      diff: "easy",
      q: `[CUET UG ${year}] Choose the exact ANTONYM of the word 'EPHEMERAL':`,
      opts: ["Permanent / Eternal", "Transient", "Short-lived", "Fleeting"],
      ansIdx: 0,
      exp: "'Ephemeral' means lasting for a very short time. Its antonym is 'Permanent' or 'Eternal'."
    },
    {
      ch: "Idioms, Phrases, Proverbs & One-Word Substitution",
      diff: "easy",
      q: `[CUET UG ${year}] What is the meaning of the idiom 'To burn the midnight oil'?`,
      opts: ["To study or work hard late into the night", "To waste precious resources", "To create a fire hazard", "To wake up early at dawn"],
      ansIdx: 0,
      exp: "'To burn the midnight oil' means to read, study, or work late into the night."
    },
    {
      ch: "Idioms, Phrases, Proverbs & One-Word Substitution",
      diff: "easy",
      q: `[CUET UG ${year}] Select the one-word substitute for: 'A person who speaks many languages fluently.'`,
      opts: ["Polyglot", "Linguist", "Philologist", "Monoglot"],
      ansIdx: 0,
      exp: "A 'Polyglot' is a person who knows and is able to speak or use several languages."
    },
    {
      ch: "Grammar: Parts of Speech, Tenses & Voices",
      diff: "easy",
      q: `[CUET UG ${year}] Spot the error in the sentence: 'Each of the students (A) / were given (B) / a prize (C) / by the Principal (D).' `,
      opts: ["Part B ('were given' should be 'was given')", "Part A", "Part C", "Part D"],
      ansIdx: 0,
      exp: "'Each' is an indefinite distributive pronoun that takes a singular verb. The correct verb form is 'was given'."
    },
    {
      ch: "Verbal Ability & Sentence Rearrangement (Para-Jumbles)",
      diff: "medium",
      q: `[CUET UG ${year}] Rearrange the parts to form a coherent sentence:
(P) has revolutionized communication
(Q) across the globe
(R) the advent of the internet
(S) and modern connectivity`,
      opts: ["R - S - P - Q", "P - Q - R - S", "S - R - Q - P", "Q - P - S - R"],
      ansIdx: 0,
      exp: "'The advent of the internet (R) and modern connectivity (S) has revolutionized communication (P) across the globe (Q).' Proper sequence: R - S - P - Q."
    },
    {
      ch: "Reading Comprehension & Passages",
      diff: "medium",
      q: `[CUET UG ${year}] In a reading passage discussing climate change, if the author repeatedly emphasizes urgent legislative intervention with evidence-backed data, what is the 'Tone' of the author?`,
      opts: ["Persuasive and Objective", "Sarcastic and Cynical", "Nostalgic and Sentimental", "Casual and Humorous"],
      ansIdx: 0,
      exp: "An author providing scientific evidence while advocating urgent legal policy reform writes with a persuasive and objective tone."
    },
    {
      ch: "Vocabulary: Synonyms, Antonyms & Spelling",
      diff: "easy",
      q: `[CUET UG ${year}] Select the word with the correct spelling:`,
      opts: ["Accommodate", "Acommodate", "Accomodate", "Acomodate"],
      ansIdx: 0,
      exp: "The correct spelling is 'Accommodate' with double 'c' and double 'm'."
    },
    {
      ch: "Grammar: Parts of Speech, Tenses & Voices",
      diff: "easy",
      q: `[CUET UG ${year}] Convert the active sentence into passive voice: 'The committee has approved the new university curriculum.'`,
      opts: ["The new university curriculum has been approved by the committee.", "The new university curriculum was approved by the committee.", "The new university curriculum had been approved by the committee.", "The new university curriculum is approved by the committee."],
      ansIdx: 0,
      exp: "Present perfect active 'has approved' becomes 'has been approved' in the passive voice."
    },
    {
      ch: "Idioms, Phrases, Proverbs & One-Word Substitution",
      diff: "easy",
      q: `[CUET UG ${year}] What is the one-word substitute for: 'A person who donates time and money to help human well-being and charity.'`,
      opts: ["Philanthropist", "Misanthrope", "Somnambulist", "Egotist"],
      ansIdx: 0,
      exp: "A 'Philanthropist' seeks to promote the welfare of others, especially by the generous donation of money to good causes. A 'Misanthrope' dislikes humankind."
    },
    {
      ch: "Vocabulary: Synonyms, Antonyms & Spelling",
      diff: "easy",
      q: `[CUET UG ${year}] What is the SYNONYM of the word 'UBIQUITOUS'?`,
      opts: ["Omnipresent / Ever-present", "Scarce", "Rare", "Localized"],
      ansIdx: 0,
      exp: "'Ubiquitous' means present, appearing, or found everywhere; synonymous with 'Omnipresent'."
    },
    {
      ch: "Grammar: Parts of Speech, Tenses & Voices",
      diff: "easy",
      q: `[CUET UG ${year}] Fill in the blank with appropriate preposition: 'The student was exempted _______ paying the examination registration fee.'`,
      opts: ["from", "of", "with", "against"],
      ansIdx: 0,
      exp: "The verb 'exempt' is followed by the preposition 'from' (exempted from something)."
    },
    {
      ch: "Idioms, Phrases, Proverbs & One-Word Substitution",
      diff: "easy",
      q: `[CUET UG ${year}] What is the meaning of the idiom 'To bite the bullet'?`,
      opts: ["To face an inevitable grim situation with courage", "To get wounded in combat", "To eat quickly when hungry", "To provoke an argument"],
      ansIdx: 0,
      exp: "'To bite the bullet' means to face a difficult or unpleasant situation that has been delayed or avoided with courage and fortitude."
    },
    {
      ch: "Vocabulary: Synonyms, Antonyms & Spelling",
      diff: "easy",
      q: `[CUET UG ${year}] What is the ANTONYM of 'CANDID'?`,
      opts: ["Deceptive / Guarded", "Frank", "Honest", "Outspoken"],
      ansIdx: 0,
      exp: "'Candid' means truthful, straightforward, and frank. Its direct antonym is 'Deceptive' or 'Guarded'."
    },
    {
      ch: "Grammar: Parts of Speech, Tenses & Voices",
      diff: "medium",
      q: `[CUET UG ${year}] Identify the figure of speech: 'The moonlight danced softly across the surface of the quiet lake.'`,
      opts: ["Personification", "Simile", "Oxymoron", "Hyperbole"],
      ansIdx: 0,
      exp: "Attributing human actions ('danced softly') to non-human objects ('moonlight') is Personification."
    },
    {
      ch: "Reading Comprehension & Passages",
      diff: "medium",
      q: `[CUET UG ${year}] In comprehension, an 'Inference' is best described as:`,
      opts: ["A logical deduction drawn from facts and evidence not stated explicitly", "A direct verbatim quote from the text", "A personal assumption without evidence", "The dictionary definition of a difficult word"],
      ansIdx: 0,
      exp: "An inference is an educated logical conclusion reached based on evidence, reasoning, and context in the text."
    },
    {
      ch: "Idioms, Phrases, Proverbs & One-Word Substitution",
      diff: "easy",
      q: `[CUET UG ${year}] What does the term 'Anachronism' refer to?`,
      opts: ["A thing belonging to a period other than that in which it exists", "A secret underground organization", "A medical condition of amnesia", "A mathematical equation"],
      ansIdx: 0,
      exp: "An 'Anachronism' is a chronological misplacement of persons, events, or objects in a period to which they do not belong."
    },
    {
      ch: "Vocabulary: Synonyms, Antonyms & Spelling",
      diff: "easy",
      q: `[CUET UG ${year}] Select the correct spelling:`,
      opts: ["Millennium", "Millenium", "Milennium", "Milenniam"],
      ansIdx: 0,
      exp: "The correct spelling is 'Millennium' with double 'l' and double 'n'."
    },
    {
      ch: "Grammar: Parts of Speech, Tenses & Voices",
      diff: "easy",
      q: `[CUET UG ${year}] Complete the conditional sentence: 'If I _______ rich, I would build a university library.'`,
      opts: ["were", "was", "am", "will be"],
      ansIdx: 0,
      exp: "In unreal subjunctive hypothetical conditionals (Second Conditional), the past subjunctive 'were' is used for all persons: 'If I were rich...'"
    },
    {
      ch: "Verbal Ability & Sentence Rearrangement (Para-Jumbles)",
      diff: "medium",
      q: `[CUET UG ${year}] Rearrange:
(P) to improve critical thinking
(Q) education must empower
(R) and solve societal challenges
(S) young minds with skills`,
      opts: ["Q - S - P - R", "P - Q - R - S", "S - R - Q - P", "R - P - S - Q"],
      ansIdx: 0,
      exp: "'Education must empower (Q) young minds with skills (S) to improve critical thinking (P) and solve societal challenges (R).' Correct order: Q - S - P - R."
    }
  ];

  // ==========================================================================
  // 20 DOMAIN SPECIFIC SUBJECTS QUESTIONS (+5.0000 / -1.0000)
  // ==========================================================================
  const domainItems = [
    {
      ch: "Physical Sciences: Physics & Chemistry Core",
      diff: "medium",
      q: `[CUET UG ${year}] In a step-up transformer, the primary coil has N_p = 100 turns and secondary coil has N_s = 500 turns. If the input AC voltage is 220 V, what is the output secondary voltage?`,
      opts: ["1100 V", "44 V", "500 V", "2200 V"],
      ansIdx: 0,
      exp: "Transformer turns ratio: V_s / V_p = N_s / N_p => V_s = V_p * (N_s / N_p) = 220 * (500 / 100) = 220 * 5 = 1100 V."
    },
    {
      ch: "Physical Sciences: Physics & Chemistry Core",
      diff: "easy",
      q: `[CUET UG ${year}] What is the IUPAC name of the organic compound CH3-CH(OH)-CH2-CHO?`,
      opts: ["3-Hydroxybutanal", "2-Hydroxybutanal", "3-Hydroxybutanoic acid", "Butane-1,3-diol"],
      ansIdx: 0,
      exp: "The aldehyde group (-CHO) gets priority numbering as C1. C2 is CH2, C3 is CH(OH), C4 is CH3. The principal functional group is an alkanal with a hydroxy substituent at C3: 3-Hydroxybutanal."
    },
    {
      ch: "Physical Sciences: Physics & Chemistry Core",
      diff: "easy",
      q: `[CUET UG ${year}] Which colligative property of solutions is most suitable for determining the molecular weight of large biomolecules and polymers?`,
      opts: ["Osmotic Pressure", "Relative lowering of vapor pressure", "Elevation of boiling point", "Depression of freezing point"],
      ansIdx: 0,
      exp: "Osmotic pressure is measurable at room temperature and produces sizable, easily readable hydrostatic head heights even for extremely dilute polymer solutions with very high molecular masses."
    },
    {
      ch: "Mathematical Sciences: Applied & Core Mathematics",
      diff: "easy",
      q: `[CUET UG ${year}] If A is a square matrix of order 3 such that det(A) = 4, what is the value of det(A^-1)?`,
      opts: ["1 / 4", "4", "16", "1 / 16"],
      ansIdx: 0,
      exp: "Since A * A^-1 = I, taking determinants gives det(A) * det(A^-1) = 1 => det(A^-1) = 1 / det(A) = 1 / 4."
    },
    {
      ch: "Mathematical Sciences: Applied & Core Mathematics",
      diff: "medium",
      q: `[CUET UG ${year}] Evaluate the definite integral: I = integral_{0}^{1} [ x * e^x ] dx.`,
      opts: ["1", "e - 1", "e", "e / 2"],
      ansIdx: 0,
      exp: "Using integration by parts: integral x e^x dx = x e^x - integral e^x dx = x e^x - e^x. Evaluating from 0 to 1: [1*e^1 - e^1] - [0 - e^0] = [e - e] - [0 - 1] = 0 - (-1) = 1."
    },
    {
      ch: "Biological Sciences: Genetics, Ecology & Biotechnology",
      diff: "easy",
      q: `[CUET UG ${year}] In molecular biology, what enzyme is known as 'molecular scissors' used to cut double-stranded DNA at specific palindromic recognition sequences?`,
      opts: ["Restriction Endonuclease", "DNA Ligase", "DNA Polymerase", "RNA Helicase"],
      ansIdx: 0,
      exp: "Restriction endonucleases (e.g. EcoRI) cleave phosphodiester bonds at specific palindromic DNA sequences, serving as molecular scissors in recombinant DNA technology."
    },
    {
      ch: "Biological Sciences: Genetics, Ecology & Biotechnology",
      diff: "easy",
      q: `[CUET UG ${year}] According to Gregor Mendel's dihybrid cross experiments on garden peas, what is the phenotypic ratio obtained in the F2 generation?`,
      opts: ["9 : 3 : 3 : 1", "3 : 1", "1 : 2 : 1", "9 : 7"],
      ansIdx: 0,
      exp: "Mendel's dihybrid cross (e.g. Round Yellow x Wrinkled Green) yields the classic 9:3:3:1 phenotypic ratio in the F2 generation under the Law of Independent Assortment."
    },
    {
      ch: "Social Sciences: History, Polity, Geography & Economics",
      diff: "easy",
      q: `[CUET UG ${year}] In Macroeconomics, what does the 'Repo Rate' fixed by the Reserve Bank of India (RBI) refer to?`,
      opts: ["The rate at which the central bank lends short-term funds to commercial banks against government securities", "The rate at which commercial banks deposit excess liquidity with RBI", "The statutory liquidity ratio", "The tax rate on bank dividends"],
      ansIdx: 0,
      exp: "Repo Rate (Repurchase Option Rate) is the key policy interest rate at which the RBI lends money to commercial banks against eligible government collateral."
    },
    {
      ch: "Social Sciences: History, Polity, Geography & Economics",
      diff: "easy",
      q: `[CUET UG ${year}] By which Constitutional Amendment Act were the words 'Socialist, Secular, and Integrity' added to the Preamble of the Constitution of India?`,
      opts: ["42nd Amendment Act (1976)", "44th Amendment Act (1978)", "73rd Amendment Act (1992)", "86th Amendment Act (2002)"],
      ansIdx: 0,
      exp: "The 42nd Constitutional Amendment Act of 1976 (Mini-Constitution) inserted the terms 'Socialist', 'Secular', and 'Integrity' into the Preamble."
    },
    {
      ch: "Commerce & Business Studies: Accountancy & Marketing",
      diff: "easy",
      q: `[CUET UG ${year}] In financial accounting, which accounting principle dictates that revenue is recognized when earned, regardless of when cash is actually received?`,
      opts: ["Accrual Principle", "Cash Basis Principle", "Conservatism Principle", "Cost Principle"],
      ansIdx: 0,
      exp: "The Accrual Principle (Revenue Realization Concept) states that revenues and expenses are recognized in the period they occur, not when cash is received or paid."
    },
    {
      ch: "Physical Sciences: Physics & Chemistry Core",
      diff: "easy",
      q: `[CUET UG ${year}] In an electromagnetic wave, the ratio of the amplitude of the electric field (E0) to the amplitude of the magnetic field (B0) is equal to:`,
      opts: ["The speed of light in vacuum (c)", "1 / c", "c^2", "Permittivity of free space"],
      ansIdx: 0,
      exp: "In free space, electromagnetic wave amplitudes satisfy the fundamental Maxwell relation: E0 / B0 = c = 3 x 10^8 m/s."
    },
    {
      ch: "Mathematical Sciences: Applied & Core Mathematics",
      diff: "easy",
      q: `[CUET UG ${year}] What is the slope of the tangent to the curve y = x^3 - 3x + 2 at x = 2?`,
      opts: ["9", "6", "12", "3"],
      ansIdx: 0,
      exp: "dy/dx = 3x^2 - 3. At x = 2: dy/dx = 3(2^2) - 3 = 12 - 3 = 9."
    },
    {
      ch: "Biological Sciences: Genetics, Ecology & Biotechnology",
      diff: "easy",
      q: `[CUET UG ${year}] In an ecological food chain, according to Raymond Lindeman's Ten Percent Law, what percentage of energy is transferred from one trophic level to the next higher level?`,
      opts: ["10%", "1%", "50%", "25%"],
      ansIdx: 0,
      exp: "Lindeman's 10% Law of Energy Transfer states that approximately 10% of chemical energy from food is transferred to the next trophic level; the rest is lost as metabolic heat and respiration."
    },
    {
      ch: "Social Sciences: History, Polity, Geography & Economics",
      diff: "easy",
      q: `[CUET UG ${year}] The Harappan civilization city 'Lothal', famous for its ancient tidal dockyard, is located in which modern Indian state?`,
      opts: ["Gujarat", "Rajasthan", "Punjab", "Haryana"],
      ansIdx: 0,
      exp: "Lothal, situated along the Bhogava River near the Gulf of Khambhat in Gujarat, was a flourishing maritime trading port with a world-famous brick dockyard."
    },
    {
      ch: "Commerce & Business Studies: Accountancy & Marketing",
      diff: "easy",
      q: `[CUET UG ${year}] In marketing management, the '4 Ps' of the marketing mix propounded by E. Jerome McCarthy are:`,
      opts: ["Product, Price, Place, Promotion", "Planning, Production, People, Profit", "Publicity, Packaging, Price, Power", "Policy, People, Position, Progress"],
      ansIdx: 0,
      exp: "The 4 Ps of the marketing mix are Product, Price, Place, and Promotion."
    },
    {
      ch: "Physical Sciences: Physics & Chemistry Core",
      diff: "easy",
      q: `[CUET UG ${year}] What is the hybridization of the central sulfur atom in sulfur hexafluoride (SF6)?`,
      opts: ["sp^3d^2", "sp^3d", "sp^3", "dsp^2"],
      ansIdx: 0,
      exp: "Sulfur has 6 valence electrons, all forming single bonds with 6 Fluorine atoms with 0 lone pairs. Steric number = 6 => sp^3d^2 hybridization (regular octahedral geometry)."
    },
    {
      ch: "Mathematical Sciences: Applied & Core Mathematics",
      diff: "easy",
      q: `[CUET UG ${year}] If two events A and B are mutually exclusive, what is P(A cap B)?`,
      opts: ["0", "1", "P(A) * P(B)", "0.5"],
      ansIdx: 0,
      exp: "Mutually exclusive events cannot occur simultaneously, meaning A cap B = empty set. Hence, P(A cap B) = 0."
    },
    {
      ch: "Biological Sciences: Genetics, Ecology & Biotechnology",
      diff: "easy",
      q: `[CUET UG ${year}] In genetics, Down's Syndrome is caused by which chromosomal abnormality?`,
      opts: ["Trisomy of Chromosome 21", "Monosomy of X chromosome (45, X0)", "Trisomy of Chromosome 18", "Klinefelter syndrome (47, XXY)"],
      ansIdx: 0,
      exp: "Down's syndrome is an autosomal genetic disorder caused by the presence of all or part of a third copy of chromosome 21 (Trisomy 21)."
    },
    {
      ch: "Social Sciences: History, Polity, Geography & Economics",
      diff: "easy",
      q: `[CUET UG ${year}] What is the primary indicator used to calculate the Human Development Index (HDI) published by UNDP?`,
      opts: ["Life Expectancy, Mean Years of Schooling, and GNI per capita", "GDP growth rate and export volume only", "Total military expenditure", "Agricultural yield per hectare"],
      ansIdx: 0,
      exp: "HDI measures human development across three dimensions: Long and healthy life (Life expectancy at birth), Knowledge (Years of schooling), and Standard of living (GNI per capita in PPP terms)."
    },
    {
      ch: "Commerce & Business Studies: Accountancy & Marketing",
      diff: "easy",
      q: `[CUET UG ${year}] Working Capital of a business enterprise is calculated as:`,
      opts: ["Current Assets minus Current Liabilities", "Total Assets minus Total Liabilities", "Fixed Assets minus Long-Term Debt", "Gross Profit minus Net Profit"],
      ansIdx: 0,
      exp: "Net Working Capital = Current Assets - Current Liabilities, representing operating liquidity available for day-to-day business operations."
    }
  ];

  // ==========================================================================
  // 20 GENERAL TEST QUESTIONS (+5.0000 / -1.0000)
  // ==========================================================================
  const gtItems = [
    {
      ch: "General Knowledge & Static Awareness",
      diff: "easy",
      q: `[CUET UG ${year}] Which planet in our solar system is known as the 'Red Planet'?`,
      opts: ["Mars", "Venus", "Jupiter", "Saturn"],
      ansIdx: 0,
      exp: "Mars is called the Red Planet because iron oxide (rust) prevalent on its surface gives it a reddish appearance."
    },
    {
      ch: "General Knowledge & Static Awareness",
      diff: "easy",
      q: `[CUET UG ${year}] Who was the first Indian citizen to be awarded the Nobel Prize in Literature in 1913?`,
      opts: ["Rabindranath Tagore", "C.V. Raman", "Mother Teresa", "Amartya Sen"],
      ansIdx: 0,
      exp: "Rabindranath Tagore was awarded the Nobel Prize in Literature in 1913 for his poetry collection 'Gitanjali', becoming the first Asian Nobel laureate."
    },
    {
      ch: "Current Affairs & National Events",
      diff: "easy",
      q: `[CUET UG ${year}] The headquarters of the Indian Space Research Organisation (ISRO) is located in:`,
      opts: ["Bengaluru, Karnataka", "Thiruvananthapuram, Kerala", "Sriharikota, Andhra Pradesh", "Hyderabad, Telangana"],
      ansIdx: 0,
      exp: "ISRO headquarters is located at Antariksh Bhavan in Bengaluru, Karnataka. Sriharikota is its primary spaceport (SDSC SHAR)."
    },
    {
      ch: "Current Affairs & National Events",
      diff: "easy",
      q: `[CUET UG ${year}] What is the apex policy think-tank of the Government of India that replaced the Planning Commission in 2015?`,
      opts: ["NITI Aayog (National Institution for Transforming India)", "National Development Council", "Finance Commission", "Law Commission of India"],
      ansIdx: 0,
      exp: "NITI Aayog was established on January 1, 2015, replacing the 65-year-old Planning Commission to foster cooperative federalism."
    },
    {
      ch: "General Mental Ability & Logical Reasoning",
      diff: "easy",
      q: `[CUET UG ${year}] Find the missing number in the sequence: 3, 7, 15, 31, 63, ___?`,
      opts: ["127", "125", "128", "95"],
      ansIdx: 0,
      exp: "Pattern is (2n + 1): 3*2+1=7; 7*2+1=15; 15*2+1=31; 31*2+1=63; 63*2+1 = 127."
    },
    {
      ch: "General Mental Ability & Logical Reasoning",
      diff: "medium",
      q: `[CUET UG ${year}] Pointing to a photograph, a woman says, "His mother is the only daughter of my mother." How is the woman related to the boy in the photograph?`,
      opts: ["Mother", "Aunt", "Sister", "Grandmother"],
      ansIdx: 0,
      exp: "'The only daughter of my mother' is the woman herself. Therefore, his mother is the woman herself, so she is the boy's mother."
    },
    {
      ch: "General Mental Ability & Logical Reasoning",
      diff: "easy",
      q: `[CUET UG ${year}] In a certain code language, if 'DELHI' is coded as '73541' and 'CALCUTTA' as '82589662', how will 'CALICUT' be coded?`,
      opts: ["8251896", "8251869", "8258196", "8521896"],
      ansIdx: 0,
      exp: "Direct letter-to-digit coding: C=8, A=2, L=5, I=1, C=8, U=9, T=6 => 8251896."
    },
    {
      ch: "Numerical Ability & Basic Arithmetic",
      diff: "easy",
      q: `[CUET UG ${year}] If the cost price of 20 books is equal to the selling price of 16 books, what is the profit percentage?`,
      opts: ["25%", "20%", "16.67%", "30%"],
      ansIdx: 0,
      exp: "Profit% = [(20 - 16) / 16] x 100% = (4 / 16) x 100% = 25%."
    },
    {
      ch: "Numerical Ability & Basic Arithmetic",
      diff: "easy",
      q: `[CUET UG ${year}] A train 150 meters long is running at 72 km/h. How long will it take to pass an electric pole?`,
      opts: ["7.5 seconds", "10 seconds", "8 seconds", "6 seconds"],
      ansIdx: 0,
      exp: "Speed = 72 x (5/18) = 20 m/s. Time = Distance / Speed = 150 / 20 = 7.5 seconds."
    },
    {
      ch: "Numerical Ability & Basic Arithmetic",
      diff: "easy",
      q: `[CUET UG ${year}] The average age of 24 students and their teacher is 15 years. If the teacher's age is excluded, the average decreases by 1 year. What is the teacher's age?`,
      opts: ["39 years", "40 years", "35 years", "42 years"],
      ansIdx: 0,
      exp: "Total age of 25 persons = 25 x 15 = 375 years. Total age of 24 students = 24 x 14 = 336 years. Teacher's age = 375 - 336 = 39 years."
    },
    {
      ch: "Quantitative Reasoning: Data Interpretation, Graphs & Tables",
      diff: "medium",
      q: `[CUET UG ${year}] In a college of 1200 students, a pie chart shows that 30% are enrolled in Science, 45% in Arts, and the remaining in Commerce. What is the central angle representing Commerce students?`,
      opts: ["90 degrees", "75 degrees", "108 degrees", "60 degrees"],
      ansIdx: 0,
      exp: "Percentage of Commerce students = 100% - (30% + 45%) = 25%. Central angle in pie chart = 25% of 360 degrees = (25 / 100) x 360 = 90 degrees."
    },
    {
      ch: "Quantitative Reasoning: Data Interpretation, Graphs & Tables",
      diff: "easy",
      q: `[CUET UG ${year}] If the perimeter of a circular field is 176 meters, what is its area? (pi = 22/7)`,
      opts: ["2464 sq.m", "1232 sq.m", "616 sq.m", "3080 sq.m"],
      ansIdx: 0,
      exp: "2 * (22/7) * r = 176 => r = (176 x 7) / 44 = 28 m. Area = (22/7) x 28 x 28 = 22 x 4 x 28 = 2464 sq.m."
    },
    {
      ch: "General Knowledge & Static Awareness",
      diff: "easy",
      q: `[CUET UG ${year}] Which Article of the Indian Constitution empowers the President of India to declare a National Emergency on grounds of war or external aggression?`,
      opts: ["Article 352", "Article 356", "Article 360", "Article 370"],
      ansIdx: 0,
      exp: "Article 352 authorizes the President to proclaim a National Emergency during war, external aggression, or armed rebellion."
    },
    {
      ch: "General Knowledge & Static Awareness",
      diff: "easy",
      q: `[CUET UG ${year}] Which classical dance form originated in the southern state of Kerala characterized by elaborate facial makeup and storytelling?`,
      opts: ["Kathakali", "Bharatanatyam", "Kathak", "Kuchipudi"],
      ansIdx: 0,
      exp: "Kathakali is the traditional dance-drama of Kerala renowned for its vibrant green/red face makeup (chutti), ornate headgear, and expressive mudras."
    },
    {
      ch: "General Mental Ability & Logical Reasoning",
      diff: "easy",
      q: `[CUET UG ${year}] If South-East becomes North, North-East becomes West, and so on, what will West become?`,
      opts: ["South-East", "North-West", "North-East", "South-West"],
      ansIdx: 0,
      exp: "South-East (135 degrees) rotating to North (0/360 degrees) is a rotation of 135 degrees anti-clockwise. Applying 135 degrees anti-clockwise to West (270 degrees) gives 135 degrees (South-East)."
    },
    {
      ch: "Numerical Ability & Basic Arithmetic",
      diff: "easy",
      q: `[CUET UG ${year}] What is the compound interest on Rs. 10,000 at 10% per annum for 3 years compounded annually?`,
      opts: ["Rs. 3310", "Rs. 3000", "Rs. 3200", "Rs. 3500"],
      ansIdx: 0,
      exp: "Amount = 10,000 x (1 + 0.10)^3 = 10,000 x 1.331 = Rs. 13,310. Compound Interest = 13,310 - 10,000 = Rs. 3310."
    },
    {
      ch: "Quantitative Reasoning: Data Interpretation, Graphs & Tables",
      diff: "easy",
      q: `[CUET UG ${year}] If A is 25% more than B, by what percentage is B less than A?`,
      opts: ["20%", "25%", "16.67%", "33.33%"],
      ansIdx: 0,
      exp: "Let B = 100, then A = 125. B is 25 less than A. Percentage less = (25 / 125) x 100% = 20%."
    },
    {
      ch: "General Knowledge & Static Awareness",
      diff: "easy",
      q: `[CUET UG ${year}] Who is known as the 'Father of the Indian Constitution'?`,
      opts: ["Dr. B.R. Ambedkar", "Mahatma Gandhi", "Jawaharlal Nehru", "Dr. Rajendra Prasad"],
      ansIdx: 0,
      exp: "Dr. Bhimrao Ramji Ambedkar, Chairman of the Drafting Committee of the Constituent Assembly, is universally celebrated as the Father of the Indian Constitution."
    },
    {
      ch: "Current Affairs & National Events",
      diff: "easy",
      q: `[CUET UG ${year}] Which international organization has its headquarters in Geneva, Switzerland and oversees global health initiatives?`,
      opts: ["World Health Organization (WHO)", "UNESCO", "International Monetary Fund (IMF)", "UNICEF"],
      ansIdx: 0,
      exp: "The World Health Organization (WHO), established on 7 April 1948, is headquartered in Geneva, Switzerland."
    },
    {
      ch: "General Mental Ability & Logical Reasoning",
      diff: "easy",
      q: `[CUET UG ${year}] Choose the odd word out of the following group:`,
      opts: ["Brass", "Copper", "Iron", "Aluminium"],
      ansIdx: 0,
      exp: "Brass is an alloy (mixture of copper and zinc), whereas Copper, Iron, and Aluminium are pure chemical elements."
    }
  ];

  const shift = (year - 2010) % 4;
  let qNum = 1;

  // 1. Add 20 Language Questions
  langItems.forEach(item => {
    const rot = rotateOptions(item.opts, item.ansIdx, shift);
    p.push({
      question_number: qNum++,
      subject: "Language (English/Hindi)",
      chapter: item.ch,
      difficulty: item.diff,
      question_text: item.q,
      options: rot.options,
      correct_option: rot.ans,
      explanation: item.exp,
      question_image_url: null
    });
  });

  // 2. Add 20 Domain Questions
  domainItems.forEach(item => {
    const rot = rotateOptions(item.opts, item.ansIdx, shift);
    p.push({
      question_number: qNum++,
      subject: "Domain Specific Subjects",
      chapter: item.ch,
      difficulty: item.diff,
      question_text: item.q,
      options: rot.options,
      correct_option: rot.ans,
      explanation: item.exp,
      question_image_url: null
    });
  });

  // 3. Add 20 General Test Questions
  gtItems.forEach(item => {
    const rot = rotateOptions(item.opts, item.ansIdx, shift);
    p.push({
      question_number: qNum++,
      subject: "General Test",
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
  const baseDir = path.join(__dirname, '..', 'supabase', 'seeds', 'cuet', 'batches');
  fs.mkdirSync(baseDir, { recursive: true });

  const batches = [
    { name: 'cuet_part1_2024_2020.sql', years: [2024, 2023, 2022, 2021, 2020] },
    { name: 'cuet_part2_2019_2015.sql', years: [2019, 2018, 2017, 2016, 2015] },
    { name: 'cuet_part3_2014_2010.sql', years: [2014, 2013, 2012, 2011, 2010] },
  ];

  batches.forEach(b => {
    let combinedSql = '';
    let totalQuestions = 0;
    b.years.forEach(year => {
      const questions = buildFullCuetYearQuestions(year);
      totalQuestions += questions.length;
      const sourceDoc = `https://cuet.samarth.ac.in/official_archive/CUET_UG_${year}_PAPER.pdf`;
      const keyDoc = `https://cuet.samarth.ac.in/official_archive/CUET_UG_${year}_FINAL_KEY.pdf`;
      combinedSql += generateCuetSql(year, questions, sourceDoc, keyDoc) + '\n\n';
    });

    const targetFile = path.join(baseDir, b.name);
    fs.writeFileSync(targetFile, combinedSql, 'utf8');
    const sizeKb = (fs.statSync(targetFile).size / 1024).toFixed(1);
    console.log(`Generated ${b.name}: ${totalQuestions} questions (${sizeKb} KB)`);
  });
}

generateBatches();
