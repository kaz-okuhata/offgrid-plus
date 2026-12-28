import 'package:material_ui/material_ui.dart';

import '../../../../../data/services/tip_jar_service.dart';
import '../../../../core/i18n.dart';
import '../../../../core/moser_icons.dart';
import '../../../../core/theme.dart';

class TipJarCard extends StatelessWidget {
  const TipJarCard({
    super.key,
    required this.supportedPlatform,
    required this.storeLoaded,
    required this.tiers,
    required this.buyingTipId,
    required this.statusMsg,
    required this.statusSuccess,
    required this.strings,
    required this.palette,
    required this.onSelectTier,
    this.showGitHubSponsors = false,
    this.onOpenGitHubSponsors,
  });

  final bool supportedPlatform;
  final bool storeLoaded;
  final List<TipTier> tiers;
  final String? buyingTipId;
  final String? statusMsg;
  final bool statusSuccess;
  final AppStrings strings;
  final MoserPalette palette;
  final ValueChanged<TipTier> onSelectTier;
  final bool showGitHubSponsors;
  final VoidCallback? onOpenGitHubSponsors;

  @override
  Widget build(BuildContext context) {
    final availableTiers = tiers.where((t) => t.storePrice != null).toList();
    final showStoreKit = supportedPlatform && storeLoaded && availableTiers.isNotEmpty;
    if (!showStoreKit && !showGitHubSponsors) {
      return const SizedBox.shrink();
    }

    if (!showStoreKit && showGitHubSponsors) {
      return Padding(
        padding: const EdgeInsets.only(top: 12),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    MoserIcon(MoserSvgs.heart, size: 15, color: palette.accent),
                    const SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        strings.tipTitle,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: MoserPalette.muted,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  strings.tipDesc,
                  style: const TextStyle(fontSize: 11.5, color: MoserPalette.muted, height: 1.45),
                ),
                const SizedBox(height: 12),
                InkWell(
                  key: const Key('android-sponsors-btn'),
                  borderRadius: BorderRadius.circular(12),
                  onTap: onOpenGitHubSponsors,
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          palette.accent.withValues(alpha: 0.16),
                          MoserPalette.card2,
                        ],
                      ),
                      border: Border.all(
                        color: palette.accent.withValues(alpha: 0.48),
                        width: 1,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        MoserIcon(MoserSvgs.heart, size: 14, color: palette.accent),
                        const SizedBox(width: 8),
                        Text(
                          'GitHub Sponsors →',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: palette.accent,
                            letterSpacing: 0.3,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    String labelFor(String id) {
      return switch (id) {
        TipJarService.coffeeId => strings.tipCoffee,
        TipJarService.lunchId => strings.tipLunch,
        _ => strings.tipPatron,
      };
    }

    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                MoserIcon(MoserSvgs.heart, size: 15, color: palette.accent),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    strings.tipTitle,
                    style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: MoserPalette.muted),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              strings.tipDesc,
              style: const TextStyle(fontSize: 11.5, color: MoserPalette.muted, height: 1.45),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                for (int i = 0; i < availableTiers.length; i++) ...[
                  if (i > 0) const SizedBox(width: 8),
                  Expanded(
                    child: InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: buyingTipId != null ? null : () => onSelectTier(availableTiers[i]),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 180),
                        padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 6),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              palette.accent.withValues(alpha: i == 1 ? 0.16 : 0.08),
                              MoserPalette.card2,
                            ],
                          ),
                          border: Border.all(
                            color: palette.accent.withValues(alpha: i == 1 ? 0.55 : 0.28),
                            width: 1,
                          ),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              labelFor(availableTiers[i].id),
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: MoserPalette.muted,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 4),
                            if (buyingTipId == availableTiers[i].id)
                              SizedBox(
                                width: 14,
                                height: 14,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: palette.accent,
                                ),
                              )
                            else
                              Text(
                                availableTiers[i].storePrice!,
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w800,
                                  color: palette.accent,
                                  letterSpacing: 0.3,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
            if (statusMsg != null) ...[
              const SizedBox(height: 10),
              Text(
                statusMsg!,
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                  color: statusSuccess ? palette.accent : MoserPalette.muted,
                  height: 1.4,
                ),
              ),
            ],
          ],
        ),
      ),
      ),
    );
  }
}
