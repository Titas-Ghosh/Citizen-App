import 'package:flutter/material.dart';
import '../../models/complaint.dart';
import '../../services/api_service.dart';
import '../../widgets/spring_tap_widget.dart';
import '../../widgets/staggered_enter_anim.dart';
import '../../widgets/shimmer_loading.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ApiService _apiService = ApiService();
  List<Complaint>? _resolvedComplaints;
  bool _isLoadingRecent = true;

  @override
  void initState() {
    super.initState();
    _loadRecentResolved();
  }

  Future<void> _loadRecentResolved() async {
    try {
      final all = await _apiService.getMyComplaints();
      final resolved = all.where((c) => c.status == 'resolved').take(3).toList();
      if (mounted) {
        setState(() {
          _resolvedComplaints = resolved;
          _isLoadingRecent = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _resolvedComplaints = [];
          _isLoadingRecent = false;
        });
      }
    }
  }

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
                StaggeredEnterAnim(
                  delay: 0,
                  child: Text(
                    'Welcome, Citizen',
                    style: theme.textTheme.titleLarge?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                StaggeredEnterAnim(
                  delay: 100,
                  child: _ActionCard(
                    title: 'New Complaint',
                    subtitle: 'Report a road issue',
                    icon: Icons.add_a_photo_outlined,
                    color: colorScheme.primary,
                    onTap: () {
                      Navigator.pushNamed(context, '/complaint_register');
                    },
                    textColor: colorScheme.onPrimary,
                  ),
                ),
                const SizedBox(height: 16),
                StaggeredEnterAnim(
                  delay: 200,
                  child: _ActionCard(
                    title: 'My History',
                    subtitle: 'View past reports',
                    icon: Icons.history_edu_outlined,
                    color: colorScheme.secondaryContainer,
                    onTap: () {
                       Navigator.pushNamed(context, '/complaint_list');
                    },
                    textColor: colorScheme.onSecondaryContainer,
                  ),
                ),
                const SizedBox(height: 16),
                StaggeredEnterAnim(
                  delay: 300,
                  child: _ActionCard(
                    title: 'Map View',
                    subtitle: 'Visualise reports',
                    icon: Icons.map_outlined,
                    color: Colors.teal.shade100,
                    onTap: () {
                       Navigator.pushNamed(context, '/map');
                    },
                    textColor: Colors.teal.shade900,
                  ),
                ),
                const SizedBox(height: 32),
                StaggeredEnterAnim(
                  delay: 400,
                  child: Text(
                    'Recent Resolved Issues',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                _buildRecentResolved(theme, colorScheme),
                const SizedBox(height: 32),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecentResolved(ThemeData theme, ColorScheme colorScheme) {
    if (_isLoadingRecent) {
      return const Column(
        children: [
          StaggeredEnterAnim(delay: 500, child: _RecentItemPlaceholder()),
          SizedBox(height: 12),
          StaggeredEnterAnim(delay: 600, child: _RecentItemPlaceholder()),
        ],
      );
    }

    if (_resolvedComplaints == null || _resolvedComplaints!.isEmpty) {
      return StaggeredEnterAnim(
        delay: 500,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 24.0),
            child: Text(
              'No resolved issues yet.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        ),
      );
    }

    return Column(
      children: _resolvedComplaints!.asMap().entries.map((entry) {
        final index = entry.key;
        final complaint = entry.value;
        final dateStr = complaint.createdAt?.split('T').first ?? 'Recently';

        return StaggeredEnterAnim(
          delay: 500 + (index * 100),
          child: Padding(
            padding: const EdgeInsets.only(bottom: 12.0),
            child: SpringTapWidget(
              onTap: () {
                Navigator.pushNamed(context, '/complaint_list');
              },
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: Colors.green.withValues(alpha: 0.2)),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.green.withValues(alpha: 0.1),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.check_circle_rounded, size: 24, color: Colors.green),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            complaint.category,
                            style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Resolved on $dateStr',
                            style: theme.textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      }).toList(),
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
    return SpringTapWidget(
      onTap: onTap,
      child: Card(
        elevation: 0,
        color: color,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32)),
        clipBehavior: Clip.antiAlias,
        child: Padding(
          padding: const EdgeInsets.all(28.0),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Hero(
                      tag: '${title}_icon',
                      child: Material(
                        type: MaterialType.transparency,
                        child: Icon(icon, size: 40, color: textColor),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      title,
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            color: textColor,
                            fontWeight: FontWeight.bold,
                            letterSpacing: -0.5,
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
              Icon(Icons.arrow_forward_rounded, color: textColor.withValues(alpha: 0.6), size: 32),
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
    return ShimmerLoading(
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
          borderRadius: BorderRadius.circular(24),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.access_time_rounded, size: 24),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 140,
                    height: 14,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    width: 90,
                    height: 10,
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
