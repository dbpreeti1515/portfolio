class ProjectModel {
  final String id;
  final String title;
  final String description; // Brief summary
  final String problemStatement;
  final String roleAndLeadership;
  final String imageUrl;
  final List<String> techStack;
  final List<String> keyFeatures;
  final String challengesAndSolutions;
  final String measurableImpact;
  final String keyLearnings;
  final String? githubUrl;
  final String? liveUrl;

  ProjectModel({
    required this.id,
    required this.title,
    required this.description,
    required this.problemStatement,
    required this.roleAndLeadership,
    required this.imageUrl,
    required this.techStack,
    required this.keyFeatures,
    required this.challengesAndSolutions,
    required this.measurableImpact,
    required this.keyLearnings,
    this.githubUrl,
    this.liveUrl,
  });

  factory ProjectModel.fromJson(Map<String, dynamic> json) {
    return ProjectModel(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      problemStatement: json['problemStatement'] as String? ?? '',
      roleAndLeadership: json['roleAndLeadership'] as String? ?? '',
      imageUrl: json['imageUrl'] as String,
      techStack: List<String>.from(json['techStack'] as List),
      keyFeatures: List<String>.from(json['keyFeatures'] as List? ?? []),
      challengesAndSolutions: json['challengesAndSolutions'] as String? ?? '',
      measurableImpact: json['measurableImpact'] as String? ?? '',
      keyLearnings: json['keyLearnings'] as String? ?? '',
      githubUrl: json['githubUrl'] as String?,
      liveUrl: json['liveUrl'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'problemStatement': problemStatement,
      'roleAndLeadership': roleAndLeadership,
      'imageUrl': imageUrl,
      'techStack': techStack,
      'keyFeatures': keyFeatures,
      'challengesAndSolutions': challengesAndSolutions,
      'measurableImpact': measurableImpact,
      'keyLearnings': keyLearnings,
      'githubUrl': githubUrl,
      'liveUrl': liveUrl,
    };
  }
}

// Sample Dummy Data with Evidence-Based Impact (Case Study Format)
final List<ProjectModel> dummyProjects = [
  ProjectModel(
    id: "1",
    title: "Enterprise Employee Management App",
    description: "Streamlined attendance, task tracking, and internal workflows for distributed teams.",
    problemStatement: "A growing organization needed a mobile app to streamline attendance, task tracking, announcements, and internal workflows for distributed teams.",
    roleAndLeadership: "Led Flutter development, defined feature architecture, coordinated with backend and QA teams, and guided junior developers on reusable widget patterns and code quality.",
    imageUrl: "assets/images/tree_blazz.png",
    techStack: ["Flutter", "Dart", "REST APIs", "Firebase", "Bloc", "Clean Architecture", "Hive", "Crashlytics"],
    keyFeatures: [
      "Secure login and role-based access",
      "Attendance and leave workflows",
      "Task dashboard and notifications",
      "Offline-friendly local data caching",
      "Analytics and crash reporting"
    ],
    challengesAndSolutions: "Refactored feature modules into layered architecture and introduced Bloc to simplify state handling across complex user flows, reducing regression risk during releases.",
    measurableImpact: "Improved feature delivery speed, reduced production issues, and enabled smoother onboarding for new developers through modular code organization.",
    keyLearnings: "Clean Architecture and documented state flow make large Flutter apps easier to scale and maintain across teams.",
  ),
  ProjectModel(
    id: "2",
    title: "E-commerce Mobile App",
    description: "Optimized user journeys to increase checkout completion and lower drop-offs.",
    problemStatement: "Users were dropping off during browsing and checkout due to friction in navigation, cart flow, and performance.",
    roleAndLeadership: "Owned Flutter implementation for customer-facing journeys, collaborated with design on UX improvements, and supported release planning across multiple app iterations.",
    imageUrl: "assets/images/gasta.png",
    techStack: ["Flutter", "Dart", "Firebase", "REST APIs", "Provider/Bloc", "Payment Gateway", "Analytics"],
    keyFeatures: [
      "Product catalog and smart search",
      "Cart, wishlist, and checkout",
      "Secure payment integration",
      "Push notifications and offers",
      "Order tracking"
    ],
    challengesAndSolutions: "Optimized UI rendering, improved state updates in cart/checkout flow, and streamlined API handling for better responsiveness.",
    measurableImpact: "Increased checkout completion, improved user experience, and strengthened app reliability across production releases.",
    keyLearnings: "Small UX and performance improvements in commerce flows have direct business impact.",
  ),
  ProjectModel(
    id: "3",
    title: "Real-Time Service Booking App",
    description: "Enabled users to discover, book, and manage on-demand services in real time.",
    problemStatement: "Customers needed a faster way to discover, book, and manage on-demand services in real time.",
    roleAndLeadership: "Built core Flutter modules, contributed to architecture decisions, and ensured cross-functional alignment between product requirements and technical delivery.",
    imageUrl: "assets/images/hooha.png",
    techStack: ["Flutter", "Dart", "Firebase", "Firestore", "Push Notifications", "Google Maps", "Riverpod/Bloc"],
    keyFeatures: [
      "Live booking and status updates",
      "Geo-location and map integration",
      "Provider/customer workflow support",
      "Notifications and booking history",
      "Real-time backend sync"
    ],
    challengesAndSolutions: "Managed asynchronous state and real-time updates by introducing predictable state management and structured data handling.",
    measurableImpact: "Improved booking experience, reduced manual coordination, and enabled scalable real-time user interactions.",
    keyLearnings: "Real-time apps require disciplined state management, clear error handling, and thoughtful UX for trust and responsiveness.",
  )
];
