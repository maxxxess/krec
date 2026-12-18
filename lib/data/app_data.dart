import 'package:material_symbols_icons/symbols.dart';

import 'models.dart';

/// All static content of the website lives here.
/// Phase 2 replaces these lists with API responses inside the controllers.
class AppData {
  AppData._();

  static const brand = 'Korea Residency and Education Center (KREC)';
  static const phone = '01330009565';
  static const address = '247 Senpara Parbata (Adarsha School Gate No.2), Mirpur 10, Dhaka 1216';

  static const categories = {
    'all': 'All Programs',
    'ai-ict': 'AI & ICT',
    'language': 'Korean Language',
    'career': 'Core Skill & Earning',
    'visa': 'Visa Prep',
  };

  static const wallets = ['bKash', 'Nagad', 'Rocket'];

  // Home
  static const homeTitle = 'School to Global — AI, ICT & Study in South Korea';
  static const homeText =
      'Empowering Bangladeshi students with advanced AI skills, ICT certifications, and direct pathways to top South Korean universities and D-2 / D-4 student visas.';
  static const methodsText =
      'Modern, hands-on techniques engineered to turn classroom theory into real-world ICT & AI mastery.';
  static const earnTitle = 'Learn to Earn — With an After-Class AI Mentor by Your Side';
  static const earnTextStart =
      "Traditional institutes stop teaching when the class ends. As Bangladesh's emerging AI-powered tech education brand, KREC pairs every student with a dedicated ";
  static const earnTextBold = 'AI Mentor for ICT & IT Skills';
  static const earnTextEnd =
      ' after class—guiding you from your first line of code to freelance income and global tech careers.';
  static const chatQuestion =
      'How do I deploy my Python FastAPI project for a freelance client demo?';
  static const chatAnswerStart = "Let's containerize it in 3 steps: add a ";
  static const chatAnswerCode = 'Dockerfile';
  static const chatAnswerEnd =
      ', set your environment keys, and push to Cloud Run. Want me to check your code?';

  // Our Courses
  static const coursesText =
      'Structured online and offline cohorts in Dhaka designed for school-to-university AI & ICT mastery, Korean language proficiency, and D-2 / D-4 student visas.';
  static const counselingTitle = 'Need help choosing your AI or Korean Study track?';
  static const counselingText =
      'Speak directly with a KREC academic counselor in Mirpur 10 or via WhatsApp on 01330009565.';
  static const emptyTitle = 'New batches will be announced soon.';
  static const emptyText = 'Call or WhatsApp 01330009565 for details.';

  // About Us
  static const aboutTitle = 'Bridging Bangladesh & South Korea Through AI, ICT & Higher Education';
  static const aboutText =
      'Korea Residency and Education Center (KREC) is a leading Bangladeshi education and technology institution guiding learners from school level to international university admission—combining modern AI & ICT skill development with trusted South Korean D-2 and D-4 student visa consultancy.';
  static const cultureText =
      'Our classrooms pair Bangladeshi learners with Korean mentors and modern university standards—ensuring every student masters both technical AI/ICT skills and Korean cultural fluency before departure.';
  static const hashtags = ['#StudyInKorea', '#AIandICT', '#KoreanLanguage'];

  // Student Portal
  static const welcomeText =
      'Your KREC Student Portal Home — track your enrolled AI/ICT cohort, visa milestones, and upcoming sessions.';
  static const currentUnit = 'Module 04 — Practical AI Implementation';
  static const nextSession = 'AI Project Review · Today 14:00';
  static const aiAssistantText =
      'Ask questions about Python labs, TOPIK study plans, or South Korea visa documentation anytime.';

  static const homeStats = [
    StatItem('98%', 'Visa Success Rate'),
    StatItem('D-2 / D-4', 'Study Visa Approved'),
    StatItem('1,200+', 'Students Enrolled'),
  ];

  static const aboutStats = [
    StatItem('98%', 'Visa Approval Rate', 'Verified D-2 & D-4 student outcomes'),
    StatItem('1,200+', 'Students Enrolled', 'Across AI, ICT & Korean cohorts'),
    StatItem('18+', 'Partner Universities', 'Direct admission & scholarship links'),
    StatItem('24/7', 'AI & Advisor Support', 'Continuous portal & hotline guidance'),
  ];

  static const programs = [
    InfoItem(
      icon: Symbols.psychology,
      title: 'AI & ICT Student Course',
      description:
          'Advanced Python, ML, Cloud & ICT foundational tracks tailored for global tech standards.',
      tag: 'D-2 / D-4 Eligible',
    ),
    InfoItem(
      icon: Symbols.work_outline,
      title: 'Core Skill & Earning',
      description:
          'Practical vocational skillsets, freelance prep, and career incubation for South Korean industrial standards.',
      tag: '100% Industry Linked',
    ),
    InfoItem(
      icon: Symbols.flight_takeoff,
      title: 'South Korea D-4 / D-2 Visa',
      description:
          'Comprehensive academic language & study visa assistance from residence registration to departure.',
      tag: 'Approved Status', // this one uses AppBadge.success
    ),
  ];

