import '../models/project_model.dart';
import '../models/skill_model.dart';
import '../models/experience_model.dart';
import '../models/education_model.dart';

class PortfolioData {
  static const String name = "Nagendra Thakur";
  static const String location = "Indore, Vijay Nagar, Madhya Pradesh";
  static const String phone = "+91 8305002179";
  static const String email = "thakurankit5493@gmail.com";
  static const String title = "Flutter Developer";
  static const String summary =
      "Flutter Developer with hands-on experience in building scalable mobile applications using Flutter and Dart. Skilled in developing responsive UI, integrating REST APIs, Firebase services, and real-time features like GPS tracking and notifications. Passionate about building high-quality mobile applications and continuously improving development skills.";

  static const String resumePath = "assets/resume/resume.pdf";
  static const String profileImage = "assets/images/profile.jpeg";

  // Social Links (Empty placeholders as requested)
  static const String linkedinUrl = "";
  static const String githubUrl = "";
  static const String portfolioUrl = "";

  static const List<Experience> experiences = [
    Experience(
      title: "Flutter Developer",
      company: "Web N Soft Solutions, Indore",
      period: "Aug 2025 – Present",
      description: "Developing and maintaining mobile applications using Flutter and Dart. Implementing responsive UI and integrating backend APIs. Working on debugging, performance optimization, and feature implementation. Collaborating with backend developers and designers to deliver scalable applications.",
    ),
    Experience(
      title: "Flutter Intern",
      company: "Mxpertz Infolabs",
      period: "May 2025 – Jul 2025",
      description: "Assisted in developing Flutter-based mobile applications. Worked on UI development and API integrations. Fixed bugs and improved app performance. Learned best practices for Flutter development and project structure.",
    ),
  ];

  static const List<Skill> skills = [
    // Mobile Development
    Skill(name: "Flutter", category: "Mobile Development"),
    Skill(name: "Dart", category: "Mobile Development"),
    // State Management
    Skill(name: "BLoC", category: "State Management"),
    Skill(name: "GetX", category: "State Management"),
    Skill(name: "Provider", category: "State Management"),
    // Backend & APIs
    Skill(name: "REST APIs", category: "Backend & APIs"),
    Skill(name: "Dio", category: "Backend & APIs"),
    Skill(name: "HTTP", category: "Backend & APIs"),
    // Firebase
    Skill(name: "Firebase Authentication", category: "Firebase"),
    Skill(name: "Firebase Firestore", category: "Firebase"),
    Skill(name: "Firebase Notifications", category: "Firebase"),
    // Maps & Real-Time
    Skill(name: "Google Maps API", category: "Maps & Real-Time"),
    Skill(name: "GPS Tracking", category: "Maps & Real-Time"),
    Skill(name: "Push Notifications", category: "Maps & Real-Time"),
    // Programming
    Skill(name: "C", category: "Programming"),
    Skill(name: "C++", category: "Programming"),
    Skill(name: "Python", category: "Programming"),
  ];

  static const List<Project> projects = [
    Project(
      title: "Delivery & Pickup Driver Management App",
      category: "Logistics / Delivery",
      description: "A driver-focused logistics application for managing deliveries and pickups, assigned orders, navigation, delivery status, proof of delivery, scheduling, shift management, and real-time updates.",
      features: [
        "Driver registration",
        "Assigned orders",
        "GPS navigation",
        "Delivery status",
        "Proof of delivery",
        "Scheduling",
        "Shift management",
        "Real-time updates",
      ],
      responsibilities: [
        "Designed and developed UI",
        "Implemented complete API integration",
        "Implemented live GPS tracking using Google Maps",
        "Developed delivery status update system",
        "Implemented proof of delivery capture",
        "Integrated Firebase notifications",
      ],
      technologies: [
        "Flutter", "BLoC", "Firebase", "REST API", "Dio", "HTTP", "Google Maps API", "Push Notifications", "Stripe", "Razorpay", "Google Login", "Facebook Login", "LinkedIn Login", "AdMob", "Analytics", "Crashlytics"
      ],
      image: "assets/images/project_delivery.png",
    ),
    Project(
      title: "Mama App — AI Parenting Assistant",
      category: "AI / Parenting",
      description: "Flutter mobile application designed to support parents with babies aged 6–24 months.",
      features: [
        "1:1 AI chat interface similar to WhatsApp",
        "Baby sleep tracking",
        "Now Asleep",
        "Now Awake",
        "Automated sleep recommendations",
        "Parent and baby onboarding",
        "Emotional support messages",
        "Product recommendations",
        "Affiliate links",
      ],
      responsibilities: [
        "UI Development",
        "API Integrations",
        "AI Chat Interface Implementation",
      ],
      technologies: ["Flutter", "Dart", "REST APIs", "AI Chat Integration"],
      image: "assets/images/project_mama.png",
    ),
    Project(
      title: "AQI Monitoring Application",
      category: "Health / Environment",
      description: "A Flutter-based AQI application that allows users to check the current air quality of their city.",
      features: [
        "Google authentication",
        "Firebase database",
        "Real-time air quality data",
        "City search",
        "AQI information display",
      ],
      responsibilities: [
        "Developed UI & UX",
        "Integrated Firebase Auth & Database",
        "REST API Integration for AQI data",
      ],
      technologies: ["Flutter", "Firebase Authentication", "Firebase Database", "REST API Integration"],
      image: "assets/images/project_aqi.png",
    ),
  ];

  static const List<Education> education = [
    Education(
      degree: "B.Tech – Information Technology",
      institution: "Dr. A.P.J. Abdul Kalam University, Indore",
      period: "2022 – Pursuing",
    ),
    Education(
      degree: "12th",
      institution: "Government School Talod",
      period: "2021 – 2022",
    ),
    Education(
      degree: "10th",
      institution: "Government School Talod",
      period: "2019 – 2020",
    ),
  ];

  static const List<String> softSkills = [
    "Good Communication",
    "Quick Learner",
    "Ability to Work Independently",
    "Can Work Under Pressure",
    "Team Collaboration",
  ];
}
