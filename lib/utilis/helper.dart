import 'package:connectivity_plus/connectivity_plus.dart';

Future<bool> isConnected() async {
  var connectivityResult = await (Connectivity().checkConnectivity());
  // If the list contains 'none', there is no internet
  if (connectivityResult.contains(ConnectivityResult.none)) {
    return false;
  }
  return true;
}