import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ComplaintDetailsScreen extends StatelessWidget {
  final String? complaintId;
  final Map<String, dynamic>? data;

  const ComplaintDetailsScreen({
    super.key,
    this.complaintId,
    this.data,
  });

  @override
  Widget build(BuildContext context) {
    // Handle case where arguments are passed via Navigator.pushNamed
    final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    final finalData = data ?? args;

    if (finalData == null) {
      return const Scaffold(
        body: Center(child: Text('No complaint data found')),
      );
    }

    final theme = Theme.of(context);
    final String status = finalData['status'] ?? 'Pending';
    final bool isResolved = status == 'Resolved';

    // Image Handling
    Widget imageWidget;
    try {
      final String? imageUrl = finalData['imageUrl'];
      if (imageUrl != null && imageUrl.startsWith('data:image')) {
          final base64String = imageUrl.split(',').last;
          imageWidget = Image.memory(
            base64Decode(base64String),
            fit: BoxFit.cover,
            width: double.infinity,
            errorBuilder: (_, __, ___) => const Center(child: Icon(Icons.broken_image, size: 48)),
          );
      } else {
          imageWidget = Container(
            color: Colors.grey[200],
            child: const Center(child: Icon(Icons.image_not_supported, size: 48, color: Colors.grey)),
          );
      }
    } catch (e) {
      imageWidget = const Center(child: Icon(Icons.error));
    }

    // Date Formatting
    final timestamp = finalData['timestamp'] as Timestamp?;
    final dateStr = timestamp != null 
        ? DateTime.fromMillisecondsSinceEpoch(timestamp.millisecondsSinceEpoch).toString()
        : 'Unknown Date';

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
                        status.toUpperCase(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    
                    // Category & Title
                    Text(
                      finalData['category'] ?? 'Category',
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
                      content: finalData['description'] ?? 'No description provided.',
                      theme: theme,
                    ),
                    const SizedBox(height: 24),

                    // Location
                    _DetailItem(
                      icon: Icons.location_on_outlined,
                      title: 'Location',
                      content: 'Lat: ${finalData['latitude']}\nLong: ${finalData['longitude']}',
                      theme: theme,
                    ),
                    const SizedBox(height: 24),

                    // User Info
                    _DetailItem(
                      icon: Icons.person_outline,
                      title: 'Reported By',
                      content: '${finalData['userName'] ?? 'Anonymous'}\n${finalData['userEmail'] ?? ''}',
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
