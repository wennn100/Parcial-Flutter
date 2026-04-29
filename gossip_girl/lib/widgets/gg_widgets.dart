import 'package:flutter/material.dart';

class GGColors {
  static const background = Color(0xFF0A0A0F);
  static const surface = Color(0xFF13131A);
  static const card = Color(0xFF1A1A24);
  static const gold = Color(0xFFD4AF37);
  static const goldLight = Color(0xFFF0D060);
  static const crimson = Color(0xFF8B1A1A);
  static const cream = Color(0xFFF5ECD7);
  static const muted = Color(0xFF8A8070);
  static const border = Color(0xFF2A2A35);
  static const divider = Color(0xFF1F1F2A);
}

class GGTextStyles {
  static const headline = TextStyle(
    fontFamily: 'Georgia',
    fontSize: 22,
    fontWeight: FontWeight.bold,
    color: GGColors.cream,
    letterSpacing: 0.5,
  );

  static const title = TextStyle(
    fontFamily: 'Georgia',
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: GGColors.cream,
    letterSpacing: 0.3,
  );

  static const body = TextStyle(
    fontFamily: 'Georgia',
    fontSize: 14,
    color: Color(0xFFCCBFA8),
    height: 1.6,
  );

  static const label = TextStyle(
    fontFamily: 'Georgia',
    fontSize: 11,
    color: GGColors.muted,
    letterSpacing: 1.5,
    fontStyle: FontStyle.italic,
  );

  static const gold = TextStyle(
    fontFamily: 'Georgia',
    fontSize: 12,
    color: GGColors.gold,
    letterSpacing: 1.2,
    fontWeight: FontWeight.w600,
  );

  static const xoxo = TextStyle(
    fontFamily: 'Georgia',
    fontSize: 11,
    color: GGColors.gold,
    letterSpacing: 3,
    fontStyle: FontStyle.italic,
  );
}

/// Decorative divider with GG branding
class GGDivider extends StatelessWidget {
  const GGDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Expanded(
            child: Container(height: 0.5, color: GGColors.gold.withOpacity(0.3)),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text('✦', style: TextStyle(color: GGColors.gold.withOpacity(0.6), fontSize: 10)),
          ),
          Expanded(
            child: Container(height: 0.5, color: GGColors.gold.withOpacity(0.3)),
          ),
        ],
      ),
    );
  }
}

/// Top header bar — Gossip Girl style
class GGAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool showBack;

  const GGAppBar({super.key, required this.title, this.showBack = false});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: GGColors.background,
      elevation: 0,
      leading: showBack
          ? IconButton(
              icon: const Icon(Icons.arrow_back_ios, color: GGColors.gold, size: 18),
              onPressed: () => Navigator.pop(context),
            )
          : null,
      title: Column(
        children: [
          Text(
            title.toUpperCase(),
            style: const TextStyle(
              fontFamily: 'Georgia',
              fontSize: 13,
              letterSpacing: 4,
              color: GGColors.gold,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 2),
          Text('xoxo, gossip girl', style: GGTextStyles.xoxo),
        ],
      ),
      centerTitle: true,
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(
          height: 0.5,
          color: GGColors.gold.withOpacity(0.25),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(70);
}

/// Gossip Girl monogram avatar
class GGAvatar extends StatelessWidget {
  final String initial;
  final double size;

  const GGAvatar({super.key, required this.initial, this.size = 40});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: GGColors.gold.withOpacity(0.6), width: 1),
        gradient: RadialGradient(
          colors: [
            GGColors.crimson.withOpacity(0.3),
            GGColors.surface,
          ],
        ),
      ),
      alignment: Alignment.center,
      child: Text(
        initial.toUpperCase(),
        style: TextStyle(
          fontFamily: 'Georgia',
          fontSize: size * 0.38,
          color: GGColors.gold,
          fontWeight: FontWeight.bold,
          fontStyle: FontStyle.italic,
        ),
      ),
    );
  }
}

/// Loading shimmer widget
class GGLoading extends StatelessWidget {
  final String message;
  const GGLoading({super.key, this.message = 'Gathering secrets...'});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: GGColors.gold.withOpacity(0.4), width: 1),
            ),
            child: const CircularProgressIndicator(
              color: GGColors.gold,
              strokeWidth: 1,
            ),
          ),
          const SizedBox(height: 20),
          Text(message, style: GGTextStyles.label),
          const SizedBox(height: 6),
          Text('xoxo, gossip girl', style: GGTextStyles.xoxo),
        ],
      ),
    );
  }
}

/// Error widget
class GGError extends StatelessWidget {
  final String message;
  final VoidCallback? onRetry;

  const GGError({super.key, required this.message, this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: GGColors.crimson.withOpacity(0.5)),
              ),
              child: const Icon(Icons.warning_amber_outlined,
                  color: GGColors.crimson, size: 28),
            ),
            const SizedBox(height: 20),
            Text(
              'Oh, darling...',
              style: GGTextStyles.headline.copyWith(color: GGColors.crimson),
            ),
            const SizedBox(height: 8),
            Text(message, style: GGTextStyles.body, textAlign: TextAlign.center),
            if (onRetry != null) ...[
              const SizedBox(height: 24),
              GestureDetector(
                onTap: onRetry,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                  decoration: BoxDecoration(
                    border: Border.all(color: GGColors.gold.withOpacity(0.5)),
                    borderRadius: BorderRadius.circular(2),
                  ),
                  child: const Text('TRY AGAIN',
                      style: TextStyle(
                        fontFamily: 'Georgia',
                        color: GGColors.gold,
                        fontSize: 11,
                        letterSpacing: 2,
                      )),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
