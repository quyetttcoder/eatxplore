import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:location/location.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:connectivity_plus/connectivity_plus.dart'; // Thêm thư viện để kiểm tra kết nối mạng

class MapPage extends StatefulWidget {
  const MapPage({super.key});

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  LocationData? _currentLocation;
  List<LatLng> _routePoints = [];
  final Location _location = Location();

  // Biến để lưu trữ trạng thái kết nối mạng
  dynamic connectivityResult;

  @override
  void initState() {
    super.initState();
    _checkConnectivity();
    _getCurrentLocation();
  }

  Future<void> _checkConnectivity() async {
    connectivityResult = await (Connectivity().checkConnectivity());
    if (!mounted) return;
    if (connectivityResult == ConnectivityResult.none) {
      // Hiển thị thông báo lỗi khi không có kết nối mạng
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Không có kết nối mạng!')),
      );
    }
  }

  Future<void> _getCurrentLocation() async {
    final hasPermission = await _location.hasPermission();
    if (hasPermission == PermissionStatus.denied) {
      PermissionStatus permissionStatus = await _location.requestPermission();
      if (permissionStatus != PermissionStatus.granted) {
        // Handle permission denial here (e.g., show a message)
        return;
      }
    }

    final locationData = await _location.getLocation();
    setState(() {
      _currentLocation = locationData;
    });

    _getRoute();
  }

  Future<void> _getRoute() async {
    if (_currentLocation == null) return;

    const destination =
        LatLng(10.839485801476306, 106.78073827725288); // Vị trí đích

    // Kiểm tra kết nối mạng trước khi gửi yêu cầu
    if (connectivityResult != ConnectivityResult.none) {
      final url =
          'https://router.project-osrm.org/route/v1/driving/${_currentLocation!.longitude},${_currentLocation!.latitude};${destination.longitude},${destination.latitude}?geometries=geojson';

      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final route = data['routes'][0]['geometry']['coordinates'];
        setState(() {
          _routePoints =
              route.map<LatLng>((point) => LatLng(point[1], point[0])).toList();
        });
      } else {
        // Xử lý lỗi khi yêu cầu không thành công
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Lỗi khi lấy dữ liệu đường đi!')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Expanded(
            child: Text(
          'Lẩu Cá Thác Lác Đặc Biệt - Phan Phú Tiên',
          overflow: TextOverflow.ellipsis,
        )),
      ),
      body: FlutterMap(
        options: MapOptions(
          initialCenter: _currentLocation != null
              ? LatLng(
                  _currentLocation!.latitude!, _currentLocation!.longitude!)
              : const LatLng(10.84574093756607, 106.74575133629878),
          initialZoom: 19.0,
        ),
        children: [
          TileLayer(
            urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
            userAgentPackageName: 'com.example.app',
          ),
          // Hiển thị đường đi
          PolylineLayer(
            polylines: [
              Polyline(
                points: _routePoints,
                color: Colors.blue,
                strokeWidth: 4.0,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
