import 'package:flutter/widgets.dart';
import 'package:serenity_ui/serenity_ui.dart';

import 'support_prompt.dart';

/// Localized text for [SupportNotice]. Apps pass their own translations.
class SupportNoticeStrings {
  const SupportNoticeStrings({
    required this.title,
    required this.body,
    required this.support,
    required this.rate,
    required this.decline,
  });

  final String title;
  final String body;
  final String support;
  final String rate;
  final String decline;

  static const english = SupportNoticeStrings(
    title: 'Enjoying the app?',
    body:
        'This app is free, open source, and has no ads or tracking. If you '
        'like it, you can support the project with a one-time purchase, or '
        'help by rating it in the store.',
    support: 'Support with a one-time purchase',
    rate: 'Rate in the store',
    decline: "I don't want to support",
  );
}

/// The one-time support notice: three equal choices, no dark patterns.
class SupportNotice extends StatelessWidget {
  const SupportNotice({
    super.key,
    required this.strings,
    required this.onChoice,
  });

  final SupportNoticeStrings strings;
  final ValueChanged<SupportChoice> onChoice;

  @override
  Widget build(BuildContext context) {
    final theme = SerenityTheme.of(context);
    final c = theme.colors;
    return Semantics(
      container: true,
      scopesRoute: true,
      namesRoute: true,
      explicitChildNodes: true,
      label: strings.title,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: c.surface,
          borderRadius: BorderRadius.circular(SerenityRadius.l),
          border: Border.all(color: c.outline),
        ),
        child: Padding(
          padding: const EdgeInsets.all(SerenitySpacing.l),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Semantics(
                container: true,
                header: true,
                child: Text(
                  strings.title,
                  style: theme.typography.title.copyWith(color: c.onSurface),
                ),
              ),
              const SizedBox(height: SerenitySpacing.s),
              Text(
                strings.body,
                style: theme.typography.body.copyWith(color: c.onSurfaceMuted),
              ),
              const SizedBox(height: SerenitySpacing.l),
              // All three choices use the same style and size on purpose.
              SerenityButton(
                label: strings.support,
                variant: SerenityButtonVariant.secondary,
                onPressed: () => onChoice(SupportChoice.support),
              ),
              const SizedBox(height: SerenitySpacing.s),
              SerenityButton(
                label: strings.rate,
                variant: SerenityButtonVariant.secondary,
                onPressed: () => onChoice(SupportChoice.rate),
              ),
              const SizedBox(height: SerenitySpacing.s),
              SerenityButton(
                label: strings.decline,
                variant: SerenityButtonVariant.secondary,
                onPressed: () => onChoice(SupportChoice.decline),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
