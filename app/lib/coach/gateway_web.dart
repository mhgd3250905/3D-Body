import 'package:http/http.dart' as http;

// Browser fetch cannot distinguish a failed connection from a lost response.
http.Client gatewayClient(Uri? primary, Uri? fallback) => http.Client();
