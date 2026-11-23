import 'dart:async';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../../../../main.dart';
import '../../../data/models/officer_model.dart';
import '../../../data/providers/common_provider.dart';
import '../../../data/services/app_config_service.dart';
import '../../../routes/app_pages.dart';
import '../../../theme/app_colors.dart';
import '../../login/views/officers_section.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView>
    with SingleTickerProviderStateMixin, CommonProvider {
  static const String _officersCacheKey = 'cached_officers_v1';
  static const Duration _introDuration = Duration(seconds: 5);
  static const Duration _officerSlideDuration = Duration(seconds: 5);

  final _storage = GetStorage();
  final _appConfig = AppConfigService.to;

  late final AnimationController _animController;
  late final Animation<double> _fadeAnimation;

  List<Officer> _allOfficers = [];
  bool _isLoading = false;
  bool _isFreshLoaded = false;
  String? _errorMessage;
  bool _showOfficerCards = false;
  bool _hasNavigated = false;
  Timer? _introTimer;
  Timer? _errorFallbackTimer;
  Completer<void>? _freshFetchCompleter;

  List<Officer> get _visibleOfficers {
    final limit = _appConfig.splashCount;
    if (limit == null) return _allOfficers;
    if (limit <= 0) return const [];
    if (_allOfficers.length <= limit) return _allOfficers;
    return _allOfficers.take(limit).toList();
  }

  @override
  void initState() {
    super.initState();
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
    );

    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _animController,
      curve: Curves.easeOut,
    );
    _animController.forward();

    _loadCachedOfficers();
    _loadSplashData();

    // Phase 1: Show full-screen building + dynamic logo & name cleanly for 5 seconds,
    // then transition to Phase 2 (centered officer cards, 5 seconds each).
    _introTimer = Timer(_introDuration, _onIntroFinished);
  }

  Future<void> _onIntroFinished() async {
    if (!mounted || _hasNavigated) return;

    if (!_isFreshLoaded && _freshFetchCompleter != null) {
      await _freshFetchCompleter!.future.timeout(
        const Duration(milliseconds: 1500),
        onTimeout: () {},
      );
      if (!mounted || _hasNavigated) return;
    }

    final officersToShow = _visibleOfficers;
    if (!_isLoading && officersToShow.isEmpty && _errorMessage == null) {
      _navigateNext();
      return;
    }

    setState(() {
      _showOfficerCards = true;
    });

    if (officersToShow.isEmpty && _errorMessage != null) {
      _scheduleErrorFallback();
    }
  }

  void _scheduleErrorFallback() {
    _errorFallbackTimer?.cancel();
    _errorFallbackTimer = Timer(const Duration(seconds: 5), () {
      if (_visibleOfficers.isEmpty) {
        _navigateNext();
      }
    });
  }

  void _loadCachedOfficers() {
    try {
      final cached = _storage.read<List<dynamic>>(_officersCacheKey);
      if (cached != null && cached.isNotEmpty) {
        final parsed = cached
            .whereType<Map>()
            .map((item) => Officer.fromJson(Map<String, dynamic>.from(item)))
            .toList();
        if (parsed.isNotEmpty) {
          _allOfficers = parsed;
        }
      }
    } catch (e) {
      log('Splash cache load failed: $e');
    }
  }

  Future<void> _loadSplashData() async {
    _errorFallbackTimer?.cancel();
    _freshFetchCompleter = Completer<void>();
    if (_allOfficers.isEmpty) {
      setState(() {
        _isLoading = true;
        _errorMessage = null;
      });
    } else {
      setState(() => _errorMessage = null);
    }

    try {
      final results = await Future.wait<dynamic>([
        _appConfig.refreshSettings(),
        fetchOfficers(),
      ]);
      final fetched = results[1] as List<Officer>;
      await _storage.write(
        _officersCacheKey,
        fetched.map((o) => o.toJson()).toList(),
      );
      _isFreshLoaded = true;
      if (!(_freshFetchCompleter?.isCompleted ?? true)) {
        _freshFetchCompleter?.complete();
      }
      if (!mounted) return;
      setState(() {
        _allOfficers = fetched;
        _isLoading = false;
        _errorMessage = null;
      });

      if (_showOfficerCards && _visibleOfficers.isEmpty) {
        _navigateNext();
      }
    } catch (e) {
      log('Splash data fetch failed: $e');
      if (!(_freshFetchCompleter?.isCompleted ?? true)) {
        _freshFetchCompleter?.complete();
      }
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        if (_allOfficers.isEmpty) {
          _errorMessage = 'কর্মকর্তাদের তথ্য লোড করা যায়নি';
        }
      });
      if (_showOfficerCards && _visibleOfficers.isEmpty) {
        _scheduleErrorFallback();
      }
    }
  }

  void _navigateNext() {
    if (_hasNavigated || !mounted) return;
    _hasNavigated = true;
    _introTimer?.cancel();
    _errorFallbackTimer?.cancel();

    final initFlag = pref.getInt('initScreen');
    final savedUserType = pref.getString('user_type');

    final String nextRoute = (initFlag == null || initFlag != 1)
        ? Routes.LOGIN
        : (savedUserType == 'customer'
            ? Routes.CUSTOMER_HOME
            : Routes.ADMIN_HOME);

    Get.offAllNamed(nextRoute);
  }

  @override
  void dispose() {
    _introTimer?.cancel();
    _errorFallbackTimer?.cancel();
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          FadeTransition(
            opacity: _fadeAnimation,
            child: Image.asset(
              'assets/images/office_building_full.jpg',
              width: double.infinity,
              height: double.infinity,
              fit: BoxFit.cover,
              alignment: Alignment.center,
            ),
          ),
          IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: const [0.0, 0.30, 0.78, 1.0],
                  colors: [
                    Colors.black.withValues(alpha: 0.28),
                    Colors.transparent,
                    Colors.transparent,
                    Colors.black.withValues(alpha: 0.22),
                  ],
                ),
              ),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                AnimatedPadding(
                  duration: const Duration(milliseconds: 550),
                  curve: Curves.easeOutCubic,
                  padding: EdgeInsets.only(
                    top: _showOfficerCards ? 16 : 26,
                    left: 20,
                    right: 20,
                  ),
                  child: FadeTransition(
                    opacity: _fadeAnimation,
                    child: Obx(
                      () => Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 550),
                            curve: Curves.easeOutCubic,
                            padding: const EdgeInsets.all(5),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white,
                              border: Border.all(
                                color: AppColors.gold.shade400,
                                width: 2.5,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.22),
                                  blurRadius: 18,
                                  offset: const Offset(0, 6),
                                ),
                              ],
                            ),
                            child: ClipOval(
                              child: DynamicAppLogo(
                                size: _showOfficerCards ? 86 : 112,
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            _appConfig.appName,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontFamily: 'HindSiliguri',
                              fontSize: _showOfficerCards ? 22 : 26,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                              height: 1.2,
                              shadows: const [
                                Shadow(
                                  color: Colors.black54,
                                  blurRadius: 10,
                                  offset: Offset(0, 2),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            _appConfig.appSlogan,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontFamily: 'HindSiliguri',
                              fontSize: 13.5,
                              fontWeight: FontWeight.w500,
                              color: Color(0xFFF3F8F6),
                              letterSpacing: 0.5,
                              shadows: [
                                Shadow(
                                  color: Colors.black54,
                                  blurRadius: 6,
                                  offset: Offset(0, 1),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // Centered Officer Showcase Card (appears after 5 seconds)
                Expanded(
                  child: Center(
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 600),
                      switchInCurve: Curves.easeOutCubic,
                      switchOutCurve: Curves.easeIn,
                      transitionBuilder: (child, animation) {
                        return FadeTransition(
                          opacity: animation,
                          child: ScaleTransition(
                            scale: Tween<double>(begin: 0.92, end: 1.0)
                                .animate(animation),
                            child: child,
                          ),
                        );
                      },
                      child: _showOfficerCards
                          ? Obx(
                              () => OfficerSliderCard(
                                key: const ValueKey('officers_phase'),
                                officers: _visibleOfficers,
                                isLoading: _isLoading,
                                errorMessage: _errorMessage,
                                onRetry: _loadSplashData,
                                slideInterval: _officerSlideDuration,
                                onCycleCompleted: _navigateNext,
                              ),
                            )
                          : const SizedBox.shrink(
                              key: ValueKey('intro_phase'),
                            ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
