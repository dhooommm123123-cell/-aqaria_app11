import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:iconsax/iconsax.dart';
import 'package:latlong2/latlong.dart';
import '../../core/theme/app_colors.dart';
import '../../core/constants/saudi_locations.dart';

class MapLocationPickerScreen extends StatefulWidget {
  final double? initialLat;
  final double? initialLng;

  const MapLocationPickerScreen({super.key, this.initialLat, this.initialLng});

  @override
  State<MapLocationPickerScreen> createState() => _MapLocationPickerScreenState();
}

class _MapLocationPickerScreenState extends State<MapLocationPickerScreen> {
  late LatLng _selectedLocation;
  late final MapController _mapController;
  double _currentZoom = 14.0;
  bool _isDragging = false;
  int _mapStyle = 0;

  // City & District selection
  SaudiCity? _selectedCity;
  SaudiDistrict? _selectedDistrict;
  bool _showLocationPicker = true;

  static const _mapTiles = [
    'https://{s}.tile.openstreetmap.fr/hot/{z}/{x}/{y}.png',
    'https://{s}.basemaps.cartocdn.com/rastertiles/voyager/{z}/{x}/{y}@2x.png',
    'https://{s}.basemaps.cartocdn.com/dark_all/{z}/{x}/{y}@2x.png',
    'https://server.arcgisonline.com/ArcGIS/rest/services/World_Imagery/MapServer/tile/{z}/{y}/{x}',
  ];
  static const _mapSubdomains = [
    ['a', 'b', 'c'],
    ['a', 'b', 'c', 'd'],
    ['a', 'b', 'c', 'd'],
    <String>[],
  ];

  @override
  void initState() {
    super.initState();
    _selectedLocation = LatLng(
      widget.initialLat ?? 24.7136,
      widget.initialLng ?? 46.6753,
    );
    _mapController = MapController();
    if (widget.initialLat != null && widget.initialLng != null) {
      _showLocationPicker = false;
    }
  }

  void _goToLocation(double lat, double lng, {double zoom = 15.0}) {
    final newLoc = LatLng(lat, lng);
    setState(() {
      _selectedLocation = newLoc;
      _currentZoom = zoom;
    });
    _mapController.move(newLoc, zoom);
  }

  void _selectCity(SaudiCity city) {
    setState(() {
      _selectedCity = city;
      _selectedDistrict = null;
    });
    _goToLocation(city.lat, city.lng, zoom: 11.5);
  }

