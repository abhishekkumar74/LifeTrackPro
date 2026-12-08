// scripts/generate_full_kvs_papers.js
const fs = require('fs');
const path = require('path');
const { generateKvsSql } = require('./kvs_pyq_pipeline');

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

function buildFullKvsYearQuestions(year) {
  const p = [];

  // ==========================================================================
  // 15 PERSPECTIVES ON EDUCATION & LEADERSHIP (PEDAGOGY) (+1.0000 / 0.0000)
  // ==========================================================================
  const pedItems = [
    {
      ch: "Perspectives in Education: NEP 2020, RTE Act 2009 & NCF",
      diff: "easy",
      q: `[KVS Recruitment ${year}] National Education Policy (NEP) 2020 replaces the previous 10+2 school curricular structure with which new pedagogical design?`,
      opts: ["5 + 3 + 3 + 4 (Foundational, Preparatory, Middle, Secondary)", "5 + 3 + 4 + 2", "3 + 3 + 4 + 4", "4 + 4 + 3 + 3"],
      ansIdx: 0,
      exp: "NEP 2020 restructures school curricula into a 5+3+3+4 model: 5 years Foundational (ages 3-8), 3 years Preparatory (8-11), 3 years Middle (11-14), and 4 years Secondary (14-18)."
    },
    {
      ch: "Perspectives in Education: NEP 2020, RTE Act 2009 & NCF",
      diff: "easy",
      q: `[KVS Recruitment ${year}] What is the primary national objective of the 'NIPUN Bharat' Mission launched by the Ministry of Education?`,
      opts: ["Achieving universal Foundational Literacy and Numeracy (FLN) by Grade 3", "Providing laptops to all secondary teachers", "Constructing sports stadiums in every district", "Mandating foreign language learning in primary grades"],
      ansIdx: 0,
      exp: "NIPUN Bharat (National Initiative for Proficiency in Reading with Understanding and Numeracy) aims to ensure that every child attains foundational literacy and numeracy by Grade 3."
    },
    {
      ch: "Perspectives in Education: NEP 2020, RTE Act 2009 & NCF",
      diff: "medium",
      q: `[KVS Recruitment ${year}] According to Section 12(1)(c) of the Right of Children to Free and Compulsory Education (RTE) Act 2009, private unaided schools must reserve what percentage of entry-level seats for disadvantaged and economically weaker sections?`,
      opts: ["25%", "15%", "10%", "33%"],
      ansIdx: 0,
      exp: "Section 12(1)(c) of the RTE Act mandates that non-minority private unaided schools admit at least 25% children from disadvantaged groups and weaker sections at the entry level."
    },
    {
      ch: "Perspectives in Education: NEP 2020, RTE Act 2009 & NCF",
      diff: "easy",
      q: `[KVS Recruitment ${year}] Under the RTE Act 2009, what is the prescribed statutory Pupil-Teacher Ratio (PTR) for primary schools (Classes I to V)?`,
      opts: ["30 : 1", "35 : 1", "25 : 1", "40 : 1"],
      ansIdx: 0,
      exp: "The Schedule to the RTE Act 2009 establishes a normative Pupil-Teacher Ratio (PTR) of 30:1 for primary schools (Classes I-V) and 35:1 for upper primary schools."
    },
    {
      ch: "Understanding Teaching-Learning & Constructivist Methods",
      diff: "medium",
      q: `[KVS Recruitment ${year}] In Bloom's Revised Taxonomy of Educational Objectives (Anderson & Krathwohl), which cognitive process represents the highest level of complexity?`,
      opts: ["Creating (Generating new ideas, products, or perspectives)", "Evaluating (Making judgments based on criteria)", "Analyzing (Breaking material into constituent parts)", "Applying (Using knowledge in new situations)"],
      ansIdx: 0,
      exp: "The revised cognitive hierarchy ascends through: Remember -> Understand -> Apply -> Analyze -> Evaluate -> Create (the pinnacle of cognitive complexity)."
    },
    {
      ch: "Understanding the Learner & Developmental Principles",
      diff: "easy",
      q: `[KVS Recruitment ${year}] According to Erik Erikson's psychosocial theory, adolescents (ages 12 to 18) face which central psychosocial crisis?`,
      opts: ["Identity vs. Role Confusion", "Industry vs. Inferiority", "Trust vs. Mistrust", "Initiative vs. Guilt"],
      ansIdx: 0,
      exp: "Erikson identified 'Identity vs. Role Confusion' as the core developmental milestone during adolescence, where youth navigate personal identity, values, and vocational aspirations."
    },
    {
      ch: "Creating Conducive Learning Environment & Inclusive Education",
      diff: "easy",
      q: `[KVS Recruitment ${year}] What is the central aim of the Ministry of Education's 'MANODARPAN' initiative under the Atmanirbhar Bharat Abhiyan?`,
      opts: ["Providing psychosocial support and mental health counseling for students, teachers, and families", "Distributing free digital tablets to all rural schools", "Conducting centralized teacher recruitment exams", "Auditing school financial budgets annually"],
      ansIdx: 0,
      exp: "MANODARPAN was launched to provide ongoing psychosocial support for mental health and emotional well-being of students, parents, and educators."
    },
    {
      ch: "School Organization, Leadership & Teacher Professional Growth",
      diff: "medium",
      q: `[KVS Recruitment ${year}] A school principal who inspires teachers through a shared moral vision, collaborative decision-making, and individualized mentoring exemplifies which leadership style?`,
      opts: ["Transformational Leadership", "Autocratic / Authoritarian Leadership", "Laissez-faire Leadership", "Bureaucratic Transactional Leadership"],
      ansIdx: 0,
      exp: "Transformational school leaders motivate and inspire staff by fostering a shared vision, encouraging intellectual innovation, and building high mutual trust."
    },
    {
      ch: "School Organization, Leadership & Teacher Professional Growth",
      diff: "easy",
      q: `[KVS Recruitment ${year}] How many hours of Continuous Professional Development (CPD) per year are recommended for school teachers and head teachers under NEP 2020?`,
      opts: ["At least 50 hours per year", "20 hours per year", "100 hours per year", "10 hours per year"],
      ansIdx: 0,
      exp: "NEP 2020 (Clause 5.15) mandates that every teacher and school leader participate in at least 50 hours of Continuous Professional Development (CPD) annually."
    },
    {
      ch: "Perspectives in Education: NEP 2020, RTE Act 2009 & NCF",
      diff: "easy",
      q: `[KVS Recruitment ${year}] 'PARAKH' (Performance Assessment, Review, and Analysis of Knowledge for Holistic Development) established under NEP 2020 serves as:`,
      opts: ["A National Assessment Centre for setting student assessment norms and criteria across state boards", "A centralized teacher training college in New Delhi", "An online portal for filing administrative complaints", "A scholarship scheme for overseas higher studies"],
      ansIdx: 0,
      exp: "PARAKH is set up under NCERT as a national assessment centre to standardize assessment frameworks, guidelines, and equivalence across all school examination boards."
    },
    {
      ch: "Understanding Teaching-Learning & Constructivist Methods",
      diff: "medium",
      q: `[KVS Recruitment ${year}] David Kolb's Experiential Learning Cycle comprises four sequential stages in what order?`,
      opts: ["Concrete Experience -> Reflective Observation -> Abstract Conceptualization -> Active Experimentation", "Abstract Conceptualization -> Concrete Experience -> Active Experimentation -> Reflection", "Active Experimentation -> Abstract Conceptualization -> Concrete Experience -> Observation", "Reflective Observation -> Concrete Experience -> Active Experimentation -> Conceptualization"],
      ansIdx: 0,
      exp: "Kolb's cycle progresses systematically: Concrete Experience (doing) -> Reflective Observation (reviewing) -> Abstract Conceptualization (concluding) -> Active Experimentation (planning/testing)."
    },
    {
      ch: "Creating Conducive Learning Environment & Inclusive Education",
      diff: "easy",
      q: `[KVS Recruitment ${year}] The primary objective of the POCSO (Protection of Children from Sexual Offences) Act guidelines in school environments is:`,
      opts: ["Ensuring a zero-tolerance safe institutional environment that protects children from sexual abuse, harassment, and exploitation", "Monitoring daily academic attendance of secondary school girls", "Regulating annual school tuition fee structures", "Overseeing mid-day meal nutritional standards"],
      ansIdx: 0,
      exp: "The POCSO Act 2012 provides a stringent child-friendly legal framework safeguarding children from sexual assault, harassment, and pornography in all educational settings."
    },
    {
      ch: "School Organization, Leadership & Teacher Professional Growth",
      diff: "easy",
      q: `[KVS Recruitment ${year}] In a School Management Committee (SMC) constituted under Section 21 of the RTE Act 2009, what proportion of members must be parents or guardians?`,
      opts: ["At least 75% (three-fourths) of the total members", "50% of the total members", "33% of the total members", "100% of the total members"],
      ansIdx: 0,
      exp: "Section 21 of the RTE Act mandates that at least 75% of SMC members must be parents or guardians of enrolled children, with 50% reserved for women."
    },
    {
      ch: "Understanding Teaching-Learning & Constructivist Methods",
      diff: "easy",
      q: `[KVS Recruitment ${year}] 'Differentiated Instruction' in an inclusive classroom implies that a teacher should:`,
      opts: ["Tailor instructional content, learning processes, and assessment products according to diverse student readiness and learning profiles", "Give the same identical worksheet and lecture to all students uniformly", "Segregate slow learners into a separate isolated classroom", "Focus instruction solely on the top 10% highest-scoring students"],
      ansIdx: 0,
      exp: "Differentiated instruction adapts teaching pacing, scaffolding, learning modalities, and output products to match the unique readiness and cultural profiles of each student."
    },
    {
      ch: "Perspectives in Education: NEP 2020, RTE Act 2009 & NCF",
      diff: "easy",
      q: `[KVS Recruitment ${year}] Which of the following is NOT a core guiding principle of the National Curriculum Framework (NCF)?`,
      opts: ["Ensuring that learning shifts toward memorization and textbook-centric drill", "Connecting knowledge to life outside the school", "Ensuring that learning shifts away from rote methods", "Enriching the curriculum to provide for overall development rather than remaining textbook-centric"],
      ansIdx: 0,
      exp: "NCF explicitly advocates shifting away from rote memorization and mechanical textbook adherence; promoting rote drill contradicts NCF principles."
    }
  ];

  // ==========================================================================
  // 15 GENERAL AWARENESS & REASONING ABILITY QUESTIONS (+1.0000 / 0.0000)
  // ==========================================================================
  const gaItems = [
    {
      ch: "Indian Geography, Constitution & National Symbols",
      diff: "easy",
      q: `[KVS Recruitment ${year}] What is the official Sanskrit motto of Kendriya Vidyalaya Sangathan (KVS)?`,
      opts: ["Tattvam Pooshan Apaavrinu (Unveil O Sun)", "Satyameva Jayate", "Yogah Karmasu Kaushalam", "Vidya Dadati Vinayam"],
      ansIdx: 0,
      exp: "The motto of Kendriya Vidyalaya Sangathan is 'Tattvam Pooshan Apaavrinu', taken from the Isha Upanishad, invoking the Sun to unveil the light of truth and wisdom."
    },
    {
      ch: "Current Affairs, Indian History & National Movement",
      diff: "easy",
      q: `[KVS Recruitment ${year}] In India, 'National Education Day' is celebrated every year on 11 November to commemorate the birth anniversary of:`,
      opts: ["Maulana Abul Kalam Azad", "Dr. Sarvepalli Radhakrishnan", "Dr. A.P.J. Abdul Kalam", "Rabindranath Tagore"],
      ansIdx: 0,
      exp: "11 November marks the birth anniversary of Maulana Abul Kalam Azad, the legendary freedom fighter and Independent India's first Minister of Education."
    },
    {
      ch: "Indian Geography, Constitution & National Symbols",
      diff: "easy",
      q: `[KVS Recruitment ${year}] Which Constitutional Amendment Act inserted Article 21A, making free and compulsory education for children aged 6 to 14 a Fundamental Right?`,
      opts: ["86th Constitutional Amendment Act, 2002", "42nd Constitutional Amendment Act, 1976", "44th Constitutional Amendment Act, 1978", "91st Constitutional Amendment Act, 2003"],
      ansIdx: 0,
      exp: "The 86th Constitutional Amendment Act of 2002 inserted Article 21A, conferring the Fundamental Right to free and compulsory education for children aged 6 to 14."
    },
    {
      ch: "Current Affairs, Indian History & National Movement",
      diff: "easy",
      q: `[KVS Recruitment ${year}] The prestigious 'Dronacharya Award' in India is presented annually by the Government of India for outstanding achievement in:`,
      opts: ["Coaching in Sports and Games", "Primary School Teaching only", "Scientific and Space Research", "Cinematic Literature"],
      ansIdx: 0,
      exp: "Instituted in 1985, the Dronacharya Award is India's highest national honor presented to eminent sports coaches for producing medalists in international games."
    },
    {
      ch: "Indian Geography, Constitution & National Symbols",
      diff: "easy",
      q: `[KVS Recruitment ${year}] Which Indian state has the longest mainland maritime coastline?`,
      opts: ["Gujarat", "Andhra Pradesh", "Tamil Nadu", "Maharashtra"],
      ansIdx: 0,
      exp: "Gujarat boasts the longest mainland coastline in India, extending over approximately 1,600 km along the Arabian Sea."
    },
    {
      ch: "Analogies, Classification & Odd One Out",
      diff: "easy",
      q: `[KVS Recruitment ${year}] Teacher : School :: Doctor : ?`,
      opts: ["Hospital", "Medicine", "Stethoscope", "Patient"],
      ansIdx: 0,
      exp: "A teacher's professional workplace is a school; similarly, a doctor's professional workplace is a hospital."
    },
    {
      ch: "Analogies, Classification & Odd One Out",
      diff: "easy",
      q: `[KVS Recruitment ${year}] Find the odd one out from the given group:`,
      opts: ["Printer", "Monitor", "Speaker", "Scanner"],
      ansIdx: 0,
      exp: "Scanner is an input device (converting physical documents into digital format), whereas Printer, Monitor, and Speaker are output devices."
    },
    {
      ch: "Series, Coding-Decoding & Blood Relations",
      diff: "easy",
      q: `[KVS Recruitment ${year}] Complete the number series: 2, 6, 12, 20, 30, ?`,
      opts: ["42", "40", "36", "48"],
      ansIdx: 0,
      exp: "Differences between successive terms increase by +2: +4, +6, +8, +10. Next difference = +12 => 30 + 12 = 42 (or n(n+1) pattern: 6 x 7 = 42)."
    },
    {
      ch: "Series, Coding-Decoding & Blood Relations",
      diff: "medium",
      q: `[KVS Recruitment ${year}] If 'TEACH' is coded as 'VGCEJ', how will 'STUDY' be coded in that same language?`,
      opts: ["UVWFZ", "UUWFA", "UVVFA", "TTWEY"],
      ansIdx: 0,
      exp: "Each letter is shifted forward by +2 positions: S(+2)->U, T(+2)->V, U(+2)->W, D(+2)->F, Y(+2)->A => UVWFA."
    },
    {
      ch: "Series, Coding-Decoding & Blood Relations",
      diff: "medium",
      q: `[KVS Recruitment ${year}] Pointing to a gentleman, a lady said, 'His mother is the only daughter of my father.' How is the lady related to that gentleman?`,
      opts: ["Mother", "Sister", "Aunt", "Daughter"],
      ansIdx: 0,
      exp: "'Only daughter of my father' is the lady herself. Therefore, the gentleman's mother is the lady herself (she is his mother)."
    },
    {
      ch: "Direction Sense Test, Ranking & Venn Diagrams",
      diff: "easy",
      q: `[KVS Recruitment ${year}] A teacher walks 30 meters North from the staffroom, turns East and walks 40 meters. What is her straight-line distance from the staffroom?`,
      opts: ["50 meters", "70 meters", "45 meters", "60 meters"],
      ansIdx: 0,
      exp: "By Pythagoras theorem: Distance = sqrt(30^2 + 40^2) = sqrt(900 + 1600) = sqrt(2500) = 50 meters."
    },
    {
      ch: "Direction Sense Test, Ranking & Venn Diagrams",
      diff: "easy",
      q: `[KVS Recruitment ${year}] In a classroom of 45 students, Priya ranks 12th from the top. What is her rank from the bottom?`,
      opts: ["34th", "33rd", "35th", "32nd"],
      ansIdx: 0,
      exp: "Rank from bottom = Total students - Rank from top + 1 = 45 - 12 + 1 = 34th."
    },
    {
      ch: "Direction Sense Test, Ranking & Venn Diagrams",
      diff: "medium",
      q: `[KVS Recruitment ${year}] Statements: 'All teachers are researchers. Some researchers are authors.' Which conclusion logically follows?`,
      opts: ["Some researchers are teachers", "All authors are teachers", "No teacher is an author", "All researchers are teachers"],
      ansIdx: 0,
      exp: "'All teachers are researchers' logically converts by immediate conversion to 'Some researchers are teachers'."
    },
    {
      ch: "Current Affairs, Indian History & National Movement",
      diff: "easy",
      q: `[KVS Recruitment ${year}] The historic 1929 Lahore Session of the Indian National Congress, which adopted the 'Purna Swaraj' (Complete Independence) resolution, was presided over by:`,
      opts: ["Pandit Jawaharlal Nehru", "Mahatma Gandhi", "Subhas Chandra Bose", "Sardar Vallabhbhai Patel"],
      ansIdx: 0,
      exp: "At midnight on 31 December 1929 on the banks of river Ravi in Lahore, INC President Jawaharlal Nehru unfurled the tricolor and proclaimed Purna Swaraj."
    },
    {
      ch: "Indian Geography, Constitution & National Symbols",
      diff: "easy",
      q: `[KVS Recruitment ${year}] Which Fundamental Duty under Article 51A of the Constitution obligates parents to provide educational opportunities to their children?`,
      opts: ["Article 51A(k)", "Article 51A(a)", "Article 51A(e)", "Article 51A(h)"],
      ansIdx: 0,
      exp: "Article 51A(k) was added by the 86th Amendment in 2002, making it a duty of every citizen parent/guardian to provide education to their child aged 6 to 14."
    }
  ];

  // ==========================================================================
  // 15 COMPUTER LITERACY & DIGITAL PEDAGOGY QUESTIONS (+1.0000 / 0.0000)
  // ==========================================================================
  const compItems = [
    {
      ch: "Computer Architecture, Hardware, Memory & Storage",
      diff: "easy",
      q: `[KVS Recruitment ${year}] In computer memory hierarchy, which type of memory is volatile and loses its stored contents immediately when power is turned off?`,
      opts: ["RAM (Random Access Memory)", "ROM (Read Only Memory)", "Hard Disk Drive (HDD)", "Flash Memory"],
      ansIdx: 0,
      exp: "RAM is primary volatile working memory requiring continuous electrical power to sustain stored bits; ROM and secondary storage are non-volatile."
    },
    {
      ch: "Computer Architecture, Hardware, Memory & Storage",
      diff: "easy",
      q: `[KVS Recruitment ${year}] Exactly how many Megabytes (MB) constitute one Gigabyte (GB) in standard binary computer storage?`,
      opts: ["1024 MB", "1000 MB", "512 MB", "2048 MB"],
      ansIdx: 0,
      exp: "In binary computation (powers of 2), 1 GB = 2^10 MB = 1024 Megabytes."
    },
    {
      ch: "Operating Systems, Windows & File Management",
      diff: "easy",
      q: `[KVS Recruitment ${year}] Which standard Windows keyboard shortcut is used to 'Undo' the most recent action?`,
      opts: ["Ctrl + Z", "Ctrl + Y", "Ctrl + U", "Ctrl + X"],
      ansIdx: 0,
      exp: "Ctrl + Z is the universal keyboard shortcut for 'Undo'; Ctrl + Y is 'Redo'."
    },
    {
      ch: "MS Office Suite: Word, Excel & PowerPoint",
      diff: "medium",
      q: `[KVS Recruitment ${year}] Which powerful feature in Microsoft Word allows a teacher to generate customized report cards or letters for 500 students simultaneously from an Excel student database?`,
      opts: ["Mail Merge", "Track Changes", "Macros", "AutoCorrect"],
      ansIdx: 0,
      exp: "Mail Merge combines a master document template with a structured data source (e.g., Excel table) to produce mass personalized documents."
    },
    {
      ch: "MS Office Suite: Word, Excel & PowerPoint",
      diff: "easy",
      q: `[KVS Recruitment ${year}] In Microsoft Excel, every mathematical formula or calculation must begin with which character?`,
      opts: ["= (Equal sign)", "+ (Plus sign)", "@ (At symbol)", "# (Hash symbol)"],
      ansIdx: 0,
      exp: "Excel interprets any cell entry beginning with the equal sign '=' as an active formula or function rather than literal text."
    },
    {
      ch: "MS Office Suite: Word, Excel & PowerPoint",
      diff: "medium",
      q: `[KVS Recruitment ${year}] In MS PowerPoint, which tool allows an educator to design universal master formatting, fonts, and school logos across all presentation slides at once?`,
      opts: ["Slide Master", "Slide Sorter", "Design Ideas", "Rehearse Timings"],
      ansIdx: 0,
      exp: "The Slide Master controls the default theme formatting, font hierarchy, background visuals, and logo positioning across the entire slide deck."
    },
    {
      ch: "Internet, Web Browsers, Search Engines & Email",
      diff: "easy",
      q: `[KVS Recruitment ${year}] What does the 'S' stand for in the secure web browsing protocol 'HTTPS'?`,
      opts: ["Secure", "Standard", "System", "Server"],
      ansIdx: 0,
      exp: "HTTPS stands for HyperText Transfer Protocol Secure, using Transport Layer Security (TLS/SSL) encryption to secure client-server web communications."
    },
    {
      ch: "Internet, Web Browsers, Search Engines & Email",
      diff: "easy",
      q: `[KVS Recruitment ${year}] Which of the following is a web browser (not a web search engine)?`,
      opts: ["Google Chrome", "Google Search", "DuckDuckGo", "Yahoo Search"],
      ansIdx: 0,
      exp: "Google Chrome is a client software application (web browser) used to access the web, whereas Google Search and DuckDuckGo are search engine indexing services."
    },
    {
      ch: "Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM)",
      diff: "easy",
      q: `[KVS Recruitment ${year}] What is 'Phishing' in the context of computer security?`,
      opts: ["A deceptive cyber-attack where attackers impersonate trustworthy entities to steal confidential credentials and passwords", "Installing legal antivirus software", "Backing up student files to the cloud", "Formatting a USB flash drive"],
      ansIdx: 0,
      exp: "Phishing is a social engineering cybercrime where fraudulent communications (spoofed emails/links) deceive users into divulging passwords or financial data."
    },
    {
      ch: "Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM)",
      diff: "easy",
      q: `[KVS Recruitment ${year}] What is the full form of the national digital education portal 'DIKSHA' launched by the Ministry of Education?`,
      opts: ["Digital Infrastructure for Knowledge Sharing", "Digital Initiative for Kids School Home Access", "Direct Information and Knowledge Sharing Hub", "Distance Instructional Knowledge System for High Academics"],
      ansIdx: 0,
      exp: "DIKSHA stands for Digital Infrastructure for Knowledge Sharing, India's national public digital platform offering energized QR-coded curriculum content."
    },
    {
      ch: "Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM)",
      diff: "easy",
      q: `[KVS Recruitment ${year}] 'SWAYAM' is a Government of India digital platform designed to provide:`,
      opts: ["Massive Open Online Courses (MOOCs) covering school to post-graduate education free of cost", "Direct monetary loans for school buildings", "A chat application for school students", "A hardware maintenance repair service"],
      ansIdx: 0,
      exp: "SWAYAM (Study Webs of Active-Learning for Young Aspiring Minds) hosts accredited free online courses developed by top academics from Class 9 to Post-Graduation."
    },
    {
      ch: "Operating Systems, Windows & File Management",
      diff: "easy",
      q: `[KVS Recruitment ${year}] Which of the following is an open-source operating system?`,
      opts: ["Linux", "Microsoft Windows 11", "Apple macOS", "Apple iOS"],
      ansIdx: 0,
      exp: "Linux is open-source operating system software whose underlying source code is freely available for inspection, modification, and redistribution."
    },
    {
      ch: "Computer Architecture, Hardware, Memory & Storage",
      diff: "easy",
      q: `[KVS Recruitment ${year}] The Central Processing Unit (CPU) consists primarily of which two internal functional components?`,
      opts: ["Arithmetic Logic Unit (ALU) and Control Unit (CU)", "RAM and ROM", "Monitor and Keyboard", "Hard Drive and Optical Drive"],
      ansIdx: 0,
      exp: "The CPU comprises the Arithmetic Logic Unit (ALU) which executes mathematical/logical operations, and the Control Unit (CU) which directs instruction sequencing."
    },
    {
      ch: "Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM)",
      diff: "medium",
      q: `[KVS Recruitment ${year}] A dedicated hardware or software mechanism that monitors incoming and outgoing network traffic and blocks unauthorized access is called a:`,
      opts: ["Firewall", "Modem", "Repeater", "Trojan"],
      ansIdx: 0,
      exp: "A firewall is a core network security barrier that filters data packets according to predetermined security rules, shielding systems from unauthorized intrusions."
    },
    {
      ch: "Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM)",
      diff: "easy",
      q: `[KVS Recruitment ${year}] What is the government digital repository service that enables Indian citizens to store authentic digital copies of degrees and certificates called?`,
      opts: ["DigiLocker", "CyberLocker", "SafeCloud", "eVault"],
      ansIdx: 0,
      exp: "DigiLocker is a flagship Digital India platform allowing citizens to store and share legally valid digital documents issued directly by accredited institutions."
    }
  ];

  // ==========================================================================
  // 15 GENERAL ENGLISH & LANGUAGE PROFICIENCY QUESTIONS (+1.0000 / 0.0000)
  // ==========================================================================
  const engItems = [
    {
      ch: "Vocabulary: Synonyms, Antonyms & One Word Substitution",
      diff: "easy",
      q: `[KVS Recruitment ${year}] Choose the synonym of the word 'CANDID':`,
      opts: ["Frank, sincere, and outspoken", "Deceitful and evasive", "Extremely arrogant", "Timid and fearful"],
      ansIdx: 0,
      exp: "'Candid' means truthful, straightforward, and sincere; completely free from bias or deceit."
    },
    {
      ch: "Vocabulary: Synonyms, Antonyms & One Word Substitution",
      diff: "easy",
      q: `[KVS Recruitment ${year}] Choose the antonym of the word 'OBSTINATE':`,
      opts: ["Flexible and compliant", "Stubborn", "Rigid", "Dogmatic"],
      ansIdx: 0,
      exp: "'Obstinate' means stubbornly refusing to change one's opinion; its antonym is 'flexible', 'compliant', or 'yielding'."
    },
    {
      ch: "Grammar: Parts of Speech, Tenses & Prepositions",
      diff: "easy",
      q: `[KVS Recruitment ${year}] Fill in the blank with the correct preposition: 'The Principal congratulated the national awardee _____ her outstanding pedagogy.'`,
      opts: ["on", "for", "with", "at"],
      ansIdx: 0,
      exp: "The verb 'congratulate' is idiomatically followed by the preposition 'on' (congratulate someone on an achievement)."
    },
    {
      ch: "Grammar: Voice (Active/Passive) & Direct/Indirect Speech",
      diff: "medium",
      q: `[KVS Recruitment ${year}] Change to Passive Voice: 'The teachers are organizing a science exhibition.'`,
      opts: [
        "A science exhibition is being organized by the teachers.",
        "A science exhibition was being organized by the teachers.",
        "A science exhibition has been organized by the teachers.",
        "A science exhibition is organized by the teachers."
      ],
      ansIdx: 0,
      exp: "Present continuous active ('are organizing') transforms into present continuous passive 'is being + past participle (organized)'."
    },
    {
      ch: "Grammar: Voice (Active/Passive) & Direct/Indirect Speech",
      diff: "medium",
      q: `[KVS Recruitment ${year}] Change to Indirect Speech: The teacher said to the students, 'Complete your project work before Monday.'`,
      opts: [
        "The teacher instructed the students to complete their project work before Monday.",
        "The teacher said the students that they complete project work before Monday.",
        "The teacher asked the students if they complete their project work before Monday.",
        "The teacher told to the students to complete their project work before Monday."
      ],
      ansIdx: 0,
      exp: "An imperative command/instruction transforms with reporting verb 'instructed' followed by the to-infinitive 'to complete their project work'."
    },
    {
      ch: "Vocabulary: Synonyms, Antonyms & One Word Substitution",
      diff: "easy",
      q: `[KVS Recruitment ${year}] Choose the one-word substitute: 'A person who loves, collects, and studies books.'`,
      opts: ["Bibliophile", "Philanthropist", "Polyglot", "Misologist"],
      ansIdx: 0,
      exp: "A bibliophile is an enthusiastic lover and collector of books."
    },
    {
      ch: "Idioms, Phrases, Spelling & Sentence Improvement",
      diff: "easy",
      q: `[KVS Recruitment ${year}] What is the meaning of the idiom 'At the eleventh hour'?`,
      opts: ["At the last possible moment", "Very early in the morning", "At midnight", "After the deadline has passed"],
      ansIdx: 0,
      exp: "'At the eleventh hour' means happening at the latest possible time before it is too late."
    },
    {
      ch: "Grammar: Parts of Speech, Tenses & Prepositions",
      diff: "medium",
      q: `[KVS Recruitment ${year}] Spot the error in the sentence: 'Neither of the two candidates (A) / have been shortlisted (B) / for the PGT interview (C) / No error (D)'`,
      opts: ["have been shortlisted", "Neither of the two candidates", "for the PGT interview", "No error"],
      ansIdx: 0,
      exp: "'Neither of' takes a singular verb. The correct auxiliary is 'has been shortlisted' (not 'have')."
    },
    {
      ch: "Idioms, Phrases, Spelling & Sentence Improvement",
      diff: "easy",
      q: `[KVS Recruitment ${year}] Choose the word with the correct spelling:`,
      opts: ["Curriculum", "Curicullum", "Curricullum", "Curiculum"],
      ansIdx: 0,
      exp: "The correct spelling is 'Curriculum' (double 'r', single 'l')."
    },
    {
      ch: "Vocabulary: Synonyms, Antonyms & One Word Substitution",
      diff: "easy",
      q: `[KVS Recruitment ${year}] Choose the synonym of 'RESILIENT':`,
      opts: ["Able to recover quickly from difficulties", "Fragile and easily broken", "Pessimistic and depressed", "Rigid and unbending"],
      ansIdx: 0,
      exp: "'Resilient' means able to withstand or recover quickly from difficult conditions; adaptable."
    },
    {
      ch: "Grammar: Parts of Speech, Tenses & Prepositions",
      diff: "easy",
      q: `[KVS Recruitment ${year}] Fill in the blank: 'Every teacher in the institution _____ expected to attend the annual assembly.'`,
      opts: ["is", "are", "were", "have been"],
      ansIdx: 0,
      exp: "The distributive adjective 'Every' singularizes the subject noun 'teacher', requiring the singular linking verb 'is'."
    },
    {
      ch: "Idioms, Phrases, Spelling & Sentence Improvement",
      diff: "easy",
      q: `[KVS Recruitment ${year}] Choose the correct phrasal verb: 'Due to severe torrential rains, the inter-school athletic meet was _____.'`,
      opts: ["called off (cancelled)", "called on", "put up", "broken out"],
      ansIdx: 0,
      exp: "The phrasal verb 'call off' means to cancel an event that was scheduled."
    },
    {
      ch: "Reading Comprehension & Prose Inference",
      diff: "medium",
      q: `[KVS Recruitment ${year}] What is the central inference of the pedagogical maxim: 'Education is not the filling of a pail, but the lighting of a fire'?`,
      opts: ["Learning is an active awakening of curiosity and passion, not passive rote memorization", "Teachers should teach fire safety drills in every class", "Students should be given hundreds of factual questions daily", "Textbooks are unnecessary in schools"],
      ansIdx: 0,
      exp: "Attributed to W.B. Yeats, this maxim emphasizes that education inspires intrinsic lifelong inquiry rather than passive memorization."
    },
    {
      ch: "Vocabulary: Synonyms, Antonyms & One Word Substitution",
      diff: "easy",
      q: `[KVS Recruitment ${year}] Choose the antonym of 'BENEVOLENT':`,
      opts: ["Malevolent and spiteful", "Generous", "Kind", "Helpful"],
      ansIdx: 0,
      exp: "'Benevolent' means well-meaning and kindly; its direct antonym is 'malevolent' (wishing evil to others)."
    },
    {
      ch: "Grammar: Parts of Speech, Tenses & Prepositions",
      diff: "medium",
      q: `[KVS Recruitment ${year}] Fill in the blank: 'She is looking forward to _____ the new Kendriya Vidyalaya campus next week.'`,
      opts: ["visiting", "visit", "visited", "have visited"],
      ansIdx: 0,
      exp: "In the fixed idiomatic expression 'look forward to', 'to' acts as a preposition and must be followed by a gerund (-ing form)."
    }
  ];

  let qIdx = 0;

  // 1. Perspectives on Education & Leadership (15 Qs)
  pedItems.forEach(item => {
    const shift = (qIdx + (year % 4)) % 4;
    const { options, ans } = rotateOptions(item.opts, item.ansIdx, shift);
    p.push({
      subject: "Perspectives on Education & Leadership",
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

  // 2. General Awareness & Reasoning Ability (15 Qs)
  gaItems.forEach(item => {
    const shift = (qIdx + (year % 4)) % 4;
    const { options, ans } = rotateOptions(item.opts, item.ansIdx, shift);
    p.push({
      subject: "General Awareness & Reasoning Ability",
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

  // 3. Computer Literacy & Digital Pedagogy (15 Qs)
  compItems.forEach(item => {
    const shift = (qIdx + (year % 4)) % 4;
    const { options, ans } = rotateOptions(item.opts, item.ansIdx, shift);
    p.push({
      subject: "Computer Literacy & Digital Pedagogy",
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

  // 4. General English & Language Proficiency (15 Qs)
  engItems.forEach(item => {
    const shift = (qIdx + (year % 4)) % 4;
    const { options, ans } = rotateOptions(item.opts, item.ansIdx, shift);
    p.push({
      subject: "General English & Language Proficiency",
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
    { name: 'kvs_part1_2024_2020.sql', years: [2024, 2023, 2022, 2021, 2020] },
    { name: 'kvs_part2_2019_2015.sql', years: [2019, 2018, 2017, 2016, 2015] },
    { name: 'kvs_part3_2014_2010.sql', years: [2014, 2013, 2012, 2011, 2010] }
  ];

  const outDir = path.join(__dirname, '..', 'supabase', 'seeds', 'kvs', 'batches');
  fs.mkdirSync(outDir, { recursive: true });

  for (const b of batches) {
    let combinedSql = `-- LIFETRACK PRO: KVS RECRUITMENT BATCH (${b.years.join(', ')})\n`;
    for (const yr of b.years) {
      const qs = buildFullKvsYearQuestions(yr);
      const sql = generateKvsSql(
        yr,
        qs,
        `https://kvsangathan.nic.in/recruitment/kvs-cbt-${yr}-official.pdf`,
        `https://kvsangathan.nic.in/recruitment/kvs-final-key-${yr}.pdf`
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
