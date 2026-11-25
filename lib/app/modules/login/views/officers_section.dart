import 'dart:async';
import 'dart:ui';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../data/models/officer_model.dart';
import '../../../theme/app_colors.dart';

/// Centered, premium auto-sliding showcase card for displaying active officers
/// on the full-screen office building Splash Screen.
class OfficerSliderCard extends StatefulWidget {
  final List<Officer> officers;
  final bool isLoading;
  final String? errorMessage;
  final VoidCallback onRetry;
  final Duration slideInterval;
  final VoidCallback? onCycleCompleted;

  const OfficerSliderCard({
    super.key,
    required this.officers,
    required this.isLoading,
    required this.errorMessage,
    required this.onRetry,
    this.slideInterval = const Duration(seconds: 5),
    this.onCycleCompleted,
  });

  @override
  State<OfficerSliderCard> createState() => _OfficerSliderCardState();
}

class _OfficerSliderCardState extends State<OfficerSliderCard>
    with SingleTickerProviderStateMixin {
  late final PageController _pageController;
  late final AnimationController _progressController;
  Timer? _autoSlideTimer;
  int _currentIndex = 0;
  bool _hasCompletedCycle = false;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 1.0);
    _progressController = AnimationController(
      vsync: this,
      duration: widget.slideInterval,
    );
    _startAutoSlide();
  }

  @override
  void didUpdateWidget(covariant OfficerSliderCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.slideInterval != widget.slideInterval) {
      _progressController.duration = widget.slideInterval;
    }
    final oldIds = oldWidget.officers.map((o) => o.id).toList();
    final newIds = widget.officers.map((o) => o.id).toList();
    final listChanged = oldIds.length != newIds.length ||
        List.generate(oldIds.length, (i) => oldIds[i] != newIds[i])
            .any((changed) => changed);

    if (listChanged) {
      _hasCompletedCycle = false;
      if (_currentIndex >= widget.officers.length) {
        _currentIndex = 0;
        if (_pageController.hasClients) {
          _pageController.jumpToPage(0);
        }
      }
      _startAutoSlide();
    }
  }

  void _restartProgress() {
    _progressController
      ..reset()
      ..forward();
  }

  void _startAutoSlide() {
    _autoSlideTimer?.cancel();
    if (widget.officers.isEmpty) {
      _progressController.stop();
      return;
    }

    _restartProgress();
    _autoSlideTimer = Timer.periodic(widget.slideInterval, (_) {
      if (!mounted || widget.officers.isEmpty) return;

      final count = widget.officers.length;
      if (count == 1) {
        if (!_hasCompletedCycle) {
          _hasCompletedCycle = true;
          widget.onCycleCompleted?.call();
        }
        return;
      }

      if (_currentIndex >= count - 1) {
        if (!_hasCompletedCycle) {
          _hasCompletedCycle = true;
          widget.onCycleCompleted?.call();
        }
      } else {
        _animateToPage(_currentIndex + 1);
      }
    });
  }

  void _animateToPage(int page) {
    if (!_pageController.hasClients) return;
    _pageController.animateToPage(
      page,
      duration: const Duration(milliseconds: 650),
      curve: Curves.easeInOutCubic,
    );
  }

  @override
  void dispose() {
    _autoSlideTimer?.cancel();
    _progressController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _launchPhone(Officer officer) async {
    final dialable = officer.dialablePhone;
    if (dialable == null || dialable.isEmpty) return;
    final uri = Uri(scheme: 'tel', path: dialable);
    try {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
      if (!launched && mounted) {
        await Clipboard.setData(ClipboardData(text: dialable));
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'ডায়ালার খোলা যায়নি। নম্বর কপি করা হয়েছে: $dialable',
              style: const TextStyle(fontFamily: 'HindSiliguri'),
            ),
            duration: const Duration(seconds: 2),
          ),
        );
      }
    } catch (_) {
      await Clipboard.setData(ClipboardData(text: dialable));
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'নম্বর কপি করা হয়েছে: $dialable',
            style: const TextStyle(fontFamily: 'HindSiliguri'),
          ),
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  Future<void> _launchEmail(String email) async {
    final trimmed = email.trim();
    if (trimmed.isEmpty) return;
    final uri = Uri(scheme: 'mailto', path: trimmed);
    try {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
      if (!launched && mounted) {
        await Clipboard.setData(ClipboardData(text: trimmed));
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'ইমেইল অ্যাপ পাওয়া যায়নি। ইমেইল কপি করা হয়েছে: $trimmed',
              style: const TextStyle(fontFamily: 'HindSiliguri'),
            ),
            duration: const Duration(seconds: 2),
          ),
        );
      }
    } catch (_) {
      await Clipboard.setData(ClipboardData(text: trimmed));
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'ইমেইল কপি করা হয়েছে: $trimmed',
            style: const TextStyle(fontFamily: 'HindSiliguri'),
          ),
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.isLoading && widget.officers.isEmpty) {
      return _buildStatusCard(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 28,
              height: 28,
              child: CircularProgressIndicator(
                strokeWidth: 2.8,
                color: AppColors.sea.shade600,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'কর্মকর্তাদের তথ্য লোড হচ্ছে...',
              style: TextStyle(
                fontFamily: 'HindSiliguri',
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: Color(0xFF0E2A20),
              ),
            ),
          ],
        ),
      );
    }

    if (widget.officers.isEmpty && widget.errorMessage != null) {
      return _buildStatusCard(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.cloud_off_rounded, color: Colors.red.shade400, size: 34),
            const SizedBox(height: 8),
            Text(
              widget.errorMessage!,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontFamily: 'HindSiliguri',
                fontSize: 14,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: widget.onRetry,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.sea.shade600,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 9),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              icon: const Icon(Icons.refresh_rounded, size: 17),
              label: const Text(
                'পুনরায় চেষ্টা করুন',
                style: TextStyle(
                  fontFamily: 'HindSiliguri',
                  fontSize: 13.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      );
    }

    if (widget.officers.isEmpty) {
      return const SizedBox.shrink();
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final double cardHeight = constraints.maxHeight.isFinite
            ? constraints.maxHeight.clamp(340.0, 438.0).toDouble()
            : 432.0;

        return SizedBox(
          height: cardHeight,
          child: NotificationListener<ScrollStartNotification>(
            onNotification: (notification) {
              if (notification.dragDetails != null) {
                _startAutoSlide();
              }
              return false;
            },
            child: PageView.builder(
              controller: _pageController,
              physics: widget.officers.length <= 1
                  ? const NeverScrollableScrollPhysics()
                  : const BouncingScrollPhysics(),
              itemCount: widget.officers.length,
              onPageChanged: (index) {
                setState(() => _currentIndex = index);
                _restartProgress();
              },
              itemBuilder: (context, index) {
                final officer = widget.officers[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 22,
                    vertical: 10,
                  ),
                  child: _OfficerShowcaseCard(
                    officer: officer,
                    isFeatured: index == 0,
                    progressAnimation: _progressController,
                    onCall: () => _launchPhone(officer),
                    onEmail: officer.hasEmail
                        ? () => _launchEmail(officer.email!)
                        : null,
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }

  Widget _buildStatusCard({required Widget child}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(26),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 26),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.92),
              borderRadius: BorderRadius.circular(26),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.85),
                width: 1.4,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.22),
                  blurRadius: 22,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}

class _OfficerShowcaseCard extends StatelessWidget {
  final Officer officer;
  final bool isFeatured;
  final Animation<double> progressAnimation;
  final VoidCallback onCall;
  final VoidCallback? onEmail;

  const _OfficerShowcaseCard({
    required this.officer,
    required this.isFeatured,
    required this.progressAnimation,
    required this.onCall,
    this.onEmail,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF00291B).withValues(alpha: 0.34),
            blurRadius: 28,
            spreadRadius: 1,
            offset: const Offset(0, 14),
          ),
          BoxShadow(
            color: AppColors.gold.shade400.withValues(alpha: isFeatured ? 0.2 : 0.08),
            blurRadius: 16,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.white.withValues(alpha: 0.96),
                  const Color(0xFFF3FAF7).withValues(alpha: 0.94),
                ],
              ),
              borderRadius: BorderRadius.circular(28),
              border: Border.all(
                color: isFeatured
                    ? AppColors.gold.shade400.withValues(alpha: 0.9)
                    : Colors.white.withValues(alpha: 0.9),
                width: 1.6,
              ),
            ),
            child: Column(
              children: [
                // Curved royal emerald banner + decorative rings + overlapping portrait
                Stack(
                  alignment: Alignment.bottomCenter,
                  children: [
                    Column(
                      children: [
                        ClipPath(
                          clipper: _CurvedHeaderClipper(),
                          child: Container(
                            height: 92,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: isFeatured
                                    ? const [
                                        Color(0xFF003B27),
                                        Color(0xFF006A4E),
                                        Color(0xFF148F6B),
                                      ]
                                    : const [
                                        Color(0xFF004832),
                                        Color(0xFF006A4E),
                                        Color(0xFF1B9672),
                                      ],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                            ),
                            child: Stack(
                              children: [
                                Positioned(
                                  top: -28,
                                  left: -24,
                                  child: _DecorCircle(
                                    size: 104,
                                    color: Colors.white.withValues(alpha: 0.08),
                                  ),
                                ),
                                Positioned(
                                  top: -18,
                                  right: -20,
                                  child: _DecorCircle(
                                    size: 92,
                                    color: AppColors.gold.shade300
                                        .withValues(alpha: 0.14),
                                  ),
                                ),
                                Positioned(
                                  bottom: 12,
                                  right: 48,
                                  child: _DecorCircle(
                                    size: 36,
                                    color: Colors.white.withValues(alpha: 0.06),
                                  ),
                                ),
                                // Subtle gold top sheen strip
                                Positioned(
                                  top: 0,
                                  left: 0,
                                  right: 0,
                                  height: 3,
                                  child: DecoratedBox(
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        colors: [
                                          AppColors.gold.shade300
                                              .withValues(alpha: 0.2),
                                          AppColors.gold.shade300,
                                          AppColors.gold.shade500,
                                          AppColors.gold.shade300
                                              .withValues(alpha: 0.2),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 44),
                      ],
                    ),
                    // Layered royal gold-framed portrait avatar
                    Container(
                      padding: const EdgeInsets.all(3.2),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          colors: isFeatured
                              ? const [
                                  Color(0xFFFDE68A),
                                  Color(0xFFF59E0B),
                                  Color(0xFFB45309),
                                ]
                              : const [
                                  Color(0xFF80CBB3),
                                  Color(0xFF006A4E),
                                  Color(0xFFF59E0B),
                                ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF003B27).withValues(alpha: 0.26),
                            blurRadius: 16,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: Container(
                        padding: const EdgeInsets.all(3),
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                        ),
                        child: _OfficerAvatar(
                          officer: officer,
                          size: 90,
                          fontSize: 32,
                        ),
                      ),
                    ),
                  ],
                ),

                // Officer Details Body
                Expanded(
                  child: Center(
                    child: SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      padding: const EdgeInsets.fromLTRB(18, 10, 18, 16),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            officer.name,
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontFamily: 'HindSiliguri',
                              fontSize: 19.5,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF0B281F),
                              height: 1.22,
                            ),
                          ),
                          if (officer.designation.isNotEmpty) ...[
                            const SizedBox(height: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 5,
                              ),
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: isFeatured
                                      ? const [
                                          Color(0xFFFEF3C7),
                                          Color(0xFFFDE68A),
                                        ]
                                      : const [
                                          Color(0xFFE0F2EC),
                                          Color(0xFFD0ECE2),
                                        ],
                                ),
                                borderRadius: BorderRadius.circular(24),
                                border: Border.all(
                                  color: isFeatured
                                      ? AppColors.gold.shade400
                                      : AppColors.sea.shade200,
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    isFeatured
                                        ? Icons.workspace_premium_rounded
                                        : Icons.verified_rounded,
                                    size: 15,
                                    color: isFeatured
                                        ? AppColors.gold.shade800
                                        : AppColors.sea.shade700,
                                  ),
                                  const SizedBox(width: 6),
                                  Flexible(
                                    child: Text(
                                      officer.designation,
                                      textAlign: TextAlign.center,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontFamily: 'HindSiliguri',
                                        fontSize: 13.5,
                                        fontWeight: FontWeight.w700,
                                        color: isFeatured
                                            ? AppColors.gold.shade900
                                            : AppColors.sea.shade800,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                          if (officer.hasPhone || officer.hasEmail) ...[
                            const SizedBox(height: 10),
                            _OrnamentalDivider(isFeatured: isFeatured),
                            const SizedBox(height: 10),
                            Wrap(
                              alignment: WrapAlignment.center,
                              spacing: 10,
                              runSpacing: 8,
                              children: [
                                if (officer.hasPhone)
                                  _ContactPill(
                                    icon: Icons.call_rounded,
                                    label: officer.phone!,
                                    accentColor: AppColors.sea.shade700,
                                    surfaceColor: Colors.white,
                                    borderColor: AppColors.sea.shade200,
                                    onTap: onCall,
                                  ),
                                if (officer.hasEmail)
                                  _ContactPill(
                                    icon: Icons.email_rounded,
                                    label: officer.email!,
                                    accentColor: AppColors.gold.shade800,
                                    surfaceColor: Colors.white,
                                    borderColor: AppColors.gold.shade200,
                                    onTap: onEmail,
                                  ),
                              ],
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),

                // Ultra-thin animated slide timer line along bottom inner edge
                AnimatedBuilder(
                  animation: progressAnimation,
                  builder: (context, _) {
                    return Align(
                      alignment: Alignment.centerLeft,
                      child: FractionallySizedBox(
                        widthFactor: progressAnimation.value.clamp(0.0, 1.0),
                        child: Container(
                          height: 3.5,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                AppColors.sea.shade600,
                                AppColors.gold.shade400,
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CurvedHeaderClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path()
      ..lineTo(0, size.height - 22)
      ..quadraticBezierTo(
        size.width / 2,
        size.height + 16,
        size.width,
        size.height - 22,
      )
      ..lineTo(size.width, 0)
      ..close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

class _DecorCircle extends StatelessWidget {
  final double size;
  final Color color;

  const _DecorCircle({required this.size, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(shape: BoxShape.circle, color: color),
    );
  }
}

class _OrnamentalDivider extends StatelessWidget {
  final bool isFeatured;

  const _OrnamentalDivider({required this.isFeatured});

  @override
  Widget build(BuildContext context) {
    final accent = isFeatured ? AppColors.gold.shade400 : AppColors.sea.shade300;
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 1,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.transparent, accent.withValues(alpha: 0.7)],
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Transform.rotate(
            angle: 0.785398, // 45 deg diamond
            child: Container(
              width: 6,
              height: 6,
              decoration: BoxDecoration(
                color: accent,
                borderRadius: BorderRadius.circular(1.5),
              ),
            ),
          ),
        ),
        Expanded(
          child: Container(
            height: 1,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [accent.withValues(alpha: 0.7), Colors.transparent],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _ContactPill extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color accentColor;
  final Color surfaceColor;
  final Color borderColor;
  final VoidCallback? onTap;

  const _ContactPill({
    required this.icon,
    required this.label,
    required this.accentColor,
    required this.surfaceColor,
    required this.borderColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: surfaceColor,
      borderRadius: BorderRadius.circular(24),
      elevation: 1,
      shadowColor: accentColor.withValues(alpha: 0.14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: Container(
          padding: const EdgeInsets.fromLTRB(6, 5, 12, 5),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: borderColor, width: 1),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(5),
                decoration: BoxDecoration(
                  color: accentColor.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: 13, color: accentColor),
              ),
              const SizedBox(width: 7),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: 'HindSiliguri',
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: accentColor,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OfficerAvatar extends StatelessWidget {
  final Officer officer;
  final double size;
  final double fontSize;

  const _OfficerAvatar({
    required this.officer,
    required this.size,
    required this.fontSize,
  });

  Widget _buildPlaceholder() {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          colors: [
            AppColors.sea.shade700,
            AppColors.sea.shade400,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      alignment: Alignment.center,
      child: Text(
        officer.initialLetter,
        style: TextStyle(
          fontFamily: 'HindSiliguri',
          fontSize: fontSize,
          fontWeight: FontWeight.w700,
          color: Colors.white,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (!officer.hasImage) {
      return _buildPlaceholder();
    }

    return ClipOval(
      child: CachedNetworkImage(
        imageUrl: officer.imageUrl!,
        width: size,
        height: size,
        fit: BoxFit.cover,
        alignment: Alignment.topCenter,
        placeholder: (context, url) => _buildPlaceholder(),
        errorWidget: (context, url, error) => _buildPlaceholder(),
      ),
    );
  }
}
