import 'dart:ui';
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Siber stil kart - Industrial/Cyber Dark tasarım sistemi
class CyberCard extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final bool isSelected;
  final bool isDisabled;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final double borderRadius;
  final Widget? leading;
  final Widget? trailing;
  final String? badge;
  final Color? badgeColor;
  final Color? backgroundColor;
  final Color primaryColor;

  const CyberCard({
    super.key,
    required this.child,
    this.onTap,
    this.isSelected = false,
    this.isDisabled = false,
    this.padding,
    this.margin,
    this.borderRadius = 16,
    this.leading,
    this.trailing,
    this.badge,
    this.badgeColor,
    this.primaryColor = AppColors.primary,
    this.backgroundColor,
  });

  @override
  State<CyberCard> createState() => _CyberCardState();
}

class _CyberCardState extends State<CyberCard> with SingleTickerProviderStateMixin {
  bool _isHovered = false;
  late AnimationController _glowController;
  late Animation<double> _glowAnimation;

  @override
  void initState() {
    super.initState();
    _glowController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _glowAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _glowController, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _glowController.dispose();
    super.dispose();
  }

  void _handleHover(bool hovering) {
    if (widget.isDisabled) return;
    setState(() => _isHovered = hovering);
    if (hovering) {
      _glowController.forward();
    } else {
      _glowController.reverse();
    }
  }

  @override
  Widget build(BuildContext context) {
    final isActive = widget.isSelected || _isHovered;
    final color = widget.primaryColor;
    final bg = widget.backgroundColor ?? AppColors.surface;
    final isDarkBg = bg.computeLuminance() < 0.5;

    return AnimatedBuilder(
      animation: _glowAnimation,
      builder: (context, child) {
        return Container(
          margin: widget.margin ?? const EdgeInsets.symmetric(vertical: 6),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(widget.borderRadius),
            boxShadow: isActive
                ? [
                    BoxShadow(
                      color: color.withOpacity(0.3 * _glowAnimation.value),
                      blurRadius: 16 * _glowAnimation.value,
                      spreadRadius: 2 * _glowAnimation.value,
                    ),
                  ]
                : [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      spreadRadius: 0,
                      offset: const Offset(0, 4),
                    )
                ],
          ),
          child: child,
        );
      },
      child: MouseRegion(
        onEnter: (_) => _handleHover(true),
        onExit: (_) => _handleHover(false),
        child: Opacity(
          opacity: widget.isDisabled ? 0.5 : 1.0,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(widget.borderRadius),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: widget.isDisabled ? null : widget.onTap,
                  borderRadius: BorderRadius.circular(widget.borderRadius),
                  splashColor: color.withOpacity(0.1),
                  highlightColor: color.withOpacity(0.05),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: widget.padding ?? const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: bg,
                      borderRadius: BorderRadius.circular(widget.borderRadius),
                      border: Border.all(
                        color: isActive ? color : (isDarkBg ? Colors.white.withOpacity(0.1) : AppColors.glassBorder),
                        width: isActive ? 1.5 : 1,
                      ),
                    ),
                    child: Stack(
                      children: [
                        // Abstract Glow
                         Positioned(
                            right: -60,
                            top: -60,
                            child: Container(
                              width: 150,
                              height: 150,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: color.withOpacity(0.1),
                              ),
                              child: BackdropFilter(
                                filter: ImageFilter.blur(sigmaX: 50, sigmaY: 50),
                                child: Container(color: Colors.transparent),
                              ),
                            ),
                          ),
                          
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                             // Header Row (Icon + Arrow)
                             Row(
                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
                               children: [
                                 // Icon Container
                                 Container(
                                   width: 56,
                                   height: 56,
                                   decoration: BoxDecoration(
                                     color: AppColors.surfaceHighlight, 
                                     shape: BoxShape.circle,
                                     border: Border.all(color: Colors.white.withOpacity(0.1)),
                                     boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withOpacity(0.2),
                                          blurRadius: 4,
                                          spreadRadius: 0,
                                          offset: const Offset(0, 2)
                                        )
                                     ]
                                   ),
                                   child: widget.leading ?? const SizedBox(),
                                 ),
                                 // Arrow Button
                                 Container(
                                   width: 32,
                                   height: 32,
                                   decoration: BoxDecoration(
                                     color: Colors.white.withOpacity(0.1),
                                     shape: BoxShape.circle,
                                   ),
                                    child: Icon(
                                      Icons.arrow_outward,
                                      size: 14, 
                                      color: isActive ? color : Colors.white.withOpacity(0.5)
                                    ),
                                 )
                               ],
                             ),
                             const SizedBox(height: 32),
                             
                             // Content
                             widget.child,
                             
                             // Subtitle
                             if (widget.trailing != null) ...[
                               const SizedBox(height: 8),
                               widget.trailing!,
                             ]
                          ],
                        ),
                       
                        // Badge
                        if (widget.badge != null)
                          Positioned(
                            top: 0,
                            right: 0,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: widget.badgeColor ?? AppColors.warning,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                widget.badge!,
                                style: const TextStyle(
                                  color: Colors.black,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Modül kartı (Dashboard için) - Koyu Ahşap Stil
class CyberModuleCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback? onTap;
  final bool isComingSoon;
  final Color primaryColor;

  const CyberModuleCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    this.onTap,
    this.isComingSoon = false,
    this.primaryColor = AppColors.primary,
  });

  @override
  Widget build(BuildContext context) {
    return CyberCard(
      onTap: onTap,
      isDisabled: isComingSoon,
      badge: isComingSoon ? 'Yakında' : null,
      badgeColor: AppColors.warning,
      primaryColor: primaryColor,
      backgroundColor: AppColors.surfaceDark, // Koyu Ahşap Zemin
      leading: Icon(
        icon,
        color: primaryColor == AppColors.primary ? AppColors.secondary : primaryColor,
        size: 28,
      ),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          height: 1.1,
          color: Color(0xFFf8f5ee), // text-light (Koyu kart üzerinde açık metin)
        ),
      ),
      trailing: Row(
        children: [
          Text(
            subtitle,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: AppColors.textMuted,
            ),
          ),
          const SizedBox(width: 4),
          const Icon(
            Icons.chevron_right, 
            size: 16,
            color: AppColors.textMuted,
          )
        ],
      )
    );
  }
}
