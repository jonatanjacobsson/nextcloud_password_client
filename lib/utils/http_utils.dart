// Dart imports:
import 'dart:convert';
import 'dart:io';

// Package imports:
import 'package:http/http.dart' as http;
import 'package:http/io_client.dart';
import 'package:url_launcher/url_launcher_string.dart';

class HttpUtils {

  static final HttpUtils _httpUtils = HttpUtils._internal();
  int? _status = 0;
  bool? _result = false;
  bool? _isUrlValid = false;
  String _url = '';
  String _userName = '';
  String _password = '';
  String _session = '';

  factory HttpUtils() => _httpUtils;

  HttpUtils._internal();

  /// Strip a trailing slash and a duplicated protocol so we never request
  /// `https://host//index.php/...` (Nextcloud then 301s to `/index.php`,
  /// which is a second full PHP bootstrap of the same vault dump).
  static String normalizeServerUrl(String url) {
    var normalized = url.trim();
    if (normalized.startsWith('https://https://')) {
      normalized = normalized.substring('https://'.length);
    } else if (normalized.startsWith('https://http://')) {
      normalized = normalized.substring('https://'.length);
    }
    while (normalized.endsWith('/')) {
      normalized = normalized.substring(0, normalized.length - 1);
    }
    return normalized;
  }

  void setLoginData(String url, String username, String password, String session) {

    _url = normalizeServerUrl(url);
    _userName = username;
    _password = password;
    _session = session;
  
  }

  void setCredentials({
    required String url,
    required String username,
    required String password,
  }) {
    _url = normalizeServerUrl(url);
    _userName = username;
    _password = password;
  }

  Uri _requestUri(String path) {
    final suffix = path.startsWith('/') ? path : '/$path';
    return Uri.parse('$_url$suffix');
  }

  http.Response _rememberSession(http.Response response) {
    final session = response.headers['x-api-session'];
    if (session != null && session.isNotEmpty) {
      _session = session;
    }
    return response;
  }

  static bool _certificateCheck(
    X509Certificate cert, 
    String host, 
    int port) => true;

  final IOClient _client = IOClient(HttpClient()
    ..badCertificateCallback = _certificateCheck
    ..maxConnectionsPerHost = 1);

  Future<bool?> checkConn(String url) async {
  
    if (url.isNotEmpty) {
  
      await _client.get(Uri.parse(url)).then((response) async {
  
        _status = response.statusCode;
  
        if (_status == null) {
  
          _result = false;
  
          return false;
  
        } else {
  
          _result = _status == 200;
          _status = null;
  
          return _result;
  
        }
  
      }).onError((dynamic error, stackTrace) {
        
        _status = null;
        _result = null;
        
        return _result;
      
      });
    
    }
    
    if (_status == null && (_result == false || _result == null)) {
    
      _isUrlValid = false;
      return false;
    
    } else {
    
      _isUrlValid = _result;
      _status = null;
      _result = null;
      return _isUrlValid;
    
    }
  
  }

  Future<http.Response> httpGet(String uri) async {
  
    return _rememberSession(await _client.get(
      _requestUri(uri),
      headers: _getHeaders()
    ));
  
  }

  Future<http.Response> httpPostWithoutHeader(String uri, {String? body}) async {
  
    return _client.post(
      Uri.parse(uri),
      body: body
    );
  
  }

  Future<http.Response> httpPost(String uri, {String? body}) async {
  
    return _rememberSession(await _client.post(
      _requestUri(uri),
      headers: _getHeaders(),
      body: body
    ));
  
  }

  Future<http.Response> httpDelete(String uri, {String? body}) async {
  
    return _rememberSession(await _client.delete(
      _requestUri(uri),
      headers: _getHeaders(),
      body: body
    ));
  
  }

  Future<http.Response> httpUpdate(String uri, {String? body}) async {
    
    return _rememberSession(await _client.patch(
      _requestUri(uri),
      headers: _getHeaders(),
      body: body
    ));
  
  }

  Map<String, String> _getHeaders({bool contentType = true}) {
  
    final basicAuth =
        'Basic ${base64Encode(utf8.encode('$_userName:$_password'))}';
  
    Map<String, String> headers = {
      'OCS-APIRequest': 'true',
      'authorization': basicAuth,
      if (_session != '') 'x-api-session': _session,
      if (contentType) 'Content-Type': 'application/json',
      if (contentType) 'accept': 'application/json'
  
    };
  
    return headers;
  
  }

  void openUrl(String url) async {

    await canLaunchUrlString(url)
        ? await launchUrlString(url)
        : throw 'Could not launch $url';
  
  }

  Future<http.Response> httpGetFavIcon( String uri) async {
    
    String url = _requestUri(uri).toString();
    url = url.replaceFirst('https://', 'https://$_userName:$_password@');
    
    return _rememberSession(await _client.get(
      Uri.parse(url),
      headers: _getHeaders()
    ));
  
  }

}
