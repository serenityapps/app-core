# serenity_core

> **Moved to [serenityapps/kit](https://github.com/serenityapps/kit/tree/main/packages/serenity_core) (`packages/serenity_core`).**
> Development continues there, with history kept. This repo is no longer updated and will be archived; old SHAs
> stay fetchable, so existing pins keep resolving. Depend on the kit instead:
> `serenity_core: {git: {url: https://github.com/serenityapps/kit, ref: <kit main SHA>, path: packages/serenity_core}}`

Shared plumbing for every [serenityapps](https://github.com/serenityapps) app.

> Utility apps that just work. Free, open source (Apache 2.0), no ads,
> no tracking and no account.

## What's in v0.1
- `SupportPromptController`: shows the support notice once, ever, after 10 minutes of foreground use summed across sessions. Any answer retires it.
- `UsageTracker`: counts only time with the app in the foreground.
- `SupportNotice`: three equal choices (support with a one-time purchase, rate in the store, no thanks), fully accessible.
- `StoreLinks`: Play Store and App Store links. "Rate" opens the store page, because Google's in-app review guidelines forbid asking a question before the review card.
- `KeyValueStore`: tiny storage interface; apps back it with shared_preferences.

Nothing here sends data anywhere.

## Use it
```yaml
dependencies:
  serenity_core:
    git:
      url: https://github.com/serenityapps/app-core
      ref: <commit sha>
```

## License
Apache License 2.0. See [LICENSE](LICENSE).
