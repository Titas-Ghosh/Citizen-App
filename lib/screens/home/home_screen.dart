import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: CustomScrollView(
        slivers: [
          SliverAppBar.large(
            title: Text(
              'Dashboard',
              style: theme.textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: colorScheme.onSurface,
              ),
            ),
            centerTitle: false,
            backgroundColor: colorScheme.surface,
            scrolledUnderElevation: 0,
            actions: [
              IconButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/profile');
                },
                icon: const Icon(Icons.account_circle_outlined),
                iconSize: 32,
              ),
              const SizedBox(width: 16),
            ],
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                Text(
                  'Welcome, Citizen',
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 24),
                // Primary Action Card: Register Complaint
                _ActionCard(
                  title: 'New Complaint',
                  subtitle: 'Report a road issue',
                  icon: Icons.add_a_photo_outlined,
                  color: colorScheme.primary,
                  onTap: () {
                    Navigator.pushNamed(context, '/complaint_register');
                  },
                  textColor: colorScheme.onPrimary,
                ),
                const SizedBox(height: 16),
                // Secondary Action Card: History
                _ActionCard(
                  title: 'My History',
                  subtitle: 'View past reports',
                  icon: Icons.history_edu_outlined,
                  color: colorScheme.secondaryContainer,
                  onTap: () {
                     // Navigate to History logic
                     Navigator.pushNamed(context, '/complaint_list');
                  },
                  textColor: colorScheme.onSecondaryContainer,
                ),
                const SizedBox(height: 16),
                // Map Action Card
                _ActionCard(
                  title: 'Map View',
                  subtitle: 'Visualise reports',
                  icon: Icons.map_outlined,
                  color: Colors.teal.shade100,
                  onTap: () {
                     Navigator.pushNamed(context, '/map');
                  },
                  textColor: Colors.teal.shade900,
                ),
                const SizedBox(height: 32),
                Text(
                  'Recent Updates',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                // Placeholder for recent items
                const _RecentItemPlaceholder(),
                const SizedBox(height: 12),
                const _RecentItemPlaceholder(),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final Color textColor;
  final VoidCallback onTap;

  const _ActionCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.textColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: color,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(icon, size: 40, color: textColor),
                    const SizedBox(height: 16),
                    Text(
                      title,
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            color: textColor,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: textColor.withValues(alpha: 0.8),
                          ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.arrow_forward, color: textColor.withValues(alpha: 0.6)),
            ],
          ),
        ),
      ),
    );
  }
}

class _RecentItemPlaceholder extends StatelessWidget {
  const _RecentItemPlaceholder();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.access_time, size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(width: 120, height: 12, color: Colors.grey[300]),
                const SizedBox(height: 8),
                Container(width: 80, height: 10, color: Colors.grey[200]),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
