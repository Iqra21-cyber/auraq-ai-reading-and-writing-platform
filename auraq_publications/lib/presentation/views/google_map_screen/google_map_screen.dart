
import 'package:flutter/material.dart';
import 'package:get/get_connect/http/src/response/response.dart';
import 'package:get/get_connect/http/src/response/response.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'dart:math';
import 'dart:ui' as ui;
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:firebase_auth/firebase_auth.dart';
import '../../../model/user_model_chat.dart';

// class GoogleMapScreen extends StatefulWidget {
//   final UserModelChat userModel;
//   final User firebaseUser;
//
//   const GoogleMapScreen({super.key, required this.userModel, required this.firebaseUser});
//   @override
//   State<GoogleMapScreen> createState() => _GoogleMapScreenState();
// }
//
// class _GoogleMapScreenState extends State<GoogleMapScreen> {
//   late GoogleMapController _mapController;
//   LatLng myCurrentPosition = LatLng(32.0740, 72.6861); // Default Sargodha
//   LatLng california = LatLng(33.64691, 73.10265);
//   TextEditingController _searchController = TextEditingController();
//   String searchedLocationName = "Sargodha, Pakistan";
//   double distanceInKm = 0.0;
//   BitmapDescriptor? customIcon;
//   Set<Marker> _markers = {};
//
//   @override
//   void initState() {
//     super.initState();
//     _setCustomMarker();
//     _getCurrentLocation();
//   }
//
//   /// Load user's image as a circular marker
//   Future<void> _setCustomMarker() async {
//     final Uint8List markerIcon = await _getCircularMarkerIcon(widget.userModel.profilepic!, 100);
//     setState(() {
//       customIcon = BitmapDescriptor.fromBytes(markerIcon);
//       _updateMarkers();
//     });
//   }
//   /// Convert an image asset to a circular bitmap for the marker
//
//   Future<Uint8List> _getCircularMarkerIcon(String imageUrl, int size) async {
//     final Uint8List imageData = await _getImageFromNetwork(imageUrl);
//
//     ui.Codec codec = await ui.instantiateImageCodec(imageData, targetWidth: size, targetHeight: size);
//     ui.FrameInfo fi = await codec.getNextFrame();
//
//     final ui.PictureRecorder pictureRecorder = ui.PictureRecorder();
//     final ui.Canvas canvas = ui.Canvas(pictureRecorder);
//     final double radius = size / 2;
//
//     final ui.Paint paint = ui.Paint()..isAntiAlias = true;
//     final ui.Path path = ui.Path()..addOval(Rect.fromCircle(center: Offset(radius, radius), radius: radius));
//
//     canvas.clipPath(path);
//     canvas.drawImageRect(
//       fi.image,
//       Rect.fromLTWH(0, 0, fi.image.width.toDouble(), fi.image.height.toDouble()),
//       Rect.fromLTWH(0, 0, size.toDouble(), size.toDouble()),
//       paint,
//     );
//
//     final ui.Image img = await pictureRecorder.endRecording().toImage(size, size);
//     final ByteData? byteData = await img.toByteData(format: ui.ImageByteFormat.png);
//     return byteData!.buffer.asUint8List();
//   }
//
//   /// Fetch image from network and return Uint8List
//   Future<Uint8List> _getImageFromNetwork(String url) async {
//     final http.Response response = await http.get(Uri.parse(url));
//     if (response.statusCode == 200) {
//       return response.bodyBytes;
//     } else {
//       throw Exception("Failed to load image");
//     }
//   }
//
//
//
//
//   /// Get current location and update marker
//   Future<void> _getCurrentLocation() async {
//     bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
//     if (!serviceEnabled) {
//       _showError("Location services are disabled.");
//       return;
//     }
//
//     LocationPermission permission = await Geolocator.checkPermission();
//     if (permission == LocationPermission.denied) {
//       permission = await Geolocator.requestPermission();
//       if (permission == LocationPermission.denied) {
//         _showError("Location permissions are denied.");
//         return;
//       }
//     }
//
//     if (permission == LocationPermission.deniedForever) {
//       _showError("Location permissions are permanently denied.");
//       return;
//     }
//
//     Position position = await Geolocator.getCurrentPosition(
//         desiredAccuracy: LocationAccuracy.high);
//
//     setState(() {
//       myCurrentPosition = LatLng(position.latitude, position.longitude);
//       distanceInKm = _calculateDistance(
//           california.latitude, california.longitude,
//           position.latitude, position.longitude);
//       _updateMarkers();
//     });
//
//     _moveToLocation(position.latitude, position.longitude);
//   }
//
//   /// Search location and update marker
//   Future<void> _searchLocation() async {
//     String query = _searchController.text.trim();
//     if (query.isNotEmpty) {
//       try {
//         List<Location> locations = await locationFromAddress(query);
//         if (locations.isNotEmpty) {
//           Location location = locations.first;
//           setState(() {
//             myCurrentPosition = LatLng(location.latitude, location.longitude);
//             searchedLocationName = query;
//             distanceInKm = _calculateDistance(
//                 california.latitude, california.longitude,
//                 location.latitude, location.longitude);
//             _updateMarkers();
//           });
//
//           _moveToLocation(location.latitude, location.longitude);
//         } else {
//           _showError("No location found.");
//         }
//       } catch (e) {
//         _showError("Error finding location: $e");
//       }
//     }
//   }
//
//   /// Update markers
//   void _updateMarkers() {
//     _markers.clear();
//     _markers.add(
//       Marker(
//         markerId: MarkerId("user_location"),
//         position: myCurrentPosition,
//         icon: customIcon ?? BitmapDescriptor.defaultMarker,
//         infoWindow: InfoWindow(
//           title: widget.userModel.fullname,
//           snippet: "User's Location",
//         ),
//       ),
//     );
//   }
//
//   double _calculateDistance(
//       double lat1, double lon1, double lat2, double lon2) {
//     const double R = 6371;
//     double dLat = _degToRad(lat2 - lat1);
//     double dLon = _degToRad(lon2 - lon1);
//     double a = sin(dLat / 2) * sin(dLat / 2) +
//         cos(_degToRad(lat1)) *
//             cos(_degToRad(lat2)) *
//             sin(dLon / 2) *
//             sin(dLon / 2);
//     double c = 2 * atan2(sqrt(a), sqrt(1 - a));
//     return R * c;
//   }
//
//   double _degToRad(double deg) {
//     return deg * (pi / 180);
//   }
//
//   void _moveToLocation(double latitude, double longitude) {
//     _mapController.animateCamera(
//       CameraUpdate.newCameraPosition(
//         CameraPosition(
//           target: LatLng(latitude, longitude),
//           zoom: 15.0,
//         ),
//       ),
//     );
//   }
//
//   void _showError(String message) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text(message)),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Stack(
//         children: [
//           GoogleMap(
//             onMapCreated: (controller) => _mapController = controller,
//             initialCameraPosition: CameraPosition(
//               target: myCurrentPosition,
//               zoom: 15.0,
//             ),
//             markers: _markers,
//           ),
//
//           Positioned(
//             top: 30,
//             left: 16,
//             right: 16,
//             child: Container(
//               width: double.infinity,
//               padding: EdgeInsets.symmetric(horizontal: 7, vertical: 8),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(15),
//               ),
//               child: Row(
//                 children: [
//                   GestureDetector(
//                     onTap: () {
//                       Navigator.pop(context);
//                     },
//                     child: Icon(Icons.arrow_back, color: Colors.black, size: 24),
//                   ),
//                   SizedBox(width: 10),
//                   CircleAvatar(
//                     radius: 30,
//                     backgroundColor: Colors.blue,
//                     backgroundImage: NetworkImage(
//                         widget.userModel.profilepic!),
//                   ),
//                   SizedBox(width: 10),
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(widget.userModel.fullname!, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
//                         Text("Location: $searchedLocationName", style: TextStyle(fontSize: 12)),
//                         Text("Distance from Auraq Publications: ${distanceInKm.toStringAsFixed(0)} km", style: TextStyle(fontSize: 12)),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//
//           Positioned(
//             top: 110,
//             left: 16,
//             right: 16,
//             child: ClipRRect(
//               borderRadius: BorderRadius.circular(20),
//               child: Card(
//                 elevation: 4,
//                 color: Colors.white,
//                 child: Container(
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(20),
//                   ),
//                   child: TextField(
//                     controller: _searchController,
//                     decoration: InputDecoration(
//                       border: InputBorder.none,
//                       contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//                       suffixIcon: IconButton(
//                         onPressed: _searchLocation,
//                         icon: Image.asset(
//                           "assets/images/google_icon.png",
//                           width: 20,
//                           height: 20,
//                         ),
//                       ),
//                       hintText: 'Enter area name',
//                       hintStyle: TextStyle(color: Colors.grey),
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
class GoogleMapScreen extends StatefulWidget {
  final UserModelChat userModel;
  final User firebaseUser;

  const GoogleMapScreen({super.key, required this.userModel, required this.firebaseUser});
  @override
  State<GoogleMapScreen> createState() => _GoogleMapScreenState();
}

class _GoogleMapScreenState extends State<GoogleMapScreen> {
  late GoogleMapController _mapController;
  LatLng myCurrentPosition = LatLng(32.0740, 72.6861); // fallback default
  LatLng auraqLocation = LatLng(33.64691, 73.10265);
  TextEditingController _searchController = TextEditingController();
  String searchedLocationName = "Fetching location...";
  double distanceInKm = 0.0;
  BitmapDescriptor? customIcon;
  Set<Marker> _markers = {};

  bool isLoadingLocation = true;

  @override
  void initState() {
    super.initState();
    _setCustomMarker();
    _fetchLocationAndUpdate();
  }

  Future<void> _setCustomMarker() async {
    final Uint8List markerIcon = await _getCircularMarkerIcon(widget.userModel.profilepic!, 100);
    setState(() {
      customIcon = BitmapDescriptor.fromBytes(markerIcon);
      _updateMarkers();
    });
  }

  Future<Uint8List> _getCircularMarkerIcon(String imageUrl, int size) async {
    final Uint8List imageData = await _getImageFromNetwork(imageUrl);
    ui.Codec codec = await ui.instantiateImageCodec(imageData, targetWidth: size, targetHeight: size);
    ui.FrameInfo fi = await codec.getNextFrame();

    final ui.PictureRecorder pictureRecorder = ui.PictureRecorder();
    final ui.Canvas canvas = ui.Canvas(pictureRecorder);
    final double radius = size / 2;

    final ui.Paint paint = ui.Paint()..isAntiAlias = true;
    final ui.Path path = ui.Path()..addOval(Rect.fromCircle(center: Offset(radius, radius), radius: radius));

    canvas.clipPath(path);
    canvas.drawImageRect(
      fi.image,
      Rect.fromLTWH(0, 0, fi.image.width.toDouble(), fi.image.height.toDouble()),
      Rect.fromLTWH(0, 0, size.toDouble(), size.toDouble()),
      paint,
    );

    final ui.Image img = await pictureRecorder.endRecording().toImage(size, size);
    final ByteData? byteData = await img.toByteData(format: ui.ImageByteFormat.png);
    return byteData!.buffer.asUint8List();
  }

  Future<Uint8List> _getImageFromNetwork(String url) async {
    final http.Response response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      return response.bodyBytes;
    } else {
      throw Exception("Failed to load image");
    }
  }

  Future<void> _fetchLocationAndUpdate() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        _showError("Location services are disabled.");
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          _showError("Location permissions are denied.");
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        _showError("Location permissions are permanently denied.");
        return;
      }

      Position position = await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);

      // Reverse geocode
      String locationName = "Unknown Location";
      try {
        List<Placemark> placemarks = await placemarkFromCoordinates(position.latitude, position.longitude);
        if (placemarks.isNotEmpty) {
          final Placemark place = placemarks.first;
          locationName = "${place.locality ?? place.subAdministrativeArea ?? ''}, ${place.country ?? ''}";
        }
      } catch (e) {
        locationName = "Unknown";
      }

      // Now update everything
      setState(() {
        myCurrentPosition = LatLng(position.latitude, position.longitude);
        searchedLocationName = locationName;
        distanceInKm = _calculateDistance(
            auraqLocation.latitude, auraqLocation.longitude,
            position.latitude, position.longitude);
        _updateMarkers();
        isLoadingLocation = false;
      });

      _moveToLocation(position.latitude, position.longitude);

    } catch (e) {
      _showError("Error fetching location: $e");
    }
  }

  Future<void> _searchLocation() async {
    String query = _searchController.text.trim();
    if (query.isNotEmpty) {
      try {
        List<Location> locations = await locationFromAddress(query);
        if (locations.isNotEmpty) {
          Location location = locations.first;
          setState(() {
            myCurrentPosition = LatLng(location.latitude, location.longitude);
            searchedLocationName = query;
            distanceInKm = _calculateDistance(
                auraqLocation.latitude, auraqLocation.longitude,
                location.latitude, location.longitude);
            _updateMarkers();
          });
          _moveToLocation(location.latitude, location.longitude);
        } else {
          _showError("No location found.");
        }
      } catch (e) {
        _showError("Error finding location: $e");
      }
    }
  }

  void _updateMarkers() {
    _markers.clear();
    _markers.add(
      Marker(
        markerId: MarkerId("user_location"),
        position: myCurrentPosition,
        icon: customIcon ?? BitmapDescriptor.defaultMarker,
        infoWindow: InfoWindow(
          title: widget.userModel.fullname,
          snippet: "User's Location",
        ),
      ),
    );
  }

  double _calculateDistance(double lat1, double lon1, double lat2, double lon2) {
    const double R = 6371;
    double dLat = _degToRad(lat2 - lat1);
    double dLon = _degToRad(lon2 - lon1);
    double a = sin(dLat / 2) * sin(dLat / 2) +
        cos(_degToRad(lat1)) * cos(_degToRad(lat2)) *
            sin(dLon / 2) * sin(dLon / 2);
    double c = 2 * atan2(sqrt(a), sqrt(1 - a));
    return R * c;
  }

  double _degToRad(double deg) {
    return deg * (pi / 180);
  }

  void _moveToLocation(double latitude, double longitude) {
    _mapController.animateCamera(
      CameraUpdate.newCameraPosition(
        CameraPosition(
          target: LatLng(latitude, longitude),
          zoom: 15.0,
        ),
      ),
    );
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          GoogleMap(
            onMapCreated: (controller) => _mapController = controller,
            initialCameraPosition: CameraPosition(
              target: myCurrentPosition,
              zoom: 15.0,
            ),
            markers: _markers,
          ),
          Positioned(
            top: 30,
            left: 16,
            right: 16,
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 7, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Icon(Icons.arrow_back, color: Colors.black, size: 24),
                  ),
                  SizedBox(width: 10),
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.blue,
                    backgroundImage: NetworkImage(widget.userModel.profilepic!),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(widget.userModel.fullname!, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        Text(
                            isLoadingLocation
                                ? "Getting current location..."
                                : "Location: $searchedLocationName",
                            style: TextStyle(fontSize: 12)),
                        Text(
                            "Distance from Auraq Publications: ${distanceInKm.toStringAsFixed(0)} km",
                            style: TextStyle(fontSize: 12)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            top: 110,
            left: 16,
            right: 16,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Card(
                elevation: 4,
                color: Colors.white,
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                      suffixIcon: IconButton(
                        onPressed: _searchLocation,
                        icon: Image.asset(
                          "assets/images/google_icon.png",
                          width: 20,
                          height: 20,
                        ),
                      ),
                      hintText: 'Enter area name',
                      hintStyle: TextStyle(color: Colors.grey),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
  