# jnovikow-create.github.io

Developer hub for Arc Tunes, Kin Score, TapCount, and Ultra Beep Test.

Live: **https://jnovikow-create.github.io/**

## Ads (do not break this)

AdMob crawls the **hostname root**, not the per-app folders:

```
https://jnovikow-create.github.io/app-ads.txt
```

That file must stay a plain-text publisher line:

```
google.com, pub-9497126793297078, DIRECT, f08c47fec0942fa0
```

A copy also lives at `/.well-known/app-ads.txt`.  
`.nojekyll` is required so GitHub Pages serves `app-ads.txt` as a static file.

Do **not** turn the user site into a redirect, SPA, or custom 404 that would serve HTML for `/app-ads.txt`.

## Publish

```bash
cd /Users/jnovikow/arctunes/github-user-site
./publish.sh
```

## Per-app sites

| App | Pages |
|-----|--------|
| Arc Tunes | https://jnovikow-create.github.io/arctunes/ |
| Kin Score | https://jnovikow-create.github.io/kinscore/ |
| TapCount | https://jnovikow-create.github.io/tapcount/ |
| Ultra Beep Test | https://jnovikow-create.github.io/ultrabeeptest/ |
