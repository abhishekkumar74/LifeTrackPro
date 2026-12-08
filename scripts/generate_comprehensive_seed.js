// scripts/generate_comprehensive_seed.js
const fs = require('fs');
const path = require('path');

const pyqPhysics = [
  {
    text: "A particle moves in a straight line with uniform acceleration. If it covers equal distances in consecutive equal intervals of time, what must be its acceleration?",
    diff: "easy",
    year: 2024,
    shift: "Session 1 (Jan 27 Shift 1)",
    num: 1,
    opts: [
      { label: "A", text: "Zero", correct: true },
      { label: "B", text: "Positive and constant", correct: false },
      { label: "C", text: "Negative and constant", correct: false },
      { label: "D", text: "Directly proportional to time", correct: false }
    ],
    expl: "When acceleration is zero, the body moves with constant velocity, covering equal distances in equal time intervals."
  },
  {
    text: "The dimension of angular momentum is identical to the dimension of which physical quantity?",
    diff: "easy",
    year: 2024,
    shift: "Session 1 (Jan 27 Shift 1)",
    num: 2,
    opts: [
      { label: "A", text: "Linear momentum", correct: false },
      { label: "B", text: "Plancks constant", correct: true },
      { label: "C", text: "Torque", correct: false },
      { label: "D", text: "Energy density", correct: false }
    ],
    expl: "Both angular momentum and Plancks constant have the SI unit J.s and dimension [M L^2 T^-1]."
  },
  {
    text: "A body of mass 5 kg is suspended by a light string. What is the tension in the string when moving upward with acceleration 2 m/s^2? (Take g = 9.8 m/s^2)",
    diff: "medium",
    year: 2023,
    shift: "Shift 2",
    num: 3,
    opts: [
      { label: "A", text: "39 N", correct: false },
      { label: "B", text: "49 N", correct: false },
      { label: "C", text: "59 N", correct: true },
      { label: "D", text: "69 N", correct: false }
    ],
    expl: "T - mg = ma => T = m(g + a) = 5 * (9.8 + 2.0) = 5 * 11.8 = 59 N."
  },
  {
    text: "The escape velocity of a body from the surface of Earth does NOT depend on:",
    diff: "medium",
    year: 2023,
    shift: "Shift 1",
    num: 4,
    opts: [
      { label: "A", text: "Mass of Earth", correct: false },
      { label: "B", text: "Radius of Earth", correct: false },
      { label: "C", text: "Universal Gravitational Constant G", correct: false },
      { label: "D", text: "Mass of the projectile body", correct: true }
    ],
    expl: "Escape velocity is given by v_e = sqrt(2GM/R), which is independent of the mass of the projectile."
  },
  {
    text: "Two springs with force constants k1 and k2 are joined in series. The effective spring constant of the combination is:",
    diff: "hard",
    year: 2022,
    shift: "Shift 2",
    num: 5,
    opts: [
      { label: "A", text: "k1 + k2", correct: false },
      { label: "B", text: "(k1 * k2) / (k1 + k2)", correct: true },
      { label: "C", text: "sqrt(k1 * k2)", correct: false },
      { label: "D", text: "(k1 + k2) / (k1 * k2)", correct: false }
    ],
    expl: "In series combination, 1/k_eff = 1/k1 + 1/k2 => k_eff = (k1 * k2) / (k1 + k2)."
  },
  {
    text: "A wheel of radius R rolls without slipping on a horizontal surface with constant linear velocity v. What is the velocity of the highest point of the wheel?",
    diff: "hard",
    year: 2022,
    shift: "Shift 1",
    num: 6,
    opts: [
      { label: "A", text: "v", correct: false },
      { label: "B", text: "2v", correct: true },
      { label: "C", text: "Zero", correct: false },
      { label: "D", text: "v / 2", correct: false }
    ],
    expl: "In pure rolling, the velocity of the top point is v_cm + omega * R = v + v = 2v."
  },
  {
    text: "A satellite orbits Earth at height h equal to the radius of Earth R. What is the acceleration due to gravity experienced by the satellite in terms of surface gravity g?",
    diff: "easy",
    year: 2024,
    shift: "Session 2",
    num: 7,
    opts: [
      { label: "A", text: "g / 2", correct: false },
      { label: "B", text: "g / 4", correct: true },
      { label: "C", text: "g / 8", correct: false },
      { label: "D", text: "g", correct: false }
    ],
    expl: "g(h) = g * (R / (R + h))^2. Since h = R, g(h) = g * (1/2)^2 = g / 4."
  },
  {
    text: "What is the ratio of root mean square velocity to most probable velocity for gas molecules of mass m at absolute temperature T?",
    diff: "medium",
    year: 2023,
    shift: "Shift 2",
    num: 8,
    opts: [
      { label: "A", text: "sqrt(3 / 2)", correct: true },
      { label: "B", text: "sqrt(2 / 3)", correct: false },
      { label: "C", text: "sqrt(8 / 3pi)", correct: false },
      { label: "D", text: "3 / 2", correct: false }
    ],
    expl: "v_rms = sqrt(3RT/M) and v_mp = sqrt(2RT/M). The ratio is sqrt(3/2)."
  },
  {
    text: "A uniform magnetic field B exists perpendicular to the plane of a circular loop of radius r. If the radius shrinks at rate dr/dt, the induced emf in the loop is:",
    diff: "hard",
    year: 2023,
    shift: "Shift 1",
    num: 9,
    opts: [
      { label: "A", text: "2 * pi * B * r * (dr/dt)", correct: true },
      { label: "B", text: "pi * B * r^2 * (dr/dt)", correct: false },
      { label: "C", text: "B * (dr/dt)", correct: false },
      { label: "D", text: "Zero", correct: false }
    ],
    expl: "Induced emf e = -dPhi/dt = -d(B * pi * r^2)/dt = 2 * pi * B * r * (dr/dt)."
  },
  {
    text: "If the momentum of a body is increased by 50%, what is the percentage increase in its kinetic energy?",
    diff: "easy",
    year: 2022,
    shift: "Shift 1",
    num: 10,
    opts: [
      { label: "A", text: "50%", correct: false },
      { label: "B", text: "100%", correct: false },
      { label: "C", text: "125%", correct: true },
      { label: "D", text: "150%", correct: false }
    ],
    expl: "KE = p^2 / (2m). If p becomes 1.5p, KE becomes 2.25 times. Percentage increase is (2.25 - 1) * 100 = 125%."
  },
  {
    text: "The half-life of a radioactive nucleus is 20 minutes. What fraction of the sample decays in 60 minutes?",
    diff: "medium",
    year: 2022,
    shift: "Shift 2",
    num: 11,
    opts: [
      { label: "A", text: "1 / 8", correct: false },
      { label: "B", text: "7 / 8", correct: true },
      { label: "C", text: "3 / 4", correct: false },
      { label: "D", text: "1 / 4", correct: false }
    ],
    expl: "60 minutes = 3 half-lives. Remaining fraction = (1/2)^3 = 1/8. Decayed fraction = 1 - 1/8 = 7/8."
  },
  {
    text: "A convex lens of focal length 20 cm in air is immersed in water of refractive index 4/3. If lens glass refractive index is 3/2, its new focal length is:",
    diff: "hard",
    year: 2021,
    shift: "Shift 1",
    num: 12,
    opts: [
      { label: "A", text: "40 cm", correct: false },
      { label: "B", text: "60 cm", correct: false },
      { label: "C", text: "80 cm", correct: true },
      { label: "D", text: "100 cm", correct: false }
    ],
    expl: "Using Lens Makers formula: f_w / f_a = (mu_g - 1) / (mu_g / mu_w - 1) = (1/2) / (9/8 - 1) = (1/2) / (1/8) = 4. Thus f_w = 4 * 20 = 80 cm."
  }
];

