import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:delivery_boy_flutter/core/constants/app_colors.dart';
import 'package:delivery_boy_flutter/core/data/mock_data.dart';
import 'package:delivery_boy_flutter/core/widgets/status_badge.dart';
import 'package:delivery_boy_flutter/features/home/data/models/active_delivery.dart';
import 'package:delivery_boy_flutter/features/orders/data/models/order_status.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> with TickerProviderStateMixin {
  final MapController _mapController = MapController();
  // ignore: prefer_final_fields
  bool _showBottomCard = true;

  // Mock coordinates — Noida, India (realistic delivery route)
  // Store: Biryani Blues, Sector 18 Noida
  static const LatLng _storeLocation = LatLng(28.5706, 77.3217);
  // Rider current position (midway along route)
  static const LatLng _riderLocation = LatLng(28.5820, 77.3120);
  // Customer: Gaur City 2, Greater Noida
  static const LatLng _customerLocation = LatLng(28.6010, 77.3050);

  // Simulated route polyline points
  final List<LatLng> _routePoints = const [
    LatLng(28.5706, 77.3217), // store
    LatLng(28.5750, 77.3180),
    LatLng(28.5790, 77.3150),
    LatLng(28.5820, 77.3120), // rider (current)
    LatLng(28.5870, 77.3090),
    LatLng(28.5930, 77.3070),
    LatLng(28.6010, 77.3050), // customer
  ];

  // Completed route (store → rider)
  final List<LatLng> _completedRoute = const [
    LatLng(28.5706, 77.3217),
    LatLng(28.5750, 77.3180),
    LatLng(28.5790, 77.3150),
    LatLng(28.5820, 77.3120),
  ];

  // Remaining route (rider → customer)
  final List<LatLng> _remainingRoute = const [
    LatLng(28.5820, 77.3120),
    LatLng(28.5870, 77.3090),
    LatLng(28.5930, 77.3070),
    LatLng(28.6010, 77.3050),
  ];

  late final AnimationController _pulseController;
  late final Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);
    _pulseAnimation = Tween<double>(begin: 0.8, end: 1.2).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  void _fitBounds() {
    final bounds = LatLngBounds.fromPoints(_routePoints);
    _mapController.fitCamera(
      CameraFit.bounds(
        bounds: bounds,
        padding: const EdgeInsets.all(60),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final activeDelivery = MockData.activeDelivery;

    return Scaffold(
      body: Stack(
        children: [
          // OpenStreetMap via flutter_map
          FlutterMap(
            mapController: _mapController,
            options: const MapOptions(
              initialCenter: _riderLocation,
              initialZoom: 13.5,
              interactionOptions: InteractionOptions(
                flags: InteractiveFlag.all,
              ),
            ),
            children: [
              // OSM Tile Layer
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName:
                    'com.khanamart.delivery.delivery_boy_flutter',
                maxZoom: 19,
              ),
              // Completed route (solid green)
              PolylineLayer(
                polylines: [
                  Polyline(
                    points: _completedRoute,
                    color: AppColors.primary,
                    strokeWidth: 5,
                  ),
                ],
              ),
              // Remaining route (dashed grey)
              PolylineLayer(
                polylines: [
                  Polyline(
                    points: _remainingRoute,
                    color: Colors.grey.shade400,
                    strokeWidth: 4,
                    pattern: StrokePattern.dashed(
                      segments: const [12, 8],
                    ),
                  ),
                ],
              ),
              // Markers
              MarkerLayer(
                markers: [
                  // Store marker
                  Marker(
                    point: _storeLocation,
                    width: 48,
                    height: 48,
                    child: _buildStoreMarker(),
                  ),
                  // Customer marker
                  Marker(
                    point: _customerLocation,
                    width: 48,
                    height: 60,
                    child: _buildCustomerMarker(),
                  ),
                  // Rider (current position) with pulse
                  Marker(
                    point: _riderLocation,
                    width: 60,
                    height: 60,
                    child: _buildRiderMarker(),
                  ),
                ],
              ),
            ],
          ),

          // Top overlay — delivery info bar
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: _buildTopBar(activeDelivery),
          ),

          // Fit-bounds button
          Positioned(
            right: 16,
            bottom: _showBottomCard ? 210 : 24,
            child: Column(
              children: [
                FloatingActionButton.small(
                  heroTag: 'fit',
                  backgroundColor: AppColors.white,
                  onPressed: _fitBounds,
                  child: const Icon(Icons.fit_screen_rounded,
                      color: AppColors.textPrimary, size: 20),
                ),
                const SizedBox(height: 8),
                FloatingActionButton.small(
                  heroTag: 'recenter',
                  backgroundColor: AppColors.white,
                  onPressed: () {
                    _mapController.move(_riderLocation, 14);
                  },
                  child: const Icon(Icons.my_location_rounded,
                      color: AppColors.primary, size: 20),
                ),
              ],
            ),
          ),

          // Bottom delivery card
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: AnimatedSlide(
              offset: _showBottomCard ? Offset.zero : const Offset(0, 1),
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOut,
              child: _buildBottomCard(activeDelivery),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStoreMarker() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.primary,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.4),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: const Icon(
        Icons.storefront_rounded,
        color: Colors.white,
        size: 24,
      ),
    );
  }

  Widget _buildCustomerMarker() {
    return Column(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: AppColors.danger,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: AppColors.danger.withValues(alpha: 0.4),
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: const Icon(Icons.home_rounded, color: Colors.white, size: 22),
        ),
        // Pin tip
        Container(
          width: 3,
          height: 10,
          color: AppColors.danger,
        ),
      ],
    );
  }

  Widget _buildRiderMarker() {
    return AnimatedBuilder(
      animation: _pulseAnimation,
      builder: (context, child) {
        return Stack(
          alignment: Alignment.center,
          children: [
            // Pulse ring
            Container(
              width: 55 * _pulseAnimation.value,
              height: 55 * _pulseAnimation.value,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primary.withValues(alpha: 0.2),
              ),
            ),
            // Rider icon
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.white,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.primary, width: 3),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.15),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: const Icon(
                Icons.delivery_dining_rounded,
                color: AppColors.primary,
                size: 22,
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildTopBar(ActiveDelivery activeDelivery) {
    return SafeArea(
      child: Container(
        margin: const EdgeInsets.fromLTRB(12, 8, 12, 0),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.12),
              blurRadius: 16,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: AppColors.primaryLight,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.map_rounded,
                  color: AppColors.primary, size: 20),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Live Tracking',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  Text(
                    '#${activeDelivery.orderId} · ${activeDelivery.estimatedTime} away',
                    style: const TextStyle(
                      fontSize: 11,
                      color: AppColors.textMuted,
                    ),
                  ),
                ],
              ),
            ),
            StatusBadge(status: activeDelivery.status.apiValue),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomCard(ActiveDelivery activeDelivery) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 20,
            offset: Offset(0, -4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle
          Container(
            margin: const EdgeInsets.only(top: 10),
            width: 36,
            height: 4,
            decoration: BoxDecoration(
              color: AppColors.border,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: Column(
              children: [
                // Route info
                Row(
                  children: [
                    Column(
                      children: [
                        Container(
                          width: 10,
                          height: 10,
                          decoration: const BoxDecoration(
                            color: AppColors.primary,
                            shape: BoxShape.circle,
                          ),
                        ),
                        Container(
                          width: 2,
                          height: 28,
                          color: AppColors.border,
                        ),
                        Container(
                          width: 10,
                          height: 10,
                          decoration: const BoxDecoration(
                            color: AppColors.danger,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            activeDelivery.pickupAddress,
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                              color: AppColors.textPrimary,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 14),
                          Text(
                            activeDelivery.dropAddress,
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                              color: AppColors.textPrimary,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                // Stats bar
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.bgSecondary,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _stat(Icons.timer_outlined, activeDelivery.estimatedTime,
                          'ETA'),
                      _verticalDivider(),
                      _stat(Icons.route_rounded,
                          '${activeDelivery.distance} km', 'Distance'),
                      _verticalDivider(),
                      _stat(Icons.person_outline_rounded,
                          activeDelivery.customerName.split(' ').first,
                          'Customer'),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                // Call customer button
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.phone_rounded, size: 18),
                    label: Text(
                      'Call ${activeDelivery.customerName.split(' ').first}',
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 0,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _stat(IconData icon, String value, String label) {
    return Column(
      children: [
        Icon(icon, size: 18, color: AppColors.primary),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        Text(
          label,
          style: const TextStyle(fontSize: 11, color: AppColors.textMuted),
        ),
      ],
    );
  }

  Widget _verticalDivider() {
    return Container(width: 1, height: 40, color: AppColors.border);
  }
}
