import 'package:material_ui/material_ui.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../../../../core/constants/routes_presets.dart';
import '../../../climber/domain/position_point.dart';

class RescuerMapWidget extends StatefulWidget {
  const RescuerMapWidget({required this.position, super.key});

  final PositionPoint? position;

  @override
  State<RescuerMapWidget> createState() => _RescuerMapWidgetState();
}

class _RescuerMapWidgetState extends State<RescuerMapWidget> {
  final MapController _mapController = MapController();

  @override
  void didUpdateWidget(covariant RescuerMapWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    final position = widget.position;
    if (position != null &&
        (oldWidget.position?.latitude != position.latitude ||
            oldWidget.position?.longitude != position.longitude)) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          _mapController.move(
            LatLng(position.latitude, position.longitude),
            14,
          );
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final position = widget.position;
    final center = position == null
        ? RoutesPresets.cotopaxi.referencePoint
        : LatLng(position.latitude, position.longitude);

    return FlutterMap(
      mapController: _mapController,
      options: MapOptions(
        initialCenter: center,
        initialZoom: position == null ? 6 : 14,
      ),
      children: [
        TileLayer(
          urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
          userAgentPackageName: 'com.cnt.cnt_aplicacion',
        ),
        if (position != null)
          MarkerLayer(
            markers: [
              Marker(
                point: center,
                width: 44,
                height: 44,
                child: const Icon(
                  Icons.location_pin,
                  color: Colors.red,
                  size: 44,
                ),
              ),
            ],
          ),
      ],
    );
  }
}