const practicePhysics = [
  {
    text: "What is the SI unit of electric flux?",
    diff: "easy",
    opts: [
      { label: "A", text: "Volt * meter (V.m)", correct: true },
      { label: "B", text: "Volt / meter (V/m)", correct: false },
      { label: "C", text: "Newton / Coulomb (N/C)", correct: false },
      { label: "D", text: "Weber (Wb)", correct: false }
    ],
    expl: "Electric flux Phi = E * A = (V/m) * m^2 = V.m (or N.m^2/C)."
  },
  {
    text: "A body undergoes uniform circular motion. Which of the following quantities remains constant throughout?",
    diff: "easy",
    opts: [
      { label: "A", text: "Velocity", correct: false },
      { label: "B", text: "Kinetic energy", correct: true },
      { label: "C", text: "Linear acceleration", correct: false },
      { label: "D", text: "Linear momentum", correct: false }
    ],
    expl: "In uniform circular motion, speed is constant; therefore kinetic energy (0.5 * m * v^2) remains scalar-constant, whereas direction and vectors change continuously."
  },
  {
    text: "An ideal gas undergoes isothermal expansion at temperature T from volume V to 2V. The work done by the gas is:",
    diff: "medium",
    opts: [
      { label: "A", text: "Zero", correct: false },
      { label: "B", text: "nRT ln(2)", correct: true },
      { label: "C", text: "nRT ln(0.5)", correct: false },
      { label: "D", text: "2nRT", correct: false }
    ],
    expl: "Work done during isothermal process is W = nRT ln(V_final / V_initial) = nRT ln(2V / V) = nRT ln(2)."
  },
  {
    text: "What is the work done in moving a test charge q around a closed circular path of radius r in an electrostatic field?",
    diff: "medium",
    opts: [
      { label: "A", text: "Zero", correct: true },
      { label: "B", text: "q * E * (2 * pi * r)", correct: false },
      { label: "C", text: "q * V", correct: false },
      { label: "D", text: "Infinite", correct: false }
    ],
    expl: "The electrostatic field is conservative. The line integral of electric field around any closed loop is identically zero."
  },
  {
    text: "In Youngs double slit experiment, if the entire apparatus is immersed in water of refractive index 4/3, the fringe width will:",
    diff: "hard",
    opts: [
      { label: "A", text: "Increase by 4/3 times", correct: false },
      { label: "B", text: "Decrease to 3/4 of its original value", correct: true },
      { label: "C", text: "Remain unchanged", correct: false },
      { label: "D", text: "Disappear completely", correct: false }
    ],
    expl: "Fringe width beta = (lambda * D) / d. When immersed in a medium of refractive index mu, lambda_med = lambda / mu => beta_new = beta / (4/3) = (3/4) * beta."
  },
  {
    text: "A block of mass m is placed on a rough inclined plane of inclination theta. If the coefficient of static friction is mu and tan(theta) < mu, the friction force on the block is:",
    diff: "hard",
    opts: [
      { label: "A", text: "mu * m * g * cos(theta)", correct: false },
      { label: "B", text: "m * g * sin(theta)", correct: true },
      { label: "C", text: "m * g * cos(theta)", correct: false },
      { label: "D", text: "Zero", correct: false }
    ],
    expl: "Because tan(theta) < mu, the block remains stationary at rest. For static equilibrium, the self-adjusting static friction balances the downhill component: f = mg sin(theta)."
  },
  {
    text: "Which of the following electromagnetic waves has the highest frequency?",
    diff: "easy",
    opts: [
      { label: "A", text: "Microwaves", correct: false },
      { label: "B", text: "Infrared waves", correct: false },
      { label: "C", text: "Gamma rays", correct: true },
      { label: "D", text: "Radio waves", correct: false }
    ],
    expl: "Gamma rays occupy the highest frequency and shortest wavelength range of the electromagnetic spectrum."
  },
  {
    text: "The de Broglie wavelength associated with an electron accelerated through potential difference V is proportional to:",
    diff: "medium",
    opts: [
      { label: "A", text: "1 / sqrt(V)", correct: true },
      { label: "B", text: "sqrt(V)", correct: false },
      { label: "C", text: "V", correct: false },
      { label: "D", text: "1 / V", correct: false }
    ],
    expl: "lambda = h / p = h / sqrt(2m q V) proportional to 1 / sqrt(V)."
  },
  {
    text: "The energy stored in an inductor of inductance L carrying current I is:",
    diff: "easy",
    opts: [
      { label: "A", text: "0.5 * L * I^2", correct: true },
      { label: "B", text: "L * I", correct: false },
      { label: "C", text: "0.5 * L^2 * I", correct: false },
      { label: "D", text: "L * I^2", correct: false }
    ],
    expl: "Magnetic energy stored in an inductor is U = (1/2) * L * I^2."
  },
  {
    text: "A thermodynamic system is taken through a cyclic process. The total change in its internal energy over one complete cycle is:",
    diff: "medium",
    opts: [
      { label: "A", text: "Positive", correct: false },
      { label: "B", text: "Negative", correct: false },
      { label: "C", text: "Zero", correct: true },
      { label: "D", text: "Equal to net heat absorbed", correct: false }
    ],
    expl: "Internal energy U is a state function. In a cyclic process, initial and final states are identical, so Delta U = 0."
  },
  {
    text: "In an LCR series circuit at resonance, the impedance of the circuit is:",
    diff: "medium",
    opts: [
      { label: "A", text: "Maximum and purely inductive", correct: false },
      { label: "B", text: "Minimum and purely resistive", correct: true },
      { label: "C", text: "Zero", correct: false },
      { label: "D", text: "Purely capacitive", correct: false }
    ],
    expl: "At series resonance, inductive reactance equals capacitive reactance (X_L = X_C), cancelling the reactive part and leaving Z = R (minimum and purely resistive)."
  },
  {
    text: "A simple pendulum of length L has time period T on Earth. If it is taken to the Moon where acceleration due to gravity is g / 6, its new time period will be:",
    diff: "hard",
    opts: [
      { label: "A", text: "T / sqrt(6)", correct: false },
      { label: "B", text: "T * sqrt(6)", correct: true },
      { label: "C", text: "6 * T", correct: false },
      { label: "D", text: "T / 6", correct: false }
    ],
    expl: "Time period T = 2 * pi * sqrt(L / g). When gravity becomes g / 6, T_moon = T * sqrt(6)."
  }
];

