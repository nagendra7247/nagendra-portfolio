import '../models/project_model.dart';
import '../models/skill_model.dart';
import '../models/experience_model.dart';
import '../models/education_model.dart';

class AchievementMetric {
  final String title;
  final String highlight;
  final String description;
  final String iconName;

  const AchievementMetric({
    required this.title,
    required this.highlight,
    required this.description,
    required this.iconName,
  });
}

class PortfolioData {
  static const String name = "Nagendra Thakur";
  static const String title = "Flutter Developer | Mobile Application Developer";
  static const String location = "Indore, Madhya Pradesh, India";
  static const String phone = "+91 8305002179";
  static const String phoneUrl = "tel:+918305002179";
  static const String email = "thakurankit5493@gmail.com";
  static const String emailUrl = "mailto:thakurankit5493@gmail.com";

  static const String linkedinUrl = "https://www.linkedin.com/in/nagendra-thakur-312b47378?utm_source=share_via&utm_content=profile&utm_medium=member_android";
  static const String githubUrl = "https://github.com/nagendra7247";
  static const String portfolioUrl = "https://nagendra7247.github.io/nagendra-portfolio/";

  static const String availabilityStatus =
      "Open to Flutter Developer opportunities, remote positions, international relocation and visa-sponsored opportunities.";

  static const String heroDescription = 
      "I build scalable, user-friendly mobile applications using Flutter and Dart. Experienced in developing production-ready applications, integrating REST APIs, Firebase, payment gateways, maps, authentication and real-time features. Passionate about building impactful digital products and exploring global engineering opportunities.";

  static const String resumePath = "data/resume/resume.pdf";
  static const String profileImage = "data/images/profile.jpeg";

  // Main Highlight — App Deployment Achievement
  static const String deploymentHighlightTitle = "Building & Delivering Production-Ready Mobile Applications";
  static const String deploymentHighlightSubtitle =
      "Hands-on experience engineering, testing, and deploying cross-platform applications published on the Apple App Store and Google Play Store.";

  static const List<AchievementMetric> achievementMetrics = [
    AchievementMetric(
      title: "Published Apps",
      highlight: "4 Apps",
      description: "ACSD, CaziPro, Perivis, and Africa Cargo Shipping published on official stores.",
      iconName: "apps",
    ),
    AchievementMetric(
      title: "Store Listings",
      highlight: "5 Listings",
      description: "Official deployments on Google Play Store & Apple App Store.",
      iconName: "rocket",
    ),
    AchievementMetric(
      title: "Cross-Platform",
      highlight: "Android & iOS",
      description: "Production Flutter development adhering to store guidelines.",
      iconName: "devices",
    ),
    AchievementMetric(
      title: "Store Deployment",
      highlight: "End-to-End",
      description: "Hands-on experience with Google Play Console & App Store Connect.",
      iconName: "check_circle",
    ),
  ];

  // Professional Experience
  static const List<Experience> experiences = [
    Experience(
      title: "Flutter Developer",
      company: "Web N Soft Solutions",
      period: "August 2025 – Present",
      description:
          "Developing and maintaining cross-platform Flutter applications. Building responsive and reusable UI components. Integrating REST APIs and Firebase services. Implementing state management using BLoC, GetX and Provider. Integrating Google Maps, GPS tracking and navigation. Implementing authentication and third-party integrations. Debugging, performance optimization and production deployment.",
    ),
    Experience(
      title: "Flutter Intern",
      company: "Mxpertz Infolabs",
      period: "May 2025 – July 2025",
      description:
          "Flutter UI development. REST API integration. Bug fixing and application improvements. Learning Flutter architecture and development practices.",
    ),
  ];

  // Technical Skills categorized into clean categories
  static const Map<String, List<String>> categorizedSkills = {
    "Programming": ["Dart", "C", "C++", "Python"],
    "Framework": ["Flutter"],
    "State Management": ["BLoC", "GetX", "Provider"],
    "Backend & APIs": ["REST APIs", "JSON", "Dio", "HTTP"],
    "Firebase": ["Authentication", "Firestore", "Push Notifications"],
    "Maps & Location": ["Google Maps API", "GPS Tracking"],
    "Integrations": ["WebView", "Deep Linking", "OAuth", "Google Sign-In", "Sign in with Apple"],
    "Tools": ["Git", "GitHub", "Android Studio", "VS Code", "Xcode", "Postman"],
  };

