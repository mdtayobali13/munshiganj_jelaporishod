import 'dart:convert';
import 'dart:developer';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;

import '../api_confiq.dart';
import '../models/setting_model.dart';

class AppConfigService extends GetxService {
  static const String _cacheKey = 'cached_app_setting_v1';
  static const String defaultAppName = 'Mymensingh City Corporation';
  static const String defaultSlogan = 'গণতন্ত্র • উন্নয়ন • সমৃদ্ধি';

  final _storage = GetStorage();
  final setting = MarketView().obs;
  final isLoadedFromServer = false.obs;

  static AppConfigService get to => Get.isRegistered<AppConfigService>()
      ? Get.find<AppConfigService>()
      : Get.put(AppConfigService(), permanent: true);

  @override
  void onInit() {
    super.onInit();
    loadCached();
  }

  void loadCached() {
    try {
      final cached = _storage.read<Map<dynamic, dynamic>>(_cacheKey);
      if (cached != null) {
        setting.value = MarketView.fromJson(Map<String, dynamic>.from(cached));
      }
    } catch (e) {
      log('Failed to read cached app setting: $e');
    }
  }

  Future<void> refreshSettings() async {
    try {
      final response = await http
          .get(
            Uri.parse(ApiConfig.marketSettings),
            headers: const {'Accept': 'application/json'},
          )
          .timeout(const Duration(seconds: 15));

      if (response.statusCode != 200) return;

      final decoded = jsonDecode(utf8.decode(response.bodyBytes));
      Map<String, dynamic>? dataMap;
      if (decoded is Map<String, dynamic>) {
        if (decoded['status'] == true && decoded['data'] is Map<String, dynamic>) {
          dataMap = decoded['data'] as Map<String, dynamic>;
        } else if (decoded['data'] is Map<String, dynamic>) {
          dataMap = decoded['data'] as Map<String, dynamic>;
        } else if (decoded.containsKey('name') || decoded.containsKey('logo')) {
          dataMap = decoded;
        }
      }

      if (dataMap != null) {
        final parsed = MarketView.fromJson(dataMap);
        setting.value = parsed;
        isLoadedFromServer.value = true;
        await _storage.write(_cacheKey, parsed.toJson());
      }
    } catch (e) {
      log('Failed to refresh dynamic app settings: $e');
    }
  }

  String _cleanText(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty || trimmed.toLowerCase() == 'null') return '';
    return trimmed;
  }

  String _resolveStorageUrl(String? rawPath) {
    final cleaned = _cleanText(rawPath);
    if (cleaned.isEmpty) return '';
    if (cleaned.startsWith('http://') || cleaned.startsWith('https://')) {
      return cleaned;
    }
    final base = _cleanText(setting.value.headerurl).isNotEmpty
        ? _cleanText(setting.value.headerurl).replaceAll(RegExp(r'/+$'), '')
        : ApiConfig.imageBaseUrl;
    final normalized = cleaned.replaceFirst(RegExp(r'^/+'), '');
    if (normalized.startsWith('public/storage/') || normalized.startsWith('storage/')) {
      return '$base/$normalized';
    }
    return '$base/public/storage/$normalized';
  }

  String get appName {
    final name = _cleanText(setting.value.name);
    if (name.isNotEmpty) return name;
    final address = _cleanText(setting.value.address);
    if (address.isNotEmpty) return address;
    return defaultAppName;
  }

  String get appSlogan {
    final slogan = _cleanText(setting.value.slogan);
    final name = _cleanText(setting.value.name);
    if (slogan.isNotEmpty && slogan != name) return slogan;
    final address = _cleanText(setting.value.address);
    if (address.isNotEmpty && address != name) return address;
    return defaultSlogan;
  }

  String? get logoUrl {
    final url = _resolveStorageUrl(setting.value.logo);
    return url.isEmpty ? null : url;
  }

  String? get bannerUrl {
    final url = _resolveStorageUrl(setting.value.bannar);
    return url.isEmpty ? null : url;
  }

  int? get splashCount => setting.value.splashCount;

  /// Loads dynamic logo bytes for PDF invoices, falling back to bundled asset.
  Future<Uint8List> loadLogoBytes() async {
    final url = logoUrl;
    if (url != null) {
      try {
        final response = await http
            .get(Uri.parse(url))
            .timeout(const Duration(seconds: 10));
        if (response.statusCode == 200 && response.bodyBytes.isNotEmpty) {
          return response.bodyBytes;
        }
      } catch (e) {
        log('Failed to download dynamic logo for PDF: $e');
      }
    }
    final data = await rootBundle.load('assets/logo.png');
    return data.buffer.asUint8List();
  }
}

/// Renders the dynamic organization logo from `/api/common/setting`
/// with automatic caching and fallback to `assets/logo.png`.
class DynamicAppLogo extends StatelessWidget {
  final double size;
  final BoxFit fit;

  const DynamicAppLogo({
    super.key,
    required this.size,
    this.fit = BoxFit.cover,
  });

  @override
  Widget build(BuildContext context) {
    final config = AppConfigService.to;
    return Obx(() {
      final url = config.logoUrl;
      if (url == null) {
        return Image.asset(
          'assets/logo.png',
          width: size,
          height: size,
          fit: fit,
        );
      }

      return CachedNetworkImage(
        imageUrl: url,
        width: size,
        height: size,
        fit: fit,
        placeholder: (context, _) => Image.asset(
          'assets/logo.png',
          width: size,
          height: size,
          fit: fit,
        ),
        errorWidget: (context, _, _) => Image.asset(
          'assets/logo.png',
          width: size,
          height: size,
          fit: fit,
        ),
      );
    });
  }
}
