import 'package:flutter/material.dart';
import '../../models/complaint.dart';

class ComplaintDetailsScreen extends StatelessWidget {
  final Complaint? complaint;

  const ComplaintDetailsScreen({
    super.key,
    this.complaint,
  });

  @override
  Widget build(BuildContext context) {
    if (complaint == null) {
      return const Scaffold(
        body: Center(child: Text('No complaint data found')),
      );
    }

    final theme = Theme.of(context);
    final c = complaint!;
    final bool isResolved = c.status == 'resolved';

    Widget imageWidget;
    if (c.imageUrl != null && c.imageUrl!.isNotEmpty) {
      imageWidget = Image.network(
        c.imageUrl!,
        fit: BoxFit.cover,
        width: double.infinity,
        errorBuilder: (_, __, ___) => const Center(
          child: Icon(Icons.broken_image, size: 48),
        ),
      );
    } else {
      imageWidget = Container(
        color: Colors.grey[200],
        child: const Center(
          child: Icon(Icons.image_not_supported, size: 48, color: Colors.grey),
        ),
      );
    }

    final dateStr = c.createdAt ?? 'Unknown Date';

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar.large(
            title: const Text('Details'),
            expandedHeight: 300,
            flexibleSpace: FlexibleSpaceBar(
              background: imageWidget,
            ),
          ),
          SliverList(
            delegate: SliverChildListDelegate([
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Status Badge
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: isResolved ? Colors.green : Colors.orange,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        c.status.toUpperCase(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Category & Title
                    Text(
                      c.category,
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Reported on $dateStr',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const Divider(height: 32),

                    // Description
                    _DetailItem(
                      icon: Icons.description_outlined,
                      title: 'Description',
                      content: c.description,
                      theme: theme,
                    ),
                    const SizedBox(height: 24),

                    // Verification Status
                    _DetailItem(
                      icon: Icons.verified_outlined,
                      title: 'Verification',
                      content: c.verificationStatus,
                      theme: theme,
                    ),
                    const SizedBox(height: 24),

                    // Location
                    _DetailItem(
                      icon: Icons.location_on_outlined,
                      title: 'Location',
                      content: 'Lat: ${c.latitude}\nLong: ${c.longitude}${c.address != null && c.address!.isNotEmpty ? '\n${c.address}' : ''}',
                      theme: theme,
                    ),
                    const SizedBox(height: 24),

                    // User Info
                    _DetailItem(
                      icon: Icons.person_outline,
                      title: 'Reported By',
                      content: '${c.userName ?? 'Anonymous'}\n${c.userEmail ?? ''}',
                      theme: theme,
                    ),
                  ],
                ),
              ),
            ]),
          ),
        ],
      ),
    );
  }
}

class _DetailItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String content;
  final ThemeData theme;

  const _DetailItem({
    required this.icon,
    required this.title,
    required this.content,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: theme.colorScheme.primary),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                content,
                style: theme.textTheme.bodyLarge,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