  static const methods = [
    InfoItem(
      icon: Symbols.smart_toy,
      title: '24/7 Post-Class AI Mentor',
      description:
          'Learning continues after class—our AI Mentor debugs code, explains ICT concepts, and quizzes you anytime.',
      tag: 'Always-On Support',
    ),
    InfoItem(
      icon: Symbols.terminal,
      title: 'Project-First Micro Labs',
      description:
          'Skip passive slides. Every session ships a working Python, Web, or AI module into your live student portfolio.',
      tag: 'Hands-On Output',
    ),
    InfoItem(
      icon: Symbols.groups,
      title: 'BD–Korea Hybrid Mentorship',
      description:
          'Learn in Dhaka with local instructors while receiving weekly technical & academic reviews from Korean mentors.',
      tag: 'Global Standards',
    ),
    InfoItem(
      icon: Symbols.speed,
      title: 'Adaptive Skill Sprints',
      description:
          'Weekly skill checkpoints adjust your practice exercises to your exact pace—from school beginner to university pro.',
      tag: 'Personalized Pace',
    ),
    InfoItem(
      icon: Symbols.workspace_premium,
      title: 'Career & Visa Simulation',
      description:
          'Mock freelance client briefs, tech interviews, and D-2 / D-4 embassy prep integrated right into your final weeks.',
      tag: 'Outcome Driven',
    ),
  ];

  /// value = title, label = text under it
  static const earnSteps = [
    StatItem('Master in Class', 'Live AI, ICT & Korean labs'),
    StatItem('AI Mentor 24/7', 'After-class IT skill coaching'),
    StatItem('Earn Globally', 'Freelance & Korea tech roles'),
  ];

  static const courses = [
    Course(
      id: 'ict-ai-mentor',
      title: 'ICT Learning With AI Mentor',
      description:
          'Hands-on Python, Machine Learning, Cloud fundamentals, and applied AI project labs for university and industry readiness.',
      category: 'ai-ict',
      icon: Symbols.psychology,
      badge: 'Batch 14 Open',
      duration: '16 Weeks',
      mode: 'Online / Offline',
      note: 'D-2 / D-4 Eligible',
      details: CourseDetails(
        batch: 'AI & ICT · BATCH 14 OPEN',
        summary:
            'Master Python programming, practical Machine Learning, Cloud fundamentals, and AI-assisted software workflows—built specifically for Bangladeshi students preparing for South Korean universities and global tech careers.',
        price: '৳18,500',
        priceNote: 'Full 16-Week Cohort',
        facts: [
          StatItem('16 Weeks', '3 Live Classes / Week'),
          StatItem('Hybrid Mode', 'Mirpur 10 Lab & Online'),
          StatItem('4.9 / 5.0', '180+ Alumni Reviews'),
        ],
        modules: [
          CourseModule(
            'Python & Algorithmic Foundations',
            'Core syntax, data structures, and problem-solving with 24/7 AI Mentor code reviews.',
            'Weeks 1–4',
          ),
          CourseModule(
            'Applied Machine Learning & AI Tools',
            'Model training, prompt engineering, and building real-world AI assistant applications.',
            'Weeks 5–9',
          ),
          CourseModule(
            'Cloud Infrastructure & ICT Systems',
            'Linux essentials, REST APIs, database design, and deploying scalable web apps.',
            'Weeks 10–13',
          ),
          CourseModule(
            'Capstone Project & Korean Tech Prep',
            'Portfolio defense, scholarship SOP workshop, and D-2 / D-4 university readiness review.',
            'Weeks 14–16',
          ),
        ],
        benefits: [
          '24/7 AI Mentor & Student Portal Access',
          'Verified KREC Completion Certificate',
          '1-on-1 D-2 / D-4 Korea Study Counseling',
        ],
      ),
    ),
    Course(
      id: 'full-stack-blockchain',
      title: 'Full-Stack Web & Blockchain',
      description:
          'Modern TypeScript, React, backend APIs, and cloud deployment workflows aligned with Korean tech company engineering standards.',
      category: 'ai-ict',
      icon: Symbols.code,
      badge: 'Project Based',
      duration: '14 Weeks',
      mode: 'Hybrid Lab',
      note: 'Portfolio Included',
    ),
    Course(
      id: 'core-skill-earning',
      title: 'Core Skill & Earning Incubation',
      description:
          'Practical UI/UX design, data analytics, and global freelancing preparation so students build income while studying.',
      category: 'career',
      icon: Symbols.work_outline,
      badge: 'Industry Linked',
      badgeIsDark: true,
      duration: '12 Weeks',
      mode: 'Live Mentorship',
      note: 'Career Track',
    ),
    Course(
      id: 'young-innovators',
      title: 'School-to-Global Young Innovators',
      description:
          'Early ICT literacy, logical problem-solving, and AI tool fluency for high school students aiming for international STEM degrees.',
      category: 'ai-ict',
      icon: Symbols.rocket_launch,
      badge: 'School Level',
      duration: '10 Weeks',
      mode: 'Weekend Cohort',
      note: 'Grades 8–12',
    ),
  ];

  static const schedule = [
    ScheduleItem('Korean Language Seminar', '10:30 – 12:00'),
    ScheduleItem('AI & ICT Practical Lab', '14:00 – 16:30'),
    ScheduleItem('Visa Consultation Slot', '16:45'),
  ];

  static const visaSteps = ['Documents', 'Verification', 'Interview', 'Visa Ready'];
}
