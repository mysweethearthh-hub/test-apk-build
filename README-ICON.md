# Icon kaise badlo (apni marzi ka icon)

App ka icon ab default Android icon NAHI hai — apna "N" wala Notes icon
hai (neela gradient + safed note). Apni image lagani ho to:

## 1. Apni image rakho

Apni **1024x1024 square PNG** banao (koi bhi design — photo, logo, drawing)
aur is se replace karo:

```
icon-source/app-icon.png
```

## 2. (Optional) Adaptive icon ka glyph

Android 8+ par icon gol/adaptive shape me dikhta hai. Us ke liye
transparent background wala glyph bhi do (432x432 PNG, beech me design):

```
icon-source/app-icon-foreground.png
```

Ye na do to purana "N" glyph waisa hi rahega — launcher icon naya hoga,
adaptive shape me purana glyph dikhega.

## 3. Script chalao

```bash
bash tools/make-icon.sh
```

Chahiye: ImageMagick (`convert`). Na ho to: `sudo apt install imagemagick`.
Script khud check karta hai — `convert` na mile to saaf error dega, aur
har density banne ke baad khud verify karta hai (round icon ke kone
transparent hone chahiye, warna ruk jayega).

Banta hai (har density ke liye):

| Density | Launcher | Round | Foreground |
|---|---|---|---|
| mdpi | 48px | 48px | 108px |
| hdpi | 72px | 72px | 162px |
| xhdpi | 96px | 96px | 216px |
| xxhdpi | 144px | 144px | 324px |
| xxxhdpi | 192px | 192px | 432px |

## 4. Commit + push karo

Agli build me naya icon aa jayega. Manifest me wiring pehle se hai:

```xml
android:icon="@mipmap/ic_launcher"
android:roundIcon="@mipmap/ic_launcher_round"
```

## App ka naam badalna ho to

`app/src/main/res/values/strings.xml` me `app_name` badlo — icon se
alag hai, wahan koi script nahi chahiye.
