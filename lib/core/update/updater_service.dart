import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:package_info_plus/package_info_plus.dart';
import 'package:path_provider/path_provider.dart';

class UpdaterService {
  static const MethodChannel _channel = MethodChannel('com.urbex.app/updater');

  // If set, the app uses your own website for updates instead of GitHub.
  // Example: --dart-define=UPDATE_BASE_URL=https://tudominio.com/updates
  static const String _updateBaseUrl =
      String.fromEnvironment('UPDATE_BASE_URL', defaultValue: '');

  // Optional token for your own update endpoint (only if your server expects it).
  // IMPORTANT: embedding secrets in a public APK is not secure. Prefer server-side auth.
  static const String _updateToken =
      String.fromEnvironment('UPDATE_TOKEN', defaultValue: '');

  static const String _owner = 'Xabier-09';
  static const String _repo = 'urbex-app-phone';
  static const String _assetName = 'urbex-app.apk';

  // IMPORTANT: do not hardcode secrets in production binaries.
  // Use --dart-define=GITHUB_TOKEN=... or a secure runtime source.
  static const String _githubToken = String.fromEnvironment('GITHUB_TOKEN', defaultValue: '');

  Future<void> checkForUpdatesSilently() async {
    try {
      await checkAndUpdate();
    } catch (_) {
      // Basic error handling; avoid crashing on startup.
    }
  }

  Future<UpdateInfo?> checkForUpdate() async {
    final currentVersion = await _getCurrentVersion();

    if (_updateBaseUrl.isNotEmpty) {
      final latest = await _fetchLatestFromWebsite();
      if (!_isNewer(latest.version, currentVersion)) return null;
      return UpdateInfo(currentVersion: currentVersion, latestVersion: latest.version);
    }

    if (_githubToken.isEmpty) {
      throw Exception('Missing GitHub token');
    }

    final latest = await _fetchLatestRelease();
    if (!_isNewer(latest.tagName, currentVersion)) return null;
    return UpdateInfo(currentVersion: currentVersion, latestVersion: latest.tagName);
  }

  Future<void> checkAndUpdate() async {
    final currentVersion = await _getCurrentVersion();

    if (_updateBaseUrl.isNotEmpty) {
      final latest = await _fetchLatestFromWebsite();
      if (!_isNewer(latest.version, currentVersion)) {
        return;
      }
      final apkFile = await _downloadDirect(latest.apkUrl, _websiteHeaders());
      await _channel.invokeMethod('installApk', {'path': apkFile.path});
      return;
    }

    if (_githubToken.isEmpty) {
      throw Exception('Missing GitHub token');
    }

    final latest = await _fetchLatestRelease();
    if (!_isNewer(latest.tagName, currentVersion)) {
      return;
    }

    final apkFile = await _downloadAsset(latest.assetApiUrl);
    // Launch native installer. Android may require user to allow unknown sources.
    await _channel.invokeMethod('installApk', {'path': apkFile.path});
  }

  Future<String> _getCurrentVersion() async {
    final info = await PackageInfo.fromPlatform();
    return info.version;
  }

  Future<_ReleaseInfo> _fetchLatestRelease() async {
    final uri = Uri.https('api.github.com', '/repos/$_owner/$_repo/releases/latest');
    final res = await http.get(uri, headers: _jsonHeaders());

    if (res.statusCode != 200) {
      throw Exception('Failed to get latest release (${res.statusCode})');
    }

    final jsonMap = jsonDecode(res.body) as Map<String, dynamic>;
    final tag = (jsonMap['tag_name'] as String?) ?? '';
    final assets = (jsonMap['assets'] as List<dynamic>? ?? <dynamic>[])
        .cast<Map<String, dynamic>>();

    final asset = assets.firstWhere(
      (a) => a['name'] == _assetName,
      orElse: () => <String, dynamic>{},
    );

    final assetApiUrl = asset['url'] as String?;

    if (tag.isEmpty || assetApiUrl == null || assetApiUrl.isEmpty) {
      throw Exception('Release or asset not found');
    }

    return _ReleaseInfo(
      tagName: _normalizeTag(tag),
      assetApiUrl: assetApiUrl,
    );
  }

