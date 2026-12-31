import '../models/resume_data.dart';

final defaultResumeData = ResumeData(
  personalInfo: PersonalInfo(
    name: 'Vishal Bhardwaj',
    title: 'Flutter Developer',
    bio:
        'Flutter Developer with ~4 years of experience building scalable, high-performance mobile applications across enterprise and consumer domains. Specialized in state management (BLoC, GetX), offline-first architecture, and complex business workflows including logistics, ecommerce, and ERP systems.',
    email: 'devb7647@gmail.com',
    phone: '+91 9350911847',
    location: 'Sonipat, India',
    github: 'https://github.com/VISHALBHARDWAJ123',
    linkedin: 'https://www.linkedin.com/in/vishal-bhardwaj-574385200',
    website: '',
    imageUrl:
        'https://raw.githubusercontent.com/VISHALBHARDWAJ123/resume/main/IMG_2242.JPG',
  ),
  skillCategories: [
    SkillCategory(
      categoryName: 'Strong',
      skills: [
        'Flutter',
        'Dart',
        'BLoC',
        'REST APIs',
        'SQLite',
        'App Architecture',
      ],
    ),
    SkillCategory(
      categoryName: 'Intermediate',
      skills: [
        'Firebase',
        'Supabase',
        'GetX',
        'Background Sync',
      ],
    ),
    SkillCategory(
      categoryName: 'Familiar',
      skills: [
        'Kotlin',
        'Java',
      ],
    ),
    SkillCategory(
      categoryName: 'Tools',
      skills: [
        'Android Studio',
        'VS Code',
        'Git',
      ],
    ),
  ],
  experiences: [
    WorkExperience(
      company: 'Softcore Infotech Pvt. Ltd',
      role: 'Flutter Developer',
      period: 'April 2025 - Present',
      location: 'India',
      highlights: [
        'Developed enterprise-grade Flutter applications for business workflows.',
        'Implemented scalable architecture, API integrations, and offline-first systems.',
        'Improved application performance through optimized state management and caching.',
        'Built admin panels, product systems, and ledger tracking solutions.',
        'Developed Janak, a product and order management system with filtering and admin workflows.',
        'Developed Radhee Bilty, a logistics document management system.',
        'Built a geo-location based attendance system with tracking capabilities.',
        'Developed Sumitra, an internal enterprise workflow platform.',
        'Built RTC, a customer order and ledger tracking system.',
      ],
    ),
    WorkExperience(
      company: 'Nexever Pvt Ltd',
      role: 'Flutter Developer',
      period: 'June 2024 - August 2024',
      location: 'Mohali, India',
      highlights: [
        'Developed cross-platform applications ensuring smooth UX and performance.',
        'Collaborated with UI/UX and backend teams for timely delivery.',
        'Developed ImmiNex, an immigration services platform.',
        'Worked on a scalable ecommerce platform.',
        'Developed G’Day Talk, a real-time chat application.',
        'Built Tasty Punjab, a food delivery application.',
      ],
    ),
    WorkExperience(
      company: 'Matrid Technologies',
      role: 'Flutter Developer',
      period: 'April 2021 - June 2024',
      location: 'Mohali, India',
      highlights: [
        'Built and deployed Flutter applications for Android and iOS.',
        'Implemented offline caching and Firebase integrations.',
        'Published applications on Google Play Store and Apple App Store.',
        'Improved application stability and reduced crashes.',
        'Developed THE One, a multi-country ecommerce application.',
        'Worked on an ecommerce application for a BBQ outlet system.',
        'Developed MSP, a price analysis tool.',
        'Built Loccam, a tracking device integration application.',
      ],
    ),
  ],
  projects: [
    Project(
      title: 'Gaming Launcher',
      description:
          'A Flutter-based gaming launcher interface for organizing and launching games.',
      technologies: ['Flutter', 'Dart'],
      link: 'https://github.com/VISHALBHARDWAJ123/gaming_launcher',
    ),
    Project(
      title: 'Interactive Resume Portfolio',
      description:
          'A multi-template Flutter web resume and portfolio builder with live editing, shader backgrounds, and PDF export.',
      technologies: ['Flutter', 'Dart', 'Flutter Web', 'PDF'],
      link: 'https://github.com/VISHALBHARDWAJ123/resume',
    ),
    Project(
      title: 'Bot Terms and Conditions',
      description:
          'Web pages and legal documentation for bot terms and conditions.',
      technologies: ['HTML'],
      link: 'https://github.com/VISHALBHARDWAJ123/bot_terms_and_conditions',
    ),
    Project(
      title: 'Music Player Flutter',
      description:
          'A cross-platform music player application built with Flutter.',
      technologies: ['Flutter', 'HTML'],
      link: 'https://github.com/VISHALBHARDWAJ123/music_player_flutter',
    ),
    Project(
      title: 'Mixbox 3D Model',
      description:
          'A 3D model showcase and interactive viewer project.',
      technologies: ['3D', 'GitHub'],
      link: 'https://github.com/VISHALBHARDWAJ123/mixbox_3d_model',
    ),
    Project(
      title: 'NexHaptic',
      description:
          'This cross-platform plugin provides haptic feedback for both Android and iOS devices, allowing you to trigger three types of vibration feedback.',
      technologies: ['Flutter', 'Dart', 'Android', 'iOS Plugin'],
      link: 'https://github.com/VISHALBHARDWAJ123/nex_haptic',
    ),
    Project(
      title: 'NexImage',
      description:
          'NexImage demonstrates the flexibility and capability of managing diverse media types with efficient image rendering in Flutter.',
      technologies: ['Flutter', 'Dart', 'Image Rendering'],
      link: 'https://github.com/VISHALBHARDWAJ123/nex_image',
    ),
    Project(
      title: 'Anime Library',
      description:
          'Personal Project (Anime Library using MobX) for browsing and discovering anime content.',
      technologies: ['Flutter', 'Dart', 'MobX', 'REST APIs'],
      link: 'https://github.com/VISHALBHARDWAJ123/anime_library',
    ),
    Project(
      title: 'Flutter Dominant Color Container',
      description:
          'A custom Flutter widget that dynamically extracts the dominant color from an image and applies it as the background color of a container for cohesive UI design.',
      technologies: ['Flutter', 'Dart', 'C++', 'Image Processing', 'UI Theming'],
      link:
          'https://github.com/VISHALBHARDWAJ123/flutter_dominant_color_container',
    ),
    Project(
      title: 'Order Extension',
      description:
          'A utility extension project for streamlining order workflows.',
      technologies: ['Extension', 'GitHub'],
      link: 'https://github.com/VISHALBHARDWAJ123/order_extension',
    ),
    Project(
      title: 'WidgetRebirth',
      description:
          'A Flutter widget utility that provides the ability to restart or rebuild an application from anywhere within the widget tree.',
      technologies: ['Flutter', 'Dart', 'C++', 'Widget Lifecycle'],
      link: 'https://github.com/VISHALBHARDWAJ123/WidgetRebith',
    ),
    Project(
      title: 'Tablet Detector',
      description:
          'A utility for detecting tablet form factors and adapting responsive layouts.',
      technologies: ['Flutter', 'Responsive UI'],
      link: 'https://github.com/VISHALBHARDWAJ123/tablet_detector',
    ),
    Project(
      title: 'Companies Houses',
      description:
          'A JavaScript project for querying and working with Companies House data.',
      technologies: ['JavaScript'],
      link: 'https://github.com/VISHALBHARDWAJ123/companies_houses',
    ),
    Project(
      title: 'Twitter Clone',
      description:
          'A Twitter clone application built with Flutter and Dart.',
      technologies: ['Flutter', 'Dart'],
      link: 'https://github.com/VISHALBHARDWAJ123/twitter_clone',
    ),
    Project(
      title: 'Play Music',
      description: 'Simple Piano App built for interactive audio playback.',
      technologies: ['Flutter', 'Audio'],
      link: 'https://github.com/VISHALBHARDWAJ123/play_music',
    ),
    Project(
      title: 'MI Weather Card',
      description: 'Simple Weather App featuring MIUI-inspired weather cards.',
      technologies: ['Flutter', 'Dart'],
      link: 'https://github.com/VISHALBHARDWAJ123/MI_Weather_Card',
    ),
    Project(
      title: 'Shared Prefs',
      description: 'Flutter Shared Preference Simple Example for local persistence.',
      technologies: ['Flutter', 'Dart', 'SharedPreferences'],
      link: 'https://github.com/VISHALBHARDWAJ123/shared_prefs',
    ),
    Project(
      title: 'Testing App',
      description: 'SimpleApi with Bloc Pattern with Provider lib.',
      technologies: ['Flutter', 'Dart', 'BLoC', 'Provider'],
      link: 'https://github.com/VISHALBHARDWAJ123/testing_app',
    ),
    Project(
      title: 'ApiExample in Flutter',
      description: 'How to use provider package in Flutter with REST APIs.',
      technologies: ['Flutter', 'Provider', 'REST APIs'],
      link: 'https://github.com/VISHALBHARDWAJ123/ApiExample-in-Flutter',
    ),
    Project(
      title: 'AsyncTaskPractice',
      description: 'Android asynchronous task practice project.',
      technologies: ['Android', 'Java'],
      link: 'https://github.com/VISHALBHARDWAJ123/AsyncTaskPractice',
    ),
    Project(
      title: 'Broadcast Receiver',
      description: 'Simple System Broadcast Receiver Example for Android.',
      technologies: ['Java', 'Android'],
      link: 'https://github.com/VISHALBHARDWAJ123/Broadcast_Reciever',
    ),
    Project(
      title: 'How to Keep Screen On',
      description: 'Android example demonstrating how to wake up and keep the device screen on.',
      technologies: ['Java', 'Android'],
      link: 'https://github.com/VISHALBHARDWAJ123/how-to-keep-screen-on',
    ),
    Project(
      title: 'Contact Demo',
      description: 'Demo application for accessing and displaying device contacts.',
      technologies: ['Android', 'Contacts'],
      link: 'https://github.com/VISHALBHARDWAJ123/ConatactDemo',
    ),
    Project(
      title: 'How to Hide Soft Keyboard',
      description: 'Hiding keyboard on the touch of UI rather than EditText in Android.',
      technologies: ['Java', 'Android'],
      link: 'https://github.com/VISHALBHARDWAJ123/how-to-hide-soft-keyboard',
    ),
    Project(
      title: 'VISHAL',
      description: 'Early PHP web project hosted on GitHub.',
      technologies: ['PHP'],
      link: 'https://github.com/VISHALBHARDWAJ123/VISHAL',
    ),
  ],
  education: [
    Education(
      institution: 'Guru Bharmanand Government Polytechnic Institute',
      degree: 'Diploma in Computer and Information Sciences',
      period: '2020',
      location: 'Nilokheri, India',
    ),
  ],
);
