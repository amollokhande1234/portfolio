class SiteLinks {
  static const github = 'https://github.com/amollokhande1234';
  static const String? linkedIn = 'https://www.linkedin.com/in/lokhandeamol';
  static const String? email = 'lokhandeamol70289@gmail.com';
  static const String? callBooking = null;
}

enum ProjectType { app, package, plugin }

class ArchitectureLayer {
  final String title;
  final List<String> components;
  final String responsibility;
  const ArchitectureLayer(this.title, this.components, this.responsibility);
}

class ArchitectureDecision {
  final String lead;
  final String description;
  const ArchitectureDecision(this.lead, this.description);
}

class Architecture {
  final String overview;
  final List<ArchitectureLayer> layers;
  final List<ArchitectureDecision> decisions;
  const Architecture(this.overview, this.layers, this.decisions);
}

class Project {
  final String slug;
  final String title;
  final ProjectType type;
  final List<String> tags;
  final String tech;
  final String solves;
  final String built;
  final String result;
  final String? packageName;
  final String? pubUrl;
  final String? liveUrl;
  final String? repoUrl;
  final String architectureSlug;
  final Architecture architecture;
  const Project({
    required this.slug,
    required this.title,
    required this.type,
    required this.tags,
    required this.tech,
    required this.solves,
    required this.built,
    required this.result,
    this.packageName,
    this.pubUrl,
    this.liveUrl,
    this.repoUrl,
    required this.architectureSlug,
    required this.architecture,
  });
}

class ExperienceProject {
  final String title;
  final String platforms;
  final String description;
  const ExperienceProject(this.title, this.platforms, this.description);
}

class Experience {
  final String company;
  final String role;
  final String dateRange;
  final String mainPoint;
  final String description;
  final List<String> highlights;
  final String tech;
  final List<ExperienceProject> projects;
  const Experience(
    this.company,
    this.role,
    this.dateRange,
    this.mainPoint,
    this.description,
    this.highlights,
    this.tech, {
    this.projects = const [],
  });
}

class Skills {
  final String group;
  final List<String> items;
  const Skills(this.group, this.items);
}

const skills = [
  Skills('Mobile Development', [
    'Flutter',
    'Dart',
    'Android',
    'Kotlin',
    'Java',
    'iOS',
    'Mobile Apps',
    'Flutter Web',
    'Flutter Desktop (Windows/macOS)',
  ]),
  Skills('Design Patterns and Architecture', [
    'Clean Architecture',
    'MVVM',
    'Repository Pattern',
    'Android Design Patterns',
  ]),
  Skills('Reactive Programming and State Management', [
    'Reactive Programming',
    'Bloc',
    'Cubit',
    'Provider',
    'WebSockets',
    'Socket.IO',
  ]),
  Skills('Backend and APIs', [
    'Node.js',
    'Express.js',
    'REST APIs',
    'JWT Authentication',
    'Firebase',
    'Appwrite',
    'Postman',
  ]),
  Skills('Native Integration', [
    'Platform Channels',
    'iOS Camera/LiDAR APIs',
    'Win32 Native Interop',
    'Unity 3D',
    'WebRTC',
    'Mediasoup',
  ]),
  Skills('Databases', ['MySQL', 'MongoDB', 'Firebase']),
  Skills('Tools and Version Control', [
    'Git',
    'GitHub',
    'Android Studio',
    'Xcode',
    'VS Code',
  ]),
  Skills('Languages', ['Dart', 'Kotlin', 'Java', 'Python', 'SQL']),
];

