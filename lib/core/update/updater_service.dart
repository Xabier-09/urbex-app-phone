import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:package_info_plus/package_info_plus.dart';
import 'package:path_provider/path_provider.dart';

class UpdaterService {
  static const MethodChannel _channel = MethodChannel('com.example.urbex/updater');

  static const String _owner = 'Xabier-09';
  static const String _repo = 'urbex-app-phone';
  static const String _assetName = 'urbex-release.apk';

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

  Future<void> checkAndUpdate() async {
    if (_githubToken.isEmpty) {
      throw Exception('Missing GitHub token');
    }

    final currentVersion = await _getCurrentVersion();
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
