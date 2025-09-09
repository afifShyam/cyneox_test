import 'package:cyneox_test/features/home/data/models/models.dart';

final dummyApps = [
  AppModel(
    name: "Pet Universe",
    description: "One Stop Pets Solutions",
    rating: 4.6,
    totalReviews: 340,
    ageRating: "4+",
    category: "Lifestyle",
    developer: "Pet Universe Sdn Bhd",
    longDescription:
        "Welcome to Pet Universe – your all-in-one solution for premium pet care services right at your fingertips. With a user-friendly design and comprehensive features, we've got everything covered to ensure your furry friend gets the best care possible.",
    previewCards: [
      PreviewCard(
        title: "Your Beloved Pet Feeling Unwell?",
        subtitle: "Speak to our vet now",
        buttonText: "Book Now",
        icon: "pets",
      ),
      PreviewCard(title: "Could Your Pet Use", subtitle: "Check our latest"),
    ],
    startGradient: 0xFFF26464,
    endGradient: 0xFF7D214F,
    appStoreUrl: "https://apps.apple.com/us/app/pet-universe/id6480290561",
    playStoreUrl:
        "https://play.google.com/store/apps/details?id=com.petUniverse.pu_superapp.pusuperappProduction",

    // New
    size: "42MB",
    iconPath: "assets/images/pet_universe.png",
  ),
  AppModel(
    name: "Citimap",
    description: "Smart Travel Maps",
    rating: 4.8,
    totalReviews: 239500,
    ageRating: "4+",
    category: "Travel",
    developer: "Citymapper Limited",
    longDescription:
        "Instantly compare your travel options in real-time across all transport modes globally. Enjoy live departures, turn-by-turn navigation, transit alerts, and explore your city like never before.",
    previewCards: [
      PreviewCard(
        title: "Live Departures",
        subtitle: "Never miss your next ride",
      ),
      PreviewCard(title: "Trip Planner", subtitle: "Smart multi-modal routes"),
    ],
    startGradient: 0xFF3195D8,
    endGradient: 0xFF2E498A,
    appStoreUrl:
        "https://apps.apple.com/us/app/citymapper-your-transport-app/id469463298",
    playStoreUrl:
        "https://play.google.com/store/apps/details?id=com.citymapper.app.release",

    // New
    size: "28MB",
    iconPath: "assets/images/citimap.png",
  ),
  AppModel(
    name: "Opera Browser",
    description: "Fast, Private & AI-powered Web",
    rating: 4.7,
    totalReviews: 207100,
    ageRating: "17+",
    category: "Utilities",
    developer: "Opera Norway AS",
    longDescription:
        "Fast, safe and private, Opera Browser is a beautifully designed web browser with built-in VPN, AI assistant, ad blocker, and immersive features for modern browsing.",
    previewCards: [
      PreviewCard(title: "Built-in VPN", subtitle: "Browse privately, anytime"),
      PreviewCard(title: "AI Assistant", subtitle: "Smarter, faster searches"),
    ],
    startGradient: 0xFF39AB87,
    endGradient: 0xFF236751,
    appStoreUrl:
        "https://apps.apple.com/us/app/opera-ai-browser-with-vpn/id1411869974",
    playStoreUrl:
        "https://play.google.com/store/apps/details?id=com.opera.browser",

    // New
    size: "9.8MB",
    iconPath: "assets/images/opera_mini.png",
  ),
  AppModel(
    name: "Cloudify ERP",
    description: "Smart Cloud Storage",
    rating: 4.5,
    totalReviews: 2100,
    ageRating: "3+",
    category: "Productivity",
    developer: "Cloudify Tech",
    longDescription:
        "Sync and secure your files with Cloudify. Share easily, back up automatically, and collaborate in real time across devices.",
    previewCards: [
      PreviewCard(
        title: "Auto Backup",
        subtitle: "Protect your files instantly",
      ),
      PreviewCard(
        title: "Collaboration Tools",
        subtitle: "Work together in real-time",
      ),
    ],
    startGradient: 0xFFF26464,
    endGradient: 0xFF7D214F,
    appStoreUrl: null,
    playStoreUrl: null,

    // New
    size: "35MB",
    iconPath: "assets/images/cloudify.png",
  ),
  AppModel(
    name: "FitTrack",
    description: "Personal Health Tracker",
    rating: 4.8,
    totalReviews: 5400,
    ageRating: "4+",
    category: "Health & Fitness",
    developer: "FitTrack Devs",
    longDescription:
        "Track workouts, monitor your sleep, and analyze health stats with AI-driven insights. FitTrack makes staying healthy simple and fun.",
    previewCards: [
      PreviewCard(
        title: "AI Health Coach",
        subtitle: "Personalized plans just for you",
        buttonText: "Start Free Trial",
      ),
      PreviewCard(
        title: "Workout Tracker",
        subtitle: "Log your daily activities with ease",
      ),
    ],
    startGradient: 0xFF3195D8,
    endGradient: 0xFF2E498A,
    appStoreUrl: null,
    playStoreUrl: null,

    // New
    size: "52MB",
    iconPath: "assets/images/fit_track.png",
  ),
];