const projects = [
  Project(
    slug: 'windows-nfc',
    architectureSlug: 'windows-nfc',
    title: 'NFC reader package for Flutter on Windows',
    type: ProjectType.package,
    tags: ['package', 'windows', 'nfc', 'native'],
    tech: 'Flutter · Dart · Windows · NFC',
    packageName: 'universal_nfc',
    pubUrl: 'https://pub.dev/packages/universal_nfc',
    liveUrl: 'https://pub.dev/packages/universal_nfc',
    solves:
        'An urgent Windows project needed NFC reading without Flutter support.',
    built:
        'I built a custom package connecting the Flutter app to the native NFC reader. The package made the reader integration reusable from Dart.',
    result: 'I delivered the package before the deadline.',
    architecture: Architecture(
      'The project needed NFC reading on Windows from a Flutter app. I built a package to connect the Dart side to the native reader. The boundary keeps the reader integration reusable across Flutter code.',
      [
        ArchitectureLayer('Flutter app', [
          'Dart',
          'NFC calls',
        ], 'Requests reader operations from the package.'),
        ArchitectureLayer('Package', [
          'Dart interface',
          'Windows bridge',
        ], 'Connects Flutter requests to the native reader.'),
        ArchitectureLayer('Windows', [
          'Native NFC reader',
        ], 'Performs the reader operations on Windows.'),
      ],
      [
        ArchitectureDecision(
          'Reusable package.',
          'The reader integration lives in a custom package so the app can use it through Flutter.',
        ),
        ArchitectureDecision(
          'Windows boundary.',
          'The native reader is connected at the Windows boundary where Flutter support was missing.',
        ),
        ArchitectureDecision(
          'Urgent delivery.',
          'The package addressed the missing support in time for the project deadline.',
        ),
      ],
    ),
  ),
  Project(
    slug: 'native-exe-host',
    architectureSlug: 'native-exe-host',
    title: 'Native exe host plugin (ultramind)',
    type: ProjectType.plugin,
    tags: ['package', 'plugin', 'windows', 'native'],
    tech: 'Flutter · Windows · Native integration',
    packageName: 'native_exe_host',
    pubUrl: 'https://pub.dev/packages/native_exe_host',
    liveUrl: 'https://pub.dev/packages/native_exe_host',
    solves:
        'Ultramind needed to host native executables from Flutter on Windows.',
    built:
        'I built a plugin that launches any exe attached or detached and handles executables with multiple subprocesses. It assigns a specific window to each exe.',
    result: 'Five projects reused the plugin, reducing development time.',
    architecture: Architecture(
      'The plugin hosts native executables from a Flutter Windows app. It needs to accommodate attached and detached launches as well as executables with multiple subprocesses. Window assignment is part of the hosting boundary.',
      [
        ArchitectureLayer('Flutter app', [
          'Dart',
          'Host requests',
        ], 'Requests executable hosting from the plugin.'),
        ArchitectureLayer('Plugin', [
          'Launch mode',
          'Process handling',
        ], 'Coordinates the requested launch and subprocess handling.'),
        ArchitectureLayer('Windows', [
          'Executables',
          'Windows',
        ], 'Hosts the native processes and their assigned windows.'),
      ],
      [
        ArchitectureDecision(
          'Launch modes.',
          'Supporting attached and detached launches lets the host handle both ways of starting an exe.',
        ),
        ArchitectureDecision(
          'Subprocesses.',
          'The plugin handles executables that spawn multiple subprocesses.',
        ),
        ArchitectureDecision(
          'Window assignment.',
          'Each exe can be assigned a specific window.',
        ),
        ArchitectureDecision(
          'Reuse.',
          'Five projects reused the plugin, cutting development time.',
        ),
      ],
    ),
  ),
  Project(
    slug: 'meditrack',
    architectureSlug: 'meditrack',
    title: 'MediTrack',
    type: ProjectType.app,
    tags: ['app', 'android', 'ios', 'firebase', 'ai-chat'],
    tech: 'Flutter · Firebase · Cloudinary · DeepSeek API',
    repoUrl: 'https://github.com/amollokhande1234/MediTrack-HealthCare',
    liveUrl: null,
    solves:
        'Doctors and patients usually juggle separate tools for appointments, medicine schedules and follow-up questions. MediTrack puts both sides in one healthcare app.',
    built:
        'I built a dual-interface Flutter app with separate dashboards for doctors and patients. Patients can book and manage appointments and set medicine reminders. Doctors and patients can chat in real time, and an AI health assistant powered by the DeepSeek API gives instant guidance. Firebase handles auth and data, and Cloudinary stores medical images.',
    result:
        'Patients and doctors share one workflow for appointments, reminders, chat and AI guidance.',
    architecture: Architecture(
      'MediTrack is a healthcare app with two interfaces, one for doctors and one for patients. Both talk to Firebase for authentication and data, while images go to cloud storage and health questions go to an AI assistant.',
      [
        ArchitectureLayer(
          'Presentation',
          ['Flutter UI', 'Patient dashboard', 'Doctor dashboard'],
          'Shows each role its own screens for appointments, medicines and chat.',
        ),
        ArchitectureLayer('Backend', [
          'Firebase Auth',
          'Cloud Firestore',
          'Realtime Database',
        ], 'Handles sign-in, appointment data and real-time chat.'),
        ArchitectureLayer('Storage', [
          'Firebase Storage',
          'Cloudinary',
        ], 'Stores medical files and images.'),
        ArchitectureLayer('AI', [
          'DeepSeek API',
        ], 'Answers health questions in the AI chat.'),
      ],
      [
        ArchitectureDecision(
          'Two interfaces, one app.',
          'Doctors and patients get separate dashboards so each role only sees what it needs.',
        ),
        ArchitectureDecision(
          'Firebase as the backend.',
          'Firebase Auth, Firestore and Realtime Database cover sign-in, appointments and live chat without a custom server.',
        ),
        ArchitectureDecision(
          'Separate file storage.',
          'Medical images go to Cloudinary and Firebase Storage, which keeps large files out of the main database.',
        ),
        ArchitectureDecision(
          'AI as a separate service.',
          'The DeepSeek chatbot sits behind its own integration, so it can be changed without touching the rest of the app.',
        ),
      ],
    ),
  ),
  Project(
    slug: 'code-share',
    architectureSlug: 'code-share',
    title: 'Code Share',
    type: ProjectType.app,
    tags: ['app', 'web', 'appwrite', 'file-sharing', 'password-protected'],
    tech: 'Flutter · Appwrite · Web',
    repoUrl: 'https://github.com/amollokhande1234/Code-Share',
    liveUrl: null,
    solves:
        'Sharing a file with one person often means sending it through a chat app or email with no control over who opens it. Code Share lets you share a file by link and protect it with a password.',
    built:
        'I built a Flutter web app on an Appwrite backend. Users upload files, manage them from a dashboard, and share them through password-protected links. Anyone with the link has to enter the password before they can download the file.',
    result:
        'Files can be uploaded, shared by link and downloaded only by people who have the password.',
    architecture: Architecture(
      'Code Share is a file sharing app built with Flutter on the web and Appwrite as the backend. The goal is simple: upload a file, protect it with a password and share a link.',
      [
        ArchitectureLayer('Presentation', [
          'Flutter web UI',
          'Upload and dashboard screens',
          'Download screen',
        ], 'Lets users upload, manage and download files.'),
        ArchitectureLayer('Sharing', [
          'Password-protected links',
        ], 'Requires the password before a shared file can be downloaded.'),
        ArchitectureLayer('Backend', [
          'Appwrite',
        ], 'Powers file uploads, downloads and access to the stored files.'),
      ],
      [
        ArchitectureDecision(
          'Password-protected links.',
          'A shared file can only be downloaded after the password is entered.',
        ),
        ArchitectureDecision(
          'Appwrite as the backend.',
          'Appwrite powers uploads and downloads, so the app stays focused on the interface.',
        ),
        ArchitectureDecision(
          'A dashboard for uploads.',
          'Users manage their uploaded files in one place instead of tracking links by hand.',
        ),
        ArchitectureDecision(
          'Responsive web UI.',
          'The Flutter web interface is built to be clean and responsive.',
        ),
      ],
    ),
  ),
];

