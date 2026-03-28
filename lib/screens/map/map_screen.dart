import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../models/complaint.dart';
import '../../services/api_service.dart';
import '../../widgets/spring_tap_widget.dart';
import '../../widgets/staggered_enter_anim.dart';
import '../complaint/complaint_details_screen.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final LatLng _initialCenter = const LatLng(20.5937, 78.9629);
  final ApiService _apiService = ApiService();

  List<Complaint>? _complaints;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadComplaints();
  }

  Future<void> _loadComplaints() async {
    try {
      final complaints = await _apiService.getMyComplaints();
      if (mounted) {
        setState(() {
          _complaints = complaints;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    final theme = Theme.of(context);

    if (user == null) {
      return const Scaffold(
        body: Center(child: Text('Please log in')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const Hero(
              tag: 'Map View_icon',
              child: Material(
                type: MaterialType.transparency,
                child: Icon(Icons.map_outlined),
              ),
            ),
            const SizedBox(width: 12),
            const Text('Complaint Map'),
          ],
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _buildMap(theme),
    );
  }

  Widget _buildMap(ThemeData theme) {
    final markers = (_complaints ?? []).where((c) {
      return c.latitude != 0 && c.longitude != 0;
    }).toList().asMap().entries.map((entry) {
      final index = entry.key;
      final complaint = entry.value;

      return Marker(
        point: LatLng(complaint.latitude, complaint.longitude),
        width: 80,
        height: 80,
        child: StaggeredEnterAnim(
          delay: (index * 100).clamp(0, 1000),
          child: SpringTapWidget(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ComplaintDetailsScreen(
                    complaint: complaint,
                  ),
                ),
              );
            },
            child: Column(
              children: [
                Icon(
                  Icons.location_on,
                  color: theme.colorScheme.error,
                  size: 40,
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surface,
                    borderRadius: BorderRadius.circular(8),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.1),
                        blurRadius: 4,
                      ),
                    ],
                  ),
                  child: Text(
                    complaint.category,
                    style: theme.textTheme.labelSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }).toList();

    return FlutterMap(
      options: MapOptions(
        initialCenter: markers.isNotEmpty
            ? markers.first.point
            : _initialCenter,
        initialZoom: 5.0,
      ),
      children: [
        TileLayer(
          urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
          userAgentPackageName: 'com.example.citizen_app',
        ),
        MarkerLayer(markers: markers),
      ],
    );
  }
}