  static List<Skill> get skills {
    final List<Skill> list = [];
    categorizedSkills.forEach((category, skillList) {
      for (final skillName in skillList) {
        list.add(Skill(name: skillName, category: category));
      }
    });
    return list;
  }

  // Real Published Featured Projects
  static const List<Project> projects = [
    Project(
      title: "ACSD – Driver Management App",
      category: "Logistics & Delivery Management",
      role: "Flutter Developer",
      description:
          "A specialized logistics and driver management mobile application published on the Apple App Store for driver scheduling, order pickup/delivery workflows, GPS tracking, and proof of delivery.",
      features: [
        "Driver management and authentication",
        "Pickup and delivery order management workflows",
        "GPS tracking and Google Maps navigation",
        "Order scheduling and shift management",
        "Delivery status updates",
        "Digital proof of delivery capture",
      ],
      responsibilities: [
        "Designed and implemented driver management UI and order workflows",
        "Integrated REST APIs for real-time order updates and driver status",
        "Configured GPS tracking and turn-by-turn navigation",
        "Managed iOS build configuration, signing, and App Store Connect publishing",
      ],
      technologies: [
        "Flutter", "Dart", "REST APIs", "Google Maps API", "GPS Tracking", "iOS", "Xcode", "App Store Connect"
      ],
      image: "data/images/project_delivery.png",
      isFeatured: true,
      isDeployed: true,
      appStoreUrl: "https://apps.apple.com/us/app/acsd/id6823185366",
    ),
    Project(
      title: "CaziPro – Work & Hire",
      category: "Community & Opportunity Platform",
      role: "Flutter Developer",
      description:
          "A dual-platform community and hiring platform published on Google Play and Apple App Store, connecting professionals, job opportunities, work requests, and interactive user feeds.",
      features: [
        "Work and hiring opportunity marketplace",
        "User onboarding and professional profile management",
        "Community social feed and interactive networking",
        "Backend API integration for real-time listings and chat",
      ],
      responsibilities: [
        "Built responsive user-facing UI and onboarding workflows",
        "Integrated backend REST API services and caching layer",
        "Implemented state management using BLoC and Provider",
        "Successfully deployed release builds to Google Play Store and Apple App Store",
      ],
      technologies: [
        "Flutter", "Dart", "REST APIs", "Provider", "BLoC", "Android", "iOS", "Google Play", "App Store"
      ],
      image: "data/images/project_cazipro.png",
      isFeatured: true,
      isDeployed: true,
      playStoreUrl: "https://play.google.com/store/apps/details?id=com.cazipro.android",
      appStoreUrl: "https://apps.apple.com/us/app/cazipro-work-hire/id6742171127",
    ),
    Project(
      title: "Perivis – Capital Markets & Regulatory Intelligence",
      category: "Capital Markets & Regulatory Intelligence",
      role: "Flutter Developer",
      description:
          "An enterprise Android application published on Google Play delivering capital markets intelligence through custom Flutter WebView integration, deep linking, and OAuth sign-in.",
      features: [
        "Flutter WebView integration with optimized rendering",
        "Deep linking for direct screen routing from web URLs",
        "Secure authentication workflows & token handling",
        "Google Sign-In integration",
        "Android application configuration & Google Play deployment",
      ],
      responsibilities: [
        "Engineered custom Flutter WebView wrapper for web app integration",
        "Configured deep linking handler to parse external URL schemes",
        "Integrated Google Sign-In OAuth authentication flow",
        "Configured Android release builds, ProGuard rules, and Google Play Store deployment",
      ],
      technologies: [
        "Flutter", "Dart", "WebView", "Deep Linking", "Google Sign-In", "OAuth", "REST APIs", "Google Play"
      ],
      image: "data/images/project_perivis.png",
      isFeatured: true,
      isDeployed: true,
      playStoreUrl: "https://play.google.com/store/apps/details?id=com.perivis.android",
    ),
    Project(
      title: "Africa Cargo Shipping",
      category: "Logistics & Cargo Shipping",
      role: "Flutter Developer",
      description:
          "An international cargo shipping and logistics mobile application published on the Apple App Store for booking cargo shipments, tracking cargo status, managing shipping documentation, and schedule inspection.",
      features: [
        "Cargo shipping booking & instant quote calculations",
        "Real-time shipment and cargo tracking",
        "Consignment and shipping documentation management",
        "Schedule and route inspection",
        "Real-time push notifications for cargo status updates",
      ],
      responsibilities: [
        "Designed and implemented cargo management UI and booking workflows",
        "Integrated REST APIs for live cargo tracking and quote calculations",
        "Configured push notifications for real-time shipment status alerts",
        "Managed iOS build configuration, signing, and Apple App Store deployment",
      ],
      technologies: [
        "Flutter", "Dart", "REST APIs", "Push Notifications", "iOS", "Xcode", "App Store Connect"
      ],
      image: "data/images/project_cargo.png",
      isFeatured: true,
      isDeployed: true,
      appStoreUrl: "https://apps.apple.com/in/app/africa-cargo-shipping/id6821082604",
    ),
    Project(
      title: "Mama App – AI Parenting Assistant",
      category: "AI & HealthTech",
      role: "Flutter Developer",
      description:
          "An AI-powered mobile application designed to assist parents with infants (6–24 months), featuring real-time AI chat guidance, baby sleep tracking, and personalized advice.",
      features: [
        "AI-powered 1:1 chat interface",
        "Baby sleep tracking ('Now Asleep' & 'Now Awake' controls)",
        "Gentle weaning guidance and milestone tracking",
        "Parent and baby personalized onboarding",
        "Personalized recommendations and product suggestions",
      ],
      responsibilities: [
        "Developed custom WhatsApp-style AI chat interface",
        "Integrated RESTful backend services for AI response streams",
        "Implemented local state tracking for sleep schedules and logs",
        "Crafted smooth onboarding animation flows",
      ],
      technologies: [
        "Flutter", "Dart", "REST APIs", "AI Chat Integration", "Firebase", "GetX"
      ],
      image: "data/images/project_mama.png",
      isFeatured: false,
      isDeployed: false,
    ),
    Project(
      title: "AQI Monitoring Application",
      category: "Health & Environment",
      role: "Flutter Developer",
      description:
          "A real-time Air Quality Index (AQI) monitoring mobile app allowing users to inspect city air quality, receive safety alerts, and visualize pollution metrics.",
      features: [
        "Real-time AQI information and weather metrics",
        "City search with fast autocomplete",
        "Google Authentication integration",
        "Firebase Firestore database synchronization",
        "REST API integration with environmental data feeds",
      ],
      responsibilities: [
        "Designed and implemented clean AQI display dashboards",
        "Integrated Firebase Authentication for secure sign-in",
        "Connected live REST APIs to fetch real-time AQI metrics",
        "Optimized network calls and data caching",
      ],
      technologies: [
        "Flutter", "Firebase Authentication", "Firebase Database", "REST API Integration", "Dart"
      ],
      image: "data/images/project_aqi.png",
      isFeatured: false,
      isDeployed: false,
    ),
  ];

  // Education Background
  static const List<Education> education = [
    Education(
      degree: "B.Tech – Information Technology",
      institution: "Dr. A.P.J. Abdul Kalam University, Indore",
      period: "2022 – Pursuing",
    ),
    Education(
      degree: "12th Senior Secondary",
      institution: "Government School Talod",
      period: "2021 – 2022",
    ),
    Education(
      degree: "10th High School",
      institution: "Government School Talod",
      period: "2019 – 2020",
    ),
  ];

  static const List<String> softSkills = [
    "Clean Architecture & Code Standards",
    "Effective Technical Communication",
    "Quick Learner & Adaptable",
    "Problem Solving Under Tight Deadlines",
    "Agile Team Collaboration",
  ];
}