  Future<File> _downloadAsset(String assetApiUrl) async {
    final tempDir = await getTemporaryDirectory();
    final outFile = File('${tempDir.path}/$_assetName');

    final req = http.Request('GET', Uri.parse(assetApiUrl));
    req.headers.addAll(_downloadHeaders());

    final res = await req.send();
    if (res.statusCode != 200) {
      throw Exception('Download failed (${res.statusCode})');
    }

    final sink = outFile.openWrite();
    await res.stream.pipe(sink);
    await sink.flush();
    await sink.close();

    return outFile;
  }

  Future<_WebsiteInfo> _fetchLatestFromWebsite() async {
    final url = _joinUrl(_updateBaseUrl, 'latest');
    final res = await http.get(Uri.parse(url), headers: _websiteHeaders());
    if (res.statusCode != 200) {
      throw Exception('Failed to get update info (${res.statusCode})');
    }

    final jsonMap = jsonDecode(res.body) as Map<String, dynamic>;
    final version = (jsonMap['version'] as String?) ?? '';
    final apkUrl =
        (jsonMap['apk_url'] as String?) ?? _joinUrl(_updateBaseUrl, 'download');

    if (version.isEmpty || apkUrl.isEmpty) {
      throw Exception('Update info is incomplete');
    }

    return _WebsiteInfo(version: version, apkUrl: apkUrl);
  }

  Future<File> _downloadDirect(String url, Map<String, String> headers) async {
    final tempDir = await getTemporaryDirectory();
    final outFile = File('${tempDir.path}/$_assetName');

    final req = http.Request('GET', Uri.parse(url));
    req.headers.addAll(headers);

    final res = await req.send();
    if (res.statusCode != 200) {
      throw Exception('Download failed (${res.statusCode})');
    }

    final sink = outFile.openWrite();
    await res.stream.pipe(sink);
    await sink.flush();
    await sink.close();

    return outFile;
  }

  Map<String, String> _jsonHeaders() => <String, String>{
        'Authorization': 'token $_githubToken',
        'Accept': 'application/vnd.github+json',
        'X-GitHub-Api-Version': '2022-11-28',
      };

  Map<String, String> _downloadHeaders() => <String, String>{
        'Authorization': 'token $_githubToken',
        'Accept': 'application/octet-stream',
        'X-GitHub-Api-Version': '2022-11-28',
      };

  Map<String, String> _websiteHeaders() {
    if (_updateToken.isEmpty) return <String, String>{};
    return <String, String>{'Authorization': 'Bearer $_updateToken'};
  }

  String _joinUrl(String base, String path) {
    if (base.endsWith('/')) return '$base$path';
    return '$base/$path';
  }

  String _normalizeTag(String tag) {
    return tag.startsWith('v') ? tag.substring(1) : tag;
  }

  bool _isNewer(String latest, String current) {
    final l = _parseVersion(latest);
    final c = _parseVersion(current);
    final maxLen = l.length > c.length ? l.length : c.length;

    for (var i = 0; i < maxLen; i++) {
      final lv = i < l.length ? l[i] : 0;
      final cv = i < c.length ? c[i] : 0;
      if (lv > cv) return true;
      if (lv < cv) return false;
    }
    return false;
  }

  List<int> _parseVersion(String v) {
    return v
        .split('.')
        .map((p) => int.tryParse(p) ?? 0)
        .toList(growable: false);
  }
}

class _ReleaseInfo {
  final String tagName;
  final String assetApiUrl;

  _ReleaseInfo({required this.tagName, required this.assetApiUrl});
}

class _WebsiteInfo {
  final String version;
  final String apkUrl;

  _WebsiteInfo({required this.version, required this.apkUrl});
}

class UpdateInfo {
  final String currentVersion;
  final String latestVersion;

  UpdateInfo({required this.currentVersion, required this.latestVersion});
}