const experience = [
  Experience(
    'Marworx Technologies Pvt. Ltd., Pune, India',
    'Software & Flutter Developer',
    'Sep 2025 – Present',
    'Delivered production apps across mobile, Windows, IoT and VR, end to end.',
    'I build and ship Flutter products with REST APIs, native bridges and store releases.',
    [],
    'Flutter · Dart · Bloc/Cubit · Clean Architecture · Node.js · Express.js · Win32 · Platform Channels · Unity 3D · WebRTC · Mediasoup · NFC · Inno Setup',
    projects: [
      ExperienceProject(
        'SFC ONE',
        'Android, iOS',
        'Designed Node.js/Express.js REST APIs for the query-management module for end-to-end query tracking, and built the Flutter app with Clean Architecture and Bloc/Cubit.',
      ),
      ExperienceProject(
        'Thermoverse',
        'Windows',
        'Built a Flutter launcher and download manager for Thermax serving 20,000 users, with an offline-first architecture, encryption and decryption of application files, hidden app files, and a single executable built with Inno Setup. Optimized load and launch performance.',
      ),
      ExperienceProject(
        'Thermax Exhibition',
        'Windows, Android',
        'Implemented NFC tap-to-interact, deployed at 5 exhibitions with a seamless experience.',
      ),
      ExperienceProject(
        'Ultramind',
        'Windows, IoT, Android',
        'Developed a Win32/Platform Channels layer so a Flutter Windows app hosts and controls a Unity .exe. A USB-connected tablet operates it, and an Arduino Uno on the PC blinks a light whenever the data changes. The entire system works without a network.',
      ),
      ExperienceProject(
        'CCU',
        'VR, Tablet',
        'Built a seamless VR experience with a bidirectional Flutter–Unity 3D bridge over deep links and real-time sockets syncing 3 clients (VR, Windows, tablet), a 360° launcher, and in-house low-latency WebRTC/Mediasoup screen sharing.',
      ),
      ExperienceProject(
        'Other',
        'iOS · Store releases',
        'Built an iOS LiDAR scanner for 3D reconstruction, and managed releases on 5 platforms to the Play Store and App Store.',
      ),
    ],
  ),
  Experience(
    'Digitrack Sports Pvt. Ltd., Pune, India',
    'Software & App Developer',
    'Jun 2024 – Jun 2025',
    'Built reusable Flutter UI and core modules for three apps.',
    'Built responsive, reusable Flutter UI components and core modules for 3 apps: sports tracking, e-commerce administration, and delivery.',
    [
      'Integrated the Google Maps API for real-time delivery tracking and location-based functionality.',
      'Worked with cross-functional teams to debug issues and deliver features on schedule.',
    ],
    'Flutter · Dart · Google Maps API · REST APIs',
  ),
];
