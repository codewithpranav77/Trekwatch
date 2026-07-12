import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';

class MapScreen extends StatefulWidget {
  @override
  _MapScreenState createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  GoogleMapController? mapController;
  final LatLng collegeLocation = LatLng(17.5987, 78.5429); // College coordinates
  final LatLng canteenLocation = LatLng(17.6000, 78.5440); // Canteen coordinates

  LatLng currentPosition = LatLng(17.5987, 78.5429); // Start at college coordinates
  bool _alertShown = false;

  @override
  void initState() {
    super.initState();
    _getCurrentLocation();
  }

  void _getCurrentLocation() async {
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return;
      }
    }
    if (permission == LocationPermission.deniedForever) {
      return;
    }

    Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);
    
    if (mounted) {
      setState(() {
        currentPosition = LatLng(position.latitude, position.longitude);
      });
      mapController?.animateCamera(CameraUpdate.newLatLng(currentPosition));
      _checkGeofence();
    }

    Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 5,
      ),
    ).listen((Position position) {
      if (mounted) {
        setState(() {
          currentPosition = LatLng(position.latitude, position.longitude);
        });
        _checkGeofence();
      }
    });
  }

  void _checkGeofence() {
    double distance = Geolocator.distanceBetween(
      currentPosition.latitude,
      currentPosition.longitude,
      canteenLocation.latitude,
      canteenLocation.longitude,
    );

    if (distance < 50) { // 50 meters danger zone radius
      if (!_alertShown) {
        _alertShown = true;
        Navigator.pushNamed(context, '/alert').then((_) {
          _alertShown = false; // Reset when returning
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Geofencing Map")),
      body: GoogleMap(
        onMapCreated: (controller) {
          mapController = controller;
        },
        initialCameraPosition: CameraPosition(
          target: collegeLocation,
          zoom: 15,
        ),
        markers: {
          Marker(
            markerId: const MarkerId('currentLocation'),
            position: currentPosition,
            icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
            infoWindow: const InfoWindow(title: "Your Location"),
          ),
          Marker(
            markerId: const MarkerId('college'),
            position: collegeLocation,
            infoWindow: const InfoWindow(title: "College - Safe Zone"),
          ),
          Marker(
            markerId: const MarkerId('canteen'),
            position: canteenLocation,
            infoWindow: const InfoWindow(title: "Canteen - Danger Zone"),
          ),
        },
        circles: {
          Circle(
            circleId: const CircleId('safeZone'),
            center: collegeLocation,
            radius: 200, // Safe zone radius
            fillColor: Colors.green.withOpacity(0.3),
            strokeColor: Colors.green,
          ),
          Circle(
            circleId: const CircleId('dangerZone'),
            center: canteenLocation,
            radius: 50, // Danger zone radius
            fillColor: Colors.red.withOpacity(0.5),
            strokeColor: Colors.red,
          ),
        },
      ),
    );
  }
}
