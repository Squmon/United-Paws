import 'package:geolocator/geolocator.dart';

class Location {
  double lat;
  double long;
  Location(this.lat, this.long);
}

class GeoLoc {
  Future<Location> getCurrentLocation() {
    return Geolocator.getCurrentPosition()
        .then((value) => Location(value.latitude, value.longitude))
        .catchError(() => Location(0, 0));
  }

  Future<bool> checkPermission() {
    return Geolocator.checkPermission()
        .then((value) =>
            value == LocationPermission.always ||
            value == LocationPermission.whileInUse)
        .catchError(() => false);
  }

  Future<bool> requestPermission() {
    return Geolocator.requestPermission()
        .then((value) =>
            value == LocationPermission.always ||
            value == LocationPermission.whileInUse)
        .catchError(() => false);
  }
}
