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
    title: "Tree Blazz Commerce App",
    description: "Role-based e-commerce ecosystem with customer, seller, delivery company, and driver workflows powered by Firebase.",
    problemStatement: "Tree Blazz needed more than a storefront. The business required a connected commerce platform that could support secure payments, real-time order processing, inventory visibility, and delivery coordination across multiple user roles.",
    roleAndLeadership: "Led Flutter development for the commerce ecosystem, shaped the data model for multi-role workflows, and translated complex business requirements into a scalable mobile product. Worked across planning, implementation, and release readiness while balancing technical quality with delivery speed.",
    imageUrl: "assets/images/tree_blazz.png",
    techStack: ["Flutter", "Dart", "Firebase", "Firestore", "FCM", "Aeropay", "GetX", "Go Router"],
    keyFeatures: [
      "Four role-specific app experiences for the commerce lifecycle",
      "Secure payment integration with Aeropay",
      "Real-time order processing and status updates",
      "Inventory management and seller-side operations",
      "Delivery assignment and live driver tracking"
    ],
    challengesAndSolutions: "The hardest part was handling interconnected user journeys and order states without making the app brittle. I structured role-based flows carefully, designed data models around the order lifecycle, and used Firebase services to support real-time updates and operational reliability.",
    measurableImpact: "Delivered a production-ready multi-role commerce platform from scratch and enabled payment, tracking, and fulfillment workflows to operate within one connected mobile ecosystem.",
    keyLearnings: "Multi-role products succeed when domain modeling, navigation, and backend rules are designed together rather than as isolated features.",
  ),
  ProjectModel(
    id: "2",
    title: "Hooha Social Networking App",
    description: "Social app with swipe matching, real-time chat, audio/video calling, and premium in-app purchase flows.",
    problemStatement: "Hooha needed to deliver a high-engagement social experience with live user interactions, stable communication features, and monetization through premium capabilities.",
    roleAndLeadership: "Built key Flutter modules for social discovery and engagement, integrated real-time communication features, and supported reliable Android and iOS delivery for a product that depended on responsiveness and user trust.",
    imageUrl: "assets/images/hooha.png",
    techStack: ["Flutter", "Dart", "Firebase", "Agora SDK", "In-App Purchases", "Real-Time Chat"],
    keyFeatures: [
      "Swipe-based profile matching",
      "Real-time chat",
      "Audio and video calling via Agora SDK",
      "Premium feature unlocks with in-app purchases",
      "Cross-platform deployment for Android and iOS"
    ],
    challengesAndSolutions: "Real-time communication and monetization create a lot of edge cases around state, lifecycle, and user experience. I helped integrate Agora for calling, handled premium purchase flows, and kept the user journey smooth across interactive features.",
    measurableImpact: "Delivered a feature-rich social product with real-time engagement loops and premium monetization, then deployed and maintained it on both Play Store and App Store.",
    keyLearnings: "For real-time social apps, reliability and UX quality matter just as much as feature breadth because small friction points quickly hurt engagement.",
  ),
  ProjectModel(
    id: "3",
    title: "Gasta Multi-Service Platform",
    description: "Dual-role marketplace connecting service providers and customers through request matching and real-time updates.",
    problemStatement: "The platform needed to simplify how users raise service requests, connect with providers, and track outcomes while also giving providers a clearer way to manage incoming opportunities.",
    roleAndLeadership: "Developed the core Flutter experience for both provider and customer journeys, contributed to architecture decisions, and ensured the product remained usable across multiple personas and request flows.",
    imageUrl: "assets/images/hooha.png",
    techStack: ["Flutter", "Dart", "Firebase", "Deep Linking", "Push Notifications", "Real-Time Updates"],
    keyFeatures: [
      "Dual-role provider and customer flows",
      "Request and contact matching",
      "Real-time status tracking",
      "Universal deep linking",
      "Firebase-backed backend workflows"
    ],
    challengesAndSolutions: "Supporting two sides of a marketplace required clear role boundaries, intuitive navigation, and reliable transitions from external links into meaningful in-app actions. I implemented deep linking and structured the flows so both users and providers could complete tasks with less friction.",
    measurableImpact: "Delivered a production-ready service platform with real-time coordination and role-based usability that supported growth-ready mobile journeys.",
    keyLearnings: "Marketplace apps need balanced product thinking. A smooth experience for only one side of the platform is never enough.",
  ),
  ProjectModel(
    id: "4",
    title: "Mostly Events Recruitment Platform",
    description: "Event-industry hiring platform with talent profiles, job workflows, and real-time recruiter-applicant chat.",
    problemStatement: "The event industry needed a specialized recruitment product where candidates could showcase more than a basic resume and recruiters could discover, evaluate, and contact talent within one focused platform.",
    roleAndLeadership: "Led full Flutter development for the platform, owned delivery of core hiring workflows, and helped shape the product into a domain-specific recruitment experience rather than a generic job board.",
    imageUrl: "assets/images/mostly_events.png",
    techStack: ["Flutter", "Dart", "Firebase", "Firestore", "Real-Time Chat"],
    keyFeatures: [
      "Job postings for freelance, full-time, and internship roles",
      "Portfolio-rich talent profiles with bio, skills, and experience",
      "Real-time recruiter-applicant chat",
      "Domain-specific recruitment workflows for the event industry"
    ],
    challengesAndSolutions: "The product needed to create value for both recruiters and candidates. I helped design richer profile structures and communication flows so hiring conversations could move faster inside the app instead of depending on external channels.",
    measurableImpact: "Delivered a niche recruitment platform that improved talent discovery and recruiter-candidate communication through portfolio-first profiles and real-time chat.",
    keyLearnings: "Products stand out when they reflect the real workflow of a target industry instead of copying generic marketplace patterns.",
  )
];
