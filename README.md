# Notes App — APK Build System v2 (advance level, LIVE)

Ye v2 LIVE hai — draft `upgrade-v2-draft/` backup ke tor par rakha hai.
Wrapper files (`gradlew` + `gradle/wrapper/`) repo me hain, build
`./gradlew` se chalta hai. Run #10 (v1) green thi; v2 us ke baad laga.

Aage ka rasta:
1. Build green ho jaye to v* tag se release karo (neeche dekho).
2. **8.13 bump ALAG qadam hai** (UPGRADE-8.13.md) — v2 green hone ke
   BAAD, pehle se mix mat karo.

## Andar kya hai

| File | Kya karta hai |
|---|---|
| `.github/workflows/android.yml` | Advance CI: debug+release APK + AAB, retry x3, concurrency, timeout, build summary, v* tag par auto GitHub Release, lint/tests alag soft job — sab `./gradlew` se (wrapper lazmi) |
| `WRAPPER.md` | Wrapper files kaise add karo (pehle ye karo) |
| `UPGRADE-8.13.md` | AGP 8.13.2 + Gradle 8.13 bump — ALAG qadam, baad me |
| `app/build.gradle` | versionName auto (`1.0.<run_number>`), release DEBUG-sign, lint `abortOnError` (soft job me) |
| `gradle.properties` | v1 jaisa hi (caching ON; configuration-cache NAHI — run se verify nahi ho saka) |
| `.github/dependabot.yml` | Actions ki weekly update (Monday) |
| `app/src/main/AndroidManifest.xml` | Apna icon wiring (`@mipmap/ic_launcher` + roundIcon) |
| `app/src/main/res/mipmap-*/` | Naya "N" icon — launcher + round + adaptive foreground, sab densities |
| `app/src/main/res/mipmap-anydpi-v26/` | Adaptive icon XML (launcher + round) |
| `app/src/main/res/values/colors.xml` | Icon background rang |
| `app/src/main/res/values-v31/themes.xml` | (Extra) API 31+ splash screen |
| `icon-source/` | Icon ki 1024 source + 432 foreground glyph |
| `tools/make-icon.sh` | Apni image se saare icons dobara banao (README-ICON.md dekho) |
| `tools/make-keystore.sh` | (Optional) Play Store keystore banane ki script — abhi mat chalao |
| `KEYSTORE-PROD.md` | Asli keystore ka rasta (Play Store ke liye, optional) |
| `README-ICON.md` | Icon kaise badlo |

## Release kaise karo

```bash
git tag v1.0.0
git push origin v1.0.0
```

Tag push par workflow Release banayega: debug APK + release APK + AAB
attached, commits se changelog auto.

## Kahan murad ki zaroorat paregi

1. **Play Store** jana ho to — asli keystore (KEYSTORE-PROD.md); us waqt
   murad ko bulana hai, keystore/passwords usi ke haath hain.
2. **Release** karni ho to — v* tag lagana murad ka faisla hai.
3. **Apna icon** lagana ho to — apni 1024 PNG dena murad ka kaam hai
   (README-ICON.md dekho).

Baaki sab automatic: build, retry, lint (soft), summary, Dependabot.
