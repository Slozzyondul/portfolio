import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:portfolio/providers/theme_provider.dart';
import 'package:portfolio/methods/contact_info.dart';
import 'package:portfolio/methods/service_card.dart';
import 'package:url_launcher/url_launcher.dart';

class AboutScreen extends StatefulWidget {
  const AboutScreen({super.key});

  @override
  _AboutScreenState createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();

    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut),
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _slideController, curve: Curves.easeOut));

    _startAnimations();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    super.dispose();
  }

  void _startAnimations() async {
    _fadeController.forward();
    await Future.delayed(const Duration(milliseconds: 300));
    _slideController.forward();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final themeProvider = Provider.of<ThemeProvider>(context);
    final screenWidth = MediaQuery.of(context).size.width;

    return SelectionArea(
      child: Scaffold(
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: themeProvider.isDarkMode
                  ? [
                      const Color(0xFF0A0A0A),
                      const Color(0xFF1E1B4B),
                      const Color(0xFF312E81),
                      const Color(0xFF0A0A0A),
                    ]
                  : [
                      const Color(0xFFFAFAFA),
                      const Color(0xFFE5E7EB),
                      const Color(0xFFD1D5DB),
                      const Color(0xFFFAFAFA),
                    ],
              stops: const [0.0, 0.3, 0.7, 1.0],
            ),
          ),
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: SlideTransition(
              position: _slideAnimation,
              child: Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: screenWidth > 1400 ? 1400 : double.infinity,
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: screenWidth < 768 ? 16 : 40,
                      vertical: 24,
                    ),
                    child: screenWidth < 768
                        ? SingleChildScrollView(
                            child: _buildMobileLayout(theme),
                          )
                        : _buildDesktopLayout(theme),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMobileLayout(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Profile Section
        _buildMobileProfileSection(theme),
        const SizedBox(height: 24),

        // Main Content
        _buildMainContent(theme),
      ],
    );
  }

  Widget _buildDesktopLayout(ThemeData theme) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Profile Section
        Expanded(
          flex: 1,
          child: _buildProfileSection(theme),
        ),
        const SizedBox(width: 48),

        // Main Content
        Expanded(
          flex: 2,
          child: SingleChildScrollView(
            child: _buildMainContent(theme),
          ),
        ),
      ],
    );
  }

  Widget _buildProfileSection(ThemeData theme) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: themeProvider.isDarkMode
              ? [
                  theme.colorScheme.surface.withOpacity(0.9),
                  theme.colorScheme.surface.withOpacity(0.85),
                ]
              : [
                  theme.colorScheme.surface.withOpacity(0.95),
                  theme.colorScheme.surface.withOpacity(0.9),
                ],
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: theme.colorScheme.primary.withOpacity(0.3),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: themeProvider.isDarkMode
                ? Colors.black.withOpacity(0.4)
                : Colors.black.withOpacity(0.1),
            blurRadius: 30,
            offset: const Offset(0, 20),
            spreadRadius: 4,
          ),
        ],
      ),
      child: SingleChildScrollView(
        child: Column(
          children: [
            // Profile Image
            Container(
              width: 140,
              height: 140,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: theme.colorScheme.primary.withOpacity(0.4),
                  width: 4,
                ),
                boxShadow: [
                  BoxShadow(
                    color: theme.colorScheme.primary.withOpacity(0.4),
                    blurRadius: 24,
                    spreadRadius: 6,
                  ),
                ],
              ),
              child: ClipOval(
                child: Image.asset(
                  'assets/images/solo.png',
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      decoration: BoxDecoration(
                        color: theme.colorScheme.primary.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.person,
                        color: theme.colorScheme.primary,
                        size: 60,
                      ),
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Name and Title
            Text(
              'Solomon Ondula Omusinde',
              style: theme.textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
                fontSize: 24,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            Text(
              'Software Architect',
              style: theme.textTheme.titleLarge?.copyWith(
                color: theme.colorScheme.secondary,
                letterSpacing: 2,
                fontSize: 18,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 28),

            // Contact Information
            ContactInfo(
              icon: Icons.email,
              text: 'solomonondula@gmail.com',
              onTap: () => _launchEmail('solomonondula@gmail.com'),
            ),
            const SizedBox(height: 12),
            ContactInfo(
              icon: Icons.phone,
              text: '+254 792352745',
              onTap: () => _launchPhone('+254792352745'),
            ),
            const SizedBox(height: 12),
            ContactInfo(
              icon: Icons.location_on,
              text: 'Nairobi, Kenya',
            ),
            const SizedBox(height: 20),
            ContactInfo(
              icon: Icons.link,
              text: "LinkedIn Profile",
              onTap: () => _launchURL(
                  'https://www.linkedin.com/in/solomon-ondula-4993471a7/'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMobileProfileSection(ThemeData theme) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: themeProvider.isDarkMode
              ? [
                  theme.colorScheme.surface.withOpacity(0.9),
                  theme.colorScheme.surface.withOpacity(0.85),
                ]
              : [
                  theme.colorScheme.surface.withOpacity(0.95),
                  theme.colorScheme.surface.withOpacity(0.9),
                ],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: theme.colorScheme.primary.withOpacity(0.3),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: themeProvider.isDarkMode
                ? Colors.black.withOpacity(0.3)
                : Colors.black.withOpacity(0.1),
            blurRadius: 25,
            offset: const Offset(0, 15),
            spreadRadius: 2,
          ),
        ],
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Profile Image
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: theme.colorScheme.primary.withOpacity(0.3),
                  width: 3,
                ),
                boxShadow: [
                  BoxShadow(
                    color: theme.colorScheme.primary.withOpacity(0.3),
                    blurRadius: 20,
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: ClipOval(
                child: Image.asset(
                  'assets/images/solo.png',
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      decoration: BoxDecoration(
                        color: theme.colorScheme.primary.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.person,
                        color: theme.colorScheme.primary,
                        size: 60,
                      ),
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Name and Title
            Text(
              'Solomon Ondula Omusinde',
              style: theme.textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
                fontSize: 22,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'Software Architect',
              style: theme.textTheme.titleLarge?.copyWith(
                color: theme.colorScheme.secondary,
                letterSpacing: 1.5,
                fontSize: 16,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),

            // Contact Information
            ContactInfo(
              icon: Icons.email,
              text: 'solomonondula@gmail.com',
              onTap: () => _launchEmail('solomonondula@gmail.com'),
            ),
            const SizedBox(height: 10),
            ContactInfo(
              icon: Icons.phone,
              text: '+254 792352745',
              onTap: () => _launchPhone('+254792352745'),
            ),
            const SizedBox(height: 10),
            ContactInfo(
              icon: Icons.location_on,
              text: 'Nairobi, Kenya',
            ),
            const SizedBox(height: 16),
            ContactInfo(
              icon: Icons.link,
              text: "LinkedIn Profile",
              onTap: () => _launchURL(
                  'https://www.linkedin.com/in/solomon-ondula-4993471a7/'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMainContent(ThemeData theme) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // About Me Section
        Text(
          'About Me',
          style: theme.textTheme.displaySmall?.copyWith(
            fontWeight: FontWeight.bold,
            fontSize: 28,
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: themeProvider.isDarkMode
                  ? [
                      theme.colorScheme.surface.withOpacity(0.6),
                      theme.colorScheme.surface.withOpacity(0.5),
                    ]
                  : [
                      theme.colorScheme.surface.withOpacity(0.7),
                      theme.colorScheme.surface.withOpacity(0.6),
                    ],
            ),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: theme.colorScheme.primary.withOpacity(0.2),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: themeProvider.isDarkMode
                    ? Colors.black.withOpacity(0.2)
                    : Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Text(
            'Strategic Software Architect dedicated to engineering robust, scalable, and high-performance cross-platform solutions. I specialize in system design, defining technical architecture, and leading the development of complex mobile and web ecosystems using state-of-the-art technologies and industry-standard patterns.',
            style: theme.textTheme.bodyLarge?.copyWith(
              height: 1.7,
              fontSize: 17,
            ),
          ),
        ),
        const SizedBox(height: 40),

        // Services Section
        Text(
          "What I'm Doing",
          style: theme.textTheme.displaySmall?.copyWith(
            fontSize: 28,
          ),
        ),
        const SizedBox(height: 24),
        Wrap(
          spacing: 20,
          runSpacing: 20,
          children: [
            ServiceCard(
              title: 'Mobile Architecture',
              subtitle:
                  'High-level design and engineering of distributed mobile ecosystems using the Flutter framework.',
              icon: Icons.mobile_friendly,
            ),
            ServiceCard(
              title: 'Enterprise Web',
              subtitle:
                  'Architecting scalable, high-performance web systems and progressive web applications.',
              icon: Icons.web,
            ),
            ServiceCard(
              title: 'System Design',
              subtitle:
                  'Crafting intuitive user-centric interfaces and system workflows with architectural precision.',
              icon: Icons.design_services,
            ),
            ServiceCard(
              title: 'Distributed Backends',
              subtitle:
                  'Engineering resilient cloud-native architectures and secure APIs designed for massive scale.',
              icon: Icons.storage,
            ),
          ],
        ),
        const SizedBox(height: 32),

        // Skills Section
        Text(
          "Skills & Technologies",
          style: theme.textTheme.displaySmall?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 20),
        _buildSkillsGrid(theme),
      ],
    );
  }

  Widget _buildSkillsGrid(ThemeData theme) {
    final skills = [
      {
        'name': 'Dart',
        'image': 'assets/images/dart.png',
        'url': 'https://dart.dev'
      },
      {
        'name': 'Flutter',
        'image': 'assets/images/flutter.png',
        'url': 'https://flutter.dev/'
      },
      {
        'name': 'Python',
        'image': 'assets/images/python.jpeg',
        'url': 'https://www.python.org/'
      },
      {
        'name': 'Linux',
        'image': 'assets/images/linux.jpeg',
        'url': 'https://archlinux.org/'
      },
      {
        'name': 'SQL',
        'image': 'assets/images/sql.jpeg',
        'url': 'https://mariadb.org/'
      },
      {
        'name': 'Git',
        'image': 'assets/images/git.png',
        'url': 'https://git-scm.com/'
      },
      {
        'name': 'Postman',
        'image': 'assets/images/postman.png',
        'url': 'https://www.postman.com/'
      },
      {
        'name': 'JavaScript',
        'image': 'assets/images/javascript.png',
        'url': 'https://www.javascript.com/'
      },
      {
        'name': 'Rust',
        'image': 'assets/images/rust.png',
        'url': 'https://www.rust-lang.org/'
      },
      {'name': 'Go', 'image': 'assets/images/go.png', 'url': 'https://go.dev/'},
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        int crossAxisCount = constraints.maxWidth > 800
            ? 4
            : constraints.maxWidth > 600
                ? 3
                : 2;

        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 1,
          ),
          itemCount: skills.length,
          itemBuilder: (context, index) {
            final skill = skills[index];
            return _buildSkillCard(skill, theme);
          },
        );
      },
    );
  }

  Widget _buildSkillCard(Map<String, String> skill, ThemeData theme) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => _launchURL(skill['url']!),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: theme.colorScheme.surface.withOpacity(0.8),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: theme.colorScheme.primary.withOpacity(0.1),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: Image.asset(
                  skill['image']!,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      decoration: BoxDecoration(
                        color: theme.colorScheme.primary.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        Icons.image_not_supported,
                        color: theme.colorScheme.primary,
                        size: 32,
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 8),
              Text(
                skill['name']!,
                style: theme.textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w500,
                ),
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not launch $url')),
        );
      }
    }
  }

  void _launchEmail(String email) async {
    final Uri uri = Uri.parse('mailto:$email');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  void _launchPhone(String phone) async {
    final Uri uri = Uri.parse('tel:$phone');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }
}