  void _selectDistrict(SaudiDistrict district) {
    setState(() {
      _selectedDistrict = district;
      _showLocationPicker = false;
    });
    _goToLocation(district.lat, district.lng, zoom: 15.5);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: Stack(
        children: [
          // ===== MAP =====
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: _selectedLocation,
              initialZoom: _currentZoom,
              onTap: (tapPosition, point) {
                setState(() {
                  _selectedLocation = point;
                  _showLocationPicker = false;
                });
              },
              onPositionChanged: (position, hasGesture) {
                if (hasGesture && position.center != null) {
                  setState(() {
                    _selectedLocation = position.center!;
                    _isDragging = true;
                    if (position.zoom != null) _currentZoom = position.zoom!;
                  });
                }
              },
              onMapEvent: (event) {
                if (event is MapEventMoveEnd) {
                  setState(() => _isDragging = false);
                }
              },
            ),
            children: [
              TileLayer(
                urlTemplate: _mapTiles[_mapStyle],
                subdomains: _mapSubdomains[_mapStyle],
                userAgentPackageName: 'com.aqari.app',
                maxZoom: 19,
              ),
              CircleLayer(
                circles: [
                  CircleMarker(
                    point: _selectedLocation,
                    radius: 60,
                    color: AppColors.primary.withOpacity(0.08),
                    borderColor: AppColors.primary.withOpacity(0.2),
                    borderStrokeWidth: 1,
                  ),
                ],
              ),
            ],
          ),

          // ===== CENTER PIN =====
          Center(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: EdgeInsets.only(bottom: _isDragging ? 20 : 0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      gradient: AppColors.primaryGradient,
                      borderRadius: BorderRadius.circular(8),
                      boxShadow: [
                        BoxShadow(color: AppColors.primary.withOpacity(0.3), blurRadius: 8, offset: const Offset(0, 3)),
                      ],
                    ),
                    child: Text(
                      _selectedDistrict != null ? _selectedDistrict!.name : '\u0645\u0648\u0642\u0639 \u0627\u0644\u0639\u0642\u0627\u0631',
                      style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w700),
                    ),
                  ),
                  CustomPaint(
                    size: const Size(16, 10),
                    painter: _TrianglePainter(AppColors.primary),
                  ),
                  Icon(Iconsax.location5, size: 40, color: AppColors.primary,
                    shadows: [Shadow(color: Colors.black.withOpacity(0.3), blurRadius: 6, offset: const Offset(0, 3))],
                  ),
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: _isDragging ? 6 : 10,
                    height: _isDragging ? 3 : 5,
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(_isDragging ? 0.15 : 0.25),
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ===== TOP BAR =====
          Positioned(
            top: 0, left: 0, right: 0,
            child: Container(
              padding: EdgeInsets.fromLTRB(8, MediaQuery.of(context).padding.top + 8, 8, 12),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.white, Colors.white.withOpacity(0.0)],
                ),
              ),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 8)],
                      ),
                      child: const Icon(Icons.arrow_back_ios_new, size: 18),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => _showLocationPicker = !_showLocationPicker),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 8)],
                        ),
                        child: Row(
                          children: [
                            const Icon(Iconsax.location, size: 18, color: AppColors.primary),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                _selectedCity == null
                                    ? '\u0627\u062e\u062a\u0631 \u0627\u0644\u0645\u0646\u0637\u0642\u0629 \u0648\u0627\u0644\u062d\u064a...'
                                    : _selectedDistrict == null
                                        ? '${_selectedCity!.name} - \u0627\u062e\u062a\u0631 \u0627\u0644\u062d\u064a'
                                        : '${_selectedCity!.name} - ${_selectedDistrict!.name}',
                                style: TextStyle(
                                  fontSize: 13,
                                  color: _selectedCity == null
                                      ? theme.colorScheme.onSurface.withOpacity(0.4)
                                      : theme.colorScheme.onSurface,
                                  fontWeight: _selectedCity != null ? FontWeight.w600 : FontWeight.w400,
                                ),
                              ),
                            ),
                            Icon(
                              _showLocationPicker ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                              size: 20,
                              color: AppColors.primary,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ===== LOCATION PICKER PANEL =====
          if (_showLocationPicker)
            Positioned(
              top: MediaQuery.of(context).padding.top + 64,
              left: 12, right: 12,
              bottom: 170,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(color: Colors.black.withOpacity(0.12), blurRadius: 20, offset: const Offset(0, 5)),
                  ],
                ),
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.04),
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              gradient: AppColors.primaryGradient,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Icon(Iconsax.map_15, size: 18, color: Colors.white),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  _selectedCity == null ? '\u0627\u062e\u062a\u0631 \u0627\u0644\u0645\u0646\u0637\u0642\u0629' : '\u0627\u062e\u062a\u0631 \u0627\u0644\u062d\u064a',
                                  style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  _selectedCity == null
                                      ? '\u062d\u062f\u062f \u0627\u0644\u0645\u062f\u064a\u0646\u0629 \u0644\u0644\u0627\u0646\u062a\u0642\u0627\u0644 \u0625\u0644\u064a\u0647\u0627'
                                      : '\u062d\u062f\u062f \u0627\u0644\u062d\u064a \u0641\u064a ${_selectedCity!.name}',
                                  style: TextStyle(fontSize: 11, color: Colors.grey.shade500),
                                ),
                              ],
                            ),
                          ),
                          if (_selectedCity != null)
                            GestureDetector(
                              onTap: () => setState(() {
                                _selectedCity = null;
                                _selectedDistrict = null;
                              }),
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                decoration: BoxDecoration(
                                  color: Colors.grey.shade100,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(Icons.arrow_forward_ios, size: 12, color: Colors.grey.shade600),
                                    const SizedBox(width: 4),
                                    Text('\u0631\u062c\u0648\u0639', style: TextStyle(fontSize: 11, color: Colors.grey.shade600, fontWeight: FontWeight.w600)),
                                  ],
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                    const Divider(height: 1),
                    Expanded(
                      child: _selectedCity == null ? _buildCitiesList() : _buildDistrictsList(),
                    ),
                  ],
                ),
              ),
            ),

          // ===== MAP STYLE SWITCHER =====
          if (!_showLocationPicker)
            Positioned(
              top: MediaQuery.of(context).padding.top + 64,
              right: 16,
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.12), blurRadius: 8)],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _mapStyleButton(Icons.map_outlined, '\u0639\u0627\u062f\u064a', 0),
                    _mapStyleButton(Icons.palette_outlined, '\u0645\u0644\u0648\u0646', 1),
                    _mapStyleButton(Icons.dark_mode, '\u062f\u0627\u0643\u0646', 2),
                    _mapStyleButton(Icons.satellite_alt, '\u0642\u0645\u0631\u064a', 3),
                  ],
                ),
              ),
            ),

          // ===== ZOOM CONTROLS =====
          if (!_showLocationPicker)
            Positioned(
              left: 16,
              bottom: 200,
              child: Column(
                children: [
                  _mapControlButton(Icons.add, () {
                    _currentZoom = (_currentZoom + 1).clamp(3.0, 18.0);
                    _mapController.move(_selectedLocation, _currentZoom);
                  }),
                  const SizedBox(height: 8),
                  _mapControlButton(Icons.remove, () {
                    _currentZoom = (_currentZoom - 1).clamp(3.0, 18.0);
                    _mapController.move(_selectedLocation, _currentZoom);
                  }),
                  const SizedBox(height: 8),
                  _mapControlButton(Iconsax.gps, () {
                    setState(() => _selectedLocation = const LatLng(24.7136, 46.6753));
                    _mapController.move(_selectedLocation, 14);
                  }),
                ],
              ),
            ),

          // ===== BOTTOM CARD =====
          Positioned(
            bottom: 0, left: 0, right: 0,
            child: Container(
              padding: EdgeInsets.fromLTRB(16, 14, 16, MediaQuery.of(context).padding.bottom + 14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 20, offset: const Offset(0, -5))],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(10))),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primary.withOpacity(0.04),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: theme.colorScheme.primary.withOpacity(0.1)),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(gradient: AppColors.primaryGradient, borderRadius: BorderRadius.circular(10)),
                          child: const Icon(Iconsax.location5, size: 18, color: Colors.white),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _selectedCity != null && _selectedDistrict != null
                                    ? '${_selectedCity!.name} - ${_selectedDistrict!.name}'
                                    : '\u0627\u0644\u0625\u062d\u062f\u0627\u062b\u064a\u0627\u062a \u0627\u0644\u0645\u062d\u062f\u062f\u0629',
                                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                '${_selectedLocation.latitude.toStringAsFixed(6)}, ${_selectedLocation.longitude.toStringAsFixed(6)}',
                                style: TextStyle(fontSize: 10, color: theme.colorScheme.onSurface.withOpacity(0.5), fontFamily: 'monospace'),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context, {
                        'lat': _selectedLocation.latitude,
                        'lng': _selectedLocation.longitude,
                        'city': _selectedCity?.name ?? '',
                        'district': _selectedDistrict?.name ?? '',
                      });
                    },
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      decoration: BoxDecoration(
                        gradient: AppColors.primaryGradient,
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 4))],
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Iconsax.tick_circle, size: 20, color: Colors.white),
                          SizedBox(width: 8),
                          Text('\u062a\u0623\u0643\u064a\u062f \u0627\u0644\u0645\u0648\u0642\u0639', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 15)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCitiesList() {
    return ListView.separated(
      padding: const EdgeInsets.all(10),
      itemCount: SaudiLocations.cities.length,
      separatorBuilder: (_, __) => const SizedBox(height: 6),
      itemBuilder: (context, index) {
        final city = SaudiLocations.cities[index];
        return GestureDetector(
          onTap: () => _selectCity(city),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.grey.shade50,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Row(
              children: [
                Container(
                  width: 40, height: 40,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(11),
                  ),
                  child: const Icon(Iconsax.building_35, size: 20, color: AppColors.primary),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(city.name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
                      const SizedBox(height: 2),
                      Text('${city.districts.length} \u062d\u064a \u0645\u062a\u0627\u062d', style: TextStyle(fontSize: 10, color: Colors.grey.shade500)),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(5),
                  decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.08), borderRadius: BorderRadius.circular(7)),
                  child: const Icon(Icons.arrow_forward_ios, size: 12, color: AppColors.primary),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildDistrictsList() {
    final districts = _selectedCity!.districts;
    return ListView.separated(
      padding: const EdgeInsets.all(10),
      itemCount: districts.length,
      separatorBuilder: (_, __) => const SizedBox(height: 5),
      itemBuilder: (context, index) {
        final district = districts[index];
        final isSelected = _selectedDistrict?.name == district.name;
        return GestureDetector(
          onTap: () => _selectDistrict(district),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: isSelected ? AppColors.primary.withOpacity(0.08) : Colors.grey.shade50,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isSelected ? AppColors.primary.withOpacity(0.3) : Colors.grey.shade200,
                width: isSelected ? 1.5 : 1,
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 36, height: 36,
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.primary : AppColors.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    isSelected ? Iconsax.tick_circle5 : Iconsax.location,
                    size: 18,
                    color: isSelected ? Colors.white : AppColors.primary,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    district.name,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                      color: isSelected ? AppColors.primary : Colors.grey.shade800,
                    ),
                  ),
                ),
                if (isSelected)
                  const Icon(Iconsax.tick_circle5, size: 18, color: AppColors.primary),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _mapControlButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 6)],
        ),
        child: Icon(icon, size: 20, color: AppColors.primary),
      ),
    );
  }

  Widget _mapStyleButton(IconData icon, String label, int index) {
    final isActive = _mapStyle == index;
    return GestureDetector(
      onTap: () => setState(() => _mapStyle = index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: isActive ? AppColors.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(9),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16, color: isActive ? Colors.white : Colors.grey.shade600),
            if (isActive) ...[
              const SizedBox(width: 6),
              Text(label, style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w700)),
            ],
          ],
        ),
      ),
    );
  }
}

class _TrianglePainter extends CustomPainter {
  final Color color;
  _TrianglePainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color..style = PaintingStyle.fill;
    final path = ui.Path()
      ..moveTo(size.width / 2, size.height)
      ..lineTo(0, 0)
      ..lineTo(size.width, 0)
      ..close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
