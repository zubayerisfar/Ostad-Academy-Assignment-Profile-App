import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Profile App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 81, 50, 236),
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: const Color.fromARGB(255, 99, 61, 187),
          elevation: 2,
          centerTitle: true,
          toolbarHeight: 50,
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      darkTheme: ThemeData.dark().copyWith(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 81, 50, 236),
          brightness: Brightness.dark,
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: const Color.fromARGB(255, 99, 61, 187),
          elevation: 2,
          centerTitle: true,
          toolbarHeight: 50,
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      home: Scaffold(
        appBar: AppBar(title: const Text('My Profile')),
        body: SingleChildScrollView(
          child: Column(
            children: [
              Center(
                child: Container(
                  margin: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.deepPurple, width: 3),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        spreadRadius: 2,
                        blurRadius: 6,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: CircleAvatar(
                    radius: 60,
                    backgroundImage: NetworkImage(
                      'https://avatars.githubusercontent.com/u/76766519?v=4',
                    ),
                  ),
                ),
              ),
              Text(
                'Zubayer Ishfar Zeem',
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),
              Text(
                'Flutter Beginner & Future App Developer',
                style: TextStyle(
                  fontSize: 14,
                  color: const Color.fromARGB(255, 133, 58, 230),
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 20),
              SizedBox(
                width: 280,
                child: Column(
                  children: [
                    Center(
                      child: Text(
                        'I love building mobile apps with Flutter.',
                        style: TextStyle(fontSize: 14),
                      ),
                    ),
                    Center(
                      child: Text(
                        "Learning new things every day and enjoying the journey! 🚀",
                        style: TextStyle(fontSize: 14),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              InfoTile(
                icon: FontAwesomeIcons.locationDot,
                title: 'Location',
                subtitle: 'Chittagong, Bangladesh',
                backgroundColor: const Color.fromARGB(255, 241, 235, 251),
                iconBackgroundColor: const Color.fromARGB(255, 97, 61, 182),
              ),
              InfoTile(
                icon: FontAwesomeIcons.graduationCap,
                title: 'Education',
                subtitle:
                    'BSc in CSE, Patuakhali Science and Technology University',
                backgroundColor: const Color.fromARGB(255, 236, 244, 238),
                iconBackgroundColor: const Color.fromARGB(255, 71, 155, 42),
              ),
              InfoTile(
                icon: FontAwesomeIcons.code,
                title: 'Skills',
                subtitle:
                    'Flutter, Dart, Python, Data Science, Machine Learnin, Git',
                backgroundColor: const Color.fromARGB(255, 231, 238, 252),
                iconBackgroundColor: const Color.fromARGB(255, 24, 83, 199),
              ),
              SizedBox(height: 10),
              Text(
                "Connect With Me",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  SocialButton(
                    icon: FontAwesomeIcons.facebook,
                    color: Colors.blueAccent,
                  ),
                  SocialButton(
                    icon: FontAwesomeIcons.github,
                    color: const Color.fromARGB(255, 13, 12, 12),
                  ),
                  SocialButton(
                    icon: FontAwesomeIcons.envelope,
                    color: const Color.fromARGB(255, 244, 3, 3),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class InfoTile extends StatelessWidget {
  final FaIconData icon; // FontAwesome icon data type
  final String title;
  final String subtitle;
  final Color backgroundColor;
  final Color iconBackgroundColor;

  const InfoTile({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.backgroundColor,
    required this.iconBackgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15), // Use grey instead of black
            blurRadius: 2,
            spreadRadius: 0,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            height: 50,
            width: 50,
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: iconBackgroundColor,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Center(child: FaIcon(icon, size: 30, color: Colors.white)),
          ),
          const SizedBox(width: 10),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color:
                        iconBackgroundColor, // Use the same color as the icon background for the title
                  ),
                ),
                Text(
                  subtitle,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Theme.of(context).brightness == Brightness.light
                        ? Colors.black
                        : Colors
                              .black, // Use the same color as the icon background for the title
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class SocialButton extends StatelessWidget {
  final FaIconData icon;
  final Color color;
  final VoidCallback? onPressed;

  const SocialButton({
    super.key,
    required this.icon,
    required this.color,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          margin: const EdgeInsets.all(8),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          child: FaIcon(icon, color: Colors.white, size: 30),
        ),
        Text(
          icon == FontAwesomeIcons.facebook
              ? 'Facebook'
              : icon == FontAwesomeIcons.github
              ? 'GitHub'
              : 'Email',
          style: const TextStyle(fontSize: 12),
        ),
      ],
    );
  }
}
