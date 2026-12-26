import 'package:flutter/material.dart';
import 'package:padhai/models/subject.dart';

/// Static syllabus catalog for Semester 8 subjects.
const List<Subject> semester8Subjects = [
  Subject(
    title: "Labour and Industrial Law",
    code: "LC 0801",
    subtitle: "Code of Wages & Industrial Relations",
    icon: Icons.engineering,
    color: Color(0xFFE57373),
    progress: 0.3,
    objectives:
        "To protect labour rights, regulate labour relations, and understand the rights/obligations of workers, unions, and employers.",
    modules: [
      Module(
        title: "Module 01: Constitutional Provisions on Labour Legislations",
        content:
            "Labour legislations and Fundamental Rights, Directive Principles of State Policy, and distribution of legislative powers.",
      ),
      Module(
        title: "Module 02: Settlement of Industrial Disputes",
        content: "Mechanisms for conflict resolution in industrial settings.",
      ),
      Module(
        title:
            "Module 03: The Industrial Disputes Act, 1947 & Unfair Labour Practices",
        content:
            "The Industrial Disputes Act, 1947: Objectives, Definitions (Industry, Industrial Disputes), Settlement Authorities/Procedures, Strikes, Lock-outs, Lay-off, Retrenchment, Recovery of Dues.\n\nUnfair Labour Practices: Under the Maharashtra Recognition of Trade Unions and Prevention of Unfair Labour Practices Act 1971.\n\nThe Industrial Employment (Standing Orders) Act, 1946: Model Standing Orders (Misconducts), Disciplinary Proceedings (Inquiry, Charge-sheet, Punishment).",
      ),
      Module(
        title: "Module 04: The Factories Act, 1948",
        content:
            "Objectives, Definitions, Health, Safety, Welfare Measures, Working Hours (Adults), Employment of Young Persons/Women, Leaves.",
      ),
      Module(
        title: "Module 05: The Employees' Compensation Act, 1923",
        content:
            "Objects, Definitions, Employer's Liability, Compensation Amount, Doctrines of Notional Extension and Added Peril.",
      ),
      Module(
        title:
            "Module 06: The Contract Labour (Regulation and Abolition) Act, 1970",
        content:
            "Registration of establishments, Licensing of Contractors, Welfare/Health of labour, Penalties.",
      ),
      Module(
        title: "Module 07: Laws Relating to Wages",
        content:
            "The Minimum Wages Act, 1948: Definition of Wages, Fixation/Revision of Minimum Wages, Wage Theories.\n\nThe Payment of Wages Act, 1936: Payment, Deductions, Authorities.",
      ),
    ],
    recommendedReadings: [
      "Avtar Singh",
      "G.M. Kothari",
      "H.L. Kumar",
      "P.L. Malik",
      "S.D. Puri",
      "S.N. Mishra",
      "V.G. Goswami",
    ],
  ),
  Subject(
    title: "Jurisprudence",
    code: "LC 0802",
    subtitle: "Legal Theory & Philosophy",
    icon: Icons.gavel,
    color: Color(0xFFBA68C8),
    progress: 0.1,
    objectives:
        "To develop an analytical approach to the nature of law, legal systems, and basic legal concepts like Rights, Property, and Liability.",
    modules: [
      Module(
        title: "Module 01: Introduction to Jurisprudence",
        content:
            "Meaning, Nature, Utility; Classification of Law; Relationship between Law and Morality.",
      ),
      Module(
        title: "Module 02: Sources of Law",
        content:
            "Legislation: Kinds, merits/demerits.\nPrecedent: Theories, Stare Decisis, Art 141, ratio decidendi, obiter dicta, prospective overruling.\nCustom: Essentials, kinds, Volkgeist.\nJuristic Writings: Significance.",
      ),
      Module(
        title: "Module 03: Natural Law Theories",
        content:
            "Classical: Plato, Aristotle, St. Augustine, Aquinas.\nSocial Contract: Grotius, Hobbes, Locke, Rousseau.\nRevival: Lon Fuller, H.L.A. Hart on Natural Law, John Finnis.",
      ),
      Module(
        title: "Module 04: Legal Positivism",
        content:
            "Bentham and John Austin; Hart's concept of law; Kelsen's Theory.",
      ),
      Module(
        title: "Module 05: Sociological, Realist and Historical Schools",
        content:
            "Sociological: Roscoe Pound.\nRealist: American (Holmes, Llewellyn, Frank) and Scandinavian (Hagerstrom, Ross, Olivercrona).\nHistorical: Savigny, Maine; Comparison with Analytical School.",
      ),
      Module(
        title: "Module 06: Critical Legal Studies",
        content:
            "Feminist Jurisprudence: Liberal, Radical, Postmodern.\nCritical Race Theory: Critique of Liberalism/Civil Rights Scholarship, Reconstruction Jurisprudence.",
      ),
      Module(
        title: "Module 07: Rights and Duties",
        content:
            "Definitions, Characteristics, Kinds, Theories, Hohfeldian Classification.",
      ),
      Module(
        title: "Module 08: Concept of Property and Obligations",
        content:
            "Property: Meaning, Kinds, Theories, Acquisition.\nObligations: Definition, Solitary, Sources.",
      ),
      Module(
        title: "Module 09: Concepts of Ownership and Possession",
        content:
            "Ownership: Characteristics, Subject-matter, Kinds, Modes of acquisition.\nPossession: Meaning, Kinds, Acquisition, Remedies.\nComparison of Ownership and Possession.",
      ),
      Module(
        title: "Module 10: Concept of Person",
        content:
            "Natural vs Legal, Status of animals/dead/unborn, Kinds of Legal Persons, Theories of Legal Personality.",
      ),
      Module(
        title: "Module 11: Concept of Title",
        content:
            "Definition, Classification, Agreements (Importance, Kinds, Validity).",
      ),
      Module(
        title: "Module 12: Concept of Liability",
        content:
            "Civil vs Penal, Conditions, Measures of Liability, Strict/Absolute Liability, Vicarious Liability, Corporations.",
      ),
    ],
    recommendedReadings: [
      "Bodenheimer",
      "Salmond (Fitzgerald)",
      "W. Friedman",
      "H.L.A. Hart",
      "Roscoe Pound",
      "V.D. Mahajan",
    ],
  ),
  Subject(
    title: "Law of Evidence",
    code: "LC 0803",
    subtitle: "Indian Evidence Act, 1872",
    icon: Icons.visibility,
    color: Color(0xFF64B5F6),
    progress: 0.5,
    objectives:
        "Principles of evidence law, application in proceedings, and IT Act provisions.",
    modules: [
      Module(
        title: "Module 01: Introduction (Sections 1-5)",
        content:
            "Importance, Civil/Criminal role, Interpretation clause, Presumptions (May/Shall/Conclusive), IT Act definitions, Relevancy vs Admissibility.",
      ),
      Module(
        title: "Module 02: Relevancy of Facts I",
        content:
            "Relevant Facts (Sec 6-16), Admissions (Sec 17-23, 31), Confessions (Sec 24-30).",
      ),
      Module(
        title: "Module 03: Relevancy of Facts II",
        content:
            "Persons who cannot be found (Sec 32-33), Special Circumstances (Sec 34-39), Judgments (Sec 40-44).",
      ),
      Module(
        title: "Module 04: Relevancy of Facts III",
        content:
            "Opinions (Sec 45-51), Character (Sec 52-55), Facts needing no proof (Sec 56-58).",
      ),
      Module(
        title: "Module 05: Oral and Documentary Evidence I",
        content: "Oral (Sec 59-60), Documentary (Sec 61-78).",
      ),
      Module(
        title: "Module 06/07: Oral and Documentary Evidence II",
        content:
            "Presumptions as to Documents/Electronic Records (Sec 79-90A).\nExclusion of Oral by Documentary Evidence (Sec 91-100).",
      ),
      Module(
        title: "Module 07 (continued): Burden of Proof",
        content:
            "Burden of Proof (Sec 101-111), Presumptions (Sec 111A-114A), Estoppel (Sec 115-117).",
      ),
      Module(
        title: "Module 08: Witnesses and Examinations",
        content:
            "Witnesses (Sec 118-134), Examinations (Sec 135-166), Improper Admission/Rejection (Sec 167).",
      ),
    ],
    recommendedReadings: [
      "V.P. Sarathi",
      "M. Monir",
      "Avtar Singh",
      "Ratanlal and Dhirajlal",
      "Sarkar",
      "Batuklal",
    ],
  ),
  Subject(
    title: "ADR",
    code: "LP 0804",
    subtitle: "Mediation & Arbitration",
    icon: Icons.handshake,
    color: Color(0xFF81C784),
    progress: 0.0,
    objectives:
        "Acquaint students with ADR modes (Arbitration, Conciliation, etc.), procedures, and practical applications. Marking: Written Exam (80 Marks) + Written Submissions/Viva (20 Marks).",
    modules: [
      Module(
        title: "Module 01: ADR Mechanisms",
        content:
            "Definitions/History; Legal Services Authority Act 1987 (Structure/Functions); Forms (Negotiation, Mediation, Conciliation, Arbitration, Lok Adalat).",
      ),
      Module(
        title: "Module 02: Negotiation and Mediation",
        content:
            "Negotiation: Theories, Types, Process, International negotiation.\nMediation: Theories, Role, Good offices.",
      ),
      Module(
        title: "Module 03: Conciliation",
        content:
            "Under Arb & Conciliation Act 1996; Role of Conciliator, Techniques, Termination.",
      ),
      Module(
        title: "Module 04: Arbitration",
        content:
            "History, Types (Domestic, International, Institutional), Advantages/Disadvantages.",
      ),
      Module(
        title: "Module 05: Arbitration Agreement",
        content:
            "Essentials, Validity, Severability, Binding on third parties, Court referral.",
      ),
      Module(
        title: "Module 06: Arbitral Tribunal",
        content:
            "Constitution, Disclosures/Disqualification, Jurisdiction, Interim measures (Tribunal vs Court).",
      ),
      Module(
        title: "Module 07: Arbitration Proceedings and Award",
        content:
            "Procedure, Evidence, Confidentiality, Fast track; Awards (Types, Finality, Correction); Setting aside awards, Enforcement.",
      ),
      Module(
        title: "Module 08: International Perspectives and Foreign Awards",
        content:
            "UNCITRAL Model Law, Geneva Protocol 1923, New York Convention 1958, Enforcement of Foreign Awards.",
      ),
    ],
    recommendedReadings: [
      "Justice R.P. Sethi",
      "Madhusudan Saharay",
      "Avtar Singh",
      "Ashwini Kumar Bansal",
    ],
  ),
  Subject(
    title: "Civil Minor Acts",
    code: "LO 0808",
    subtitle: "Specific Relief & Limitation Act",
    icon: Icons.account_balance,
    color: Color(0xFFFFB74D),
    progress: 0.2,
    objectives: "Understanding of various minor civil legislations.",
    modules: [
      Module(
        title: "Mod 1: The Interest Act, 1978",
        content: "Power to allow interest, Sec 34 CPC, Arbitrators.",
      ),
      Module(
        title: "Mod 2: Maharashtra Civil Courts Act, 1869",
        content: "District Courts, Civil Judges (Jurisdiction/Transfer).",
      ),
      Module(
        title: "Mod 3: Suits Valuation Act, 1887",
        content: "Valuation of Land/Suits, Objections.",
      ),
      Module(
        title: "Mod 4: Maharashtra Court Fees Act, 1959",
        content: "Computation, Ad-valorem/Fixed fees, Refund, Exemptions.",
      ),
      Module(
        title: "Mod 5: Registration Act, 1908",
        content:
            "Compulsory/Optional documents, Procedure, Effect of non-registration.",
      ),
      Module(
        title: "Mod 6: Maharashtra Stamp Act, 1958",
        content:
            "Liability, Adjudication, Penalties for not duly stamped instruments.",
      ),
      Module(
        title: "Mod 7: Negotiable Instruments Act, 1881",
        content:
            "Types, Negotiation, Presentment, Dishonour (Criminal liability), Crossed cheques.",
      ),
    ],
    recommendedReadings: [],
  ),
];