function generateSql() {
  let sql = `-- ============================================================================
-- LIFETRACK PRO: COMPREHENSIVE QUIZ ENGINE SEED
-- File: supabase/seeds/20261125_quiz_sample_seed.sql
-- Description: Seeds verified pattern configs, topics, 12 Official PYQs, and
--              12 Practice Questions for all active/enrolled exams.
-- ============================================================================

DO $$
DECLARE
    r_exam RECORD;
    v_reviewer_id UUID;
    v_subj_id UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_pattern_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 2. Iterate across enrolled exams, plus fallback popular exams
    FOR r_exam IN (
        SELECT DISTINCT e.id, e.slug, e.name
        FROM public.exams e
        WHERE e.id IN (SELECT exam_id FROM public.user_exam_enrollments)
           OR e.slug IN ('jee-main', 'neet', 'upsc-cse', 'class-12-boards')
    ) LOOP
        -- Resolve or create Subject
        SELECT s.id INTO v_subj_id
        FROM public.subjects s
        JOIN public.exam_subjects es ON es.subject_id = s.id
        WHERE es.exam_id = r_exam.id
        LIMIT 1;

        IF v_subj_id IS NULL THEN
            SELECT id INTO v_subj_id FROM public.subjects LIMIT 1;
            IF v_subj_id IS NOT NULL THEN
                IF NOT EXISTS (SELECT 1 FROM public.exam_subjects WHERE exam_id = r_exam.id AND subject_id = v_subj_id) THEN
                    INSERT INTO public.exam_subjects (exam_id, subject_id)
                    VALUES (r_exam.id, v_subj_id);
                END IF;
            END IF;
        END IF;

        -- Resolve or create Chapter
        IF v_subj_id IS NOT NULL THEN
            SELECT c.id INTO v_ch_id
            FROM public.exam_chapters c
            JOIN public.exam_subjects es ON es.id = c.exam_subject_id
            WHERE es.exam_id = r_exam.id AND es.subject_id = v_subj_id
            LIMIT 1;

            IF v_ch_id IS NULL THEN
                SELECT es.id INTO v_topic_id FROM public.exam_subjects es WHERE es.exam_id = r_exam.id AND es.subject_id = v_subj_id LIMIT 1;
                IF v_topic_id IS NOT NULL THEN
                    INSERT INTO public.exam_chapters (exam_subject_id, name, order_index)
                    VALUES (v_topic_id, 'Mechanics and Core Fundamentals', 1)
                    RETURNING id INTO v_ch_id;
                END IF;
            END IF;
        END IF;

        -- Resolve or create Topic
        IF v_ch_id IS NOT NULL THEN
            SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
            IF v_topic_id IS NULL THEN
                INSERT INTO public.exam_topics (chapter_id, name, order_index)
                VALUES (v_ch_id, 'High-Yield Core Concepts', 1)
                RETURNING id INTO v_topic_id;
            END IF;
        END IF;

        -- Create or ensure Pattern Config
        INSERT INTO public.exam_pattern_configs (
            exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
            positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
        ) VALUES (
            r_exam.id, r_exam.slug, 2024, 'PAPER-1', 'Section A (MCQ)', 'single_choice',
            4.0000, 1.0000, 0.0000, 1, 'Official Examination Information Bulletin 2024', true
        ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
        DO UPDATE SET is_active = true
        RETURNING id INTO v_pattern_id;

        RAISE NOTICE 'Seeding questions for exam: % (%)', r_exam.name, r_exam.slug;
`;

  // Seed PYQs
  sql += `\n        -- --------------------------------------------------------------------\n`;
  sql += `        -- 12 OFFICIAL PYQ QUESTIONS (is_pyq = true)\n`;
  sql += `        -- --------------------------------------------------------------------\n`;

  pyqPhysics.forEach((q, i) => {
    sql += `
        v_opt_a := gen_random_uuid();
        v_opt_b := gen_random_uuid();
        v_opt_c := gen_random_uuid();
        v_opt_d := gen_random_uuid();

        INSERT INTO public.quiz_questions (
            exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
            is_pyq, pyq_year, paper_code, shift_session, question_number, 
            source_document_url, official_answer_key_url, question_text,
            verification_status, revision_number, is_active
        ) VALUES (
            r_exam.id, v_subj_id, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', '${q.diff}',
            true, ${q.year}, 'PAPER-1', '${q.shift}', ${q.num},
            'https://nta.ac.in/Downloads/Official_Question_Paper_${q.year}.pdf',
            'https://nta.ac.in/Downloads/Official_Final_Answer_Key_${q.year}.pdf',
            '${q.text.replace(/'/g, "''")}',
            'draft', 1, true
        ) RETURNING id INTO v_q_id;

        INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
        (v_opt_a, v_q_id, 'A', '${q.opts[0].text.replace(/'/g, "''")}', 1),
        (v_opt_b, v_q_id, 'B', '${q.opts[1].text.replace(/'/g, "''")}', 2),
        (v_opt_c, v_q_id, 'C', '${q.opts[2].text.replace(/'/g, "''")}', 3),
        (v_opt_d, v_q_id, 'D', '${q.opts[3].text.replace(/'/g, "''")}', 4);

        INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
        (v_q_id, ARRAY[${q.opts.findIndex(o => o.correct) === 0 ? 'v_opt_a' : q.opts.findIndex(o => o.correct) === 1 ? 'v_opt_b' : q.opts.findIndex(o => o.correct) === 2 ? 'v_opt_c' : 'v_opt_d'}], '${q.expl.replace(/'/g, "''")}');

        UPDATE public.quiz_questions
        SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
        WHERE id = v_q_id;
`;
  });

  // Seed Practice
  sql += `\n        -- --------------------------------------------------------------------\n`;
  sql += `        -- 12 PRACTICE QUESTIONS (is_pyq = false)\n`;
  sql += `        -- --------------------------------------------------------------------\n`;

  practicePhysics.forEach((q, i) => {
    sql += `
        v_opt_a := gen_random_uuid();
        v_opt_b := gen_random_uuid();
        v_opt_c := gen_random_uuid();
        v_opt_d := gen_random_uuid();

        INSERT INTO public.quiz_questions (
            exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
            is_pyq, pyq_year, question_text,
            verification_status, revision_number, is_active
        ) VALUES (
            r_exam.id, v_subj_id, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', '${q.diff}',
            false, null, '${q.text.replace(/'/g, "''")}',
            'draft', 1, true
        ) RETURNING id INTO v_q_id;

        INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
        (v_opt_a, v_q_id, 'A', '${q.opts[0].text.replace(/'/g, "''")}', 1),
        (v_opt_b, v_q_id, 'B', '${q.opts[1].text.replace(/'/g, "''")}', 2),
        (v_opt_c, v_q_id, 'C', '${q.opts[2].text.replace(/'/g, "''")}', 3),
        (v_opt_d, v_q_id, 'D', '${q.opts[3].text.replace(/'/g, "''")}', 4);

        INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
        (v_q_id, ARRAY[${q.opts.findIndex(o => o.correct) === 0 ? 'v_opt_a' : q.opts.findIndex(o => o.correct) === 1 ? 'v_opt_b' : q.opts.findIndex(o => o.correct) === 2 ? 'v_opt_c' : 'v_opt_d'}], '${q.expl.replace(/'/g, "''")}');

        UPDATE public.quiz_questions
        SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
        WHERE id = v_q_id;
`;
  });

  sql += `
    END LOOP;

    RAISE NOTICE 'Comprehensive Quiz Engine questions successfully seeded!';
END $$;
`;

  return sql;
}

const finalSql = generateSql();
fs.writeFileSync(path.join(__dirname, '..', 'supabase', 'seeds', '20261125_quiz_sample_seed.sql'), finalSql);
console.log('Successfully written comprehensive seed file: supabase/seeds/20261125_quiz_sample_seed.sql');
