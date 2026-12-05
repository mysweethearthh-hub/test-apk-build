# Gradle Wrapper kaise lagao (PEHLE YE KARO, phir draft workflow)

Draft workflow `./gradlew` use karta hai — ye Gradle ka official
recommended tareeqa hai (gradle/actions/setup-gradle ki README bhi yehi
kehti hai: examples assume the Gradle Wrapper is configured). Is ke liye
repo me 4 files honi LAZMI hain — in ke baghair `./gradlew` chalega hi
nahi ("No such file or directory").

## Files (repo root par)

```
gradlew
gradlew.bat                 (Windows ke liye, optional — CI ko nahi chahiye)
gradle/wrapper/gradle-wrapper.jar
gradle/wrapper/gradle-wrapper.properties
```

## Kaise lao (local Gradle nahi hai — official Gradle repo se)

Tag `v8.2.0` verify-shuda hai (tag maujood hai). Har file usi tag se lo:

```bash
# 1. gradlew script (verify-shuda: poori 248-line file dekhi gayi)
curl -L -o gradlew https://raw.githubusercontent.com/gradle/gradle/v8.2.0/gradlew
chmod +x gradlew

# 2. gradlew.bat (Windows ke liye)
curl -L -o gradlew.bat https://raw.githubusercontent.com/gradle/gradle/v8.2.0/gradlew.bat

# 3. wrapper jar (binary — is ko browser se verify nahi kiya ja saka;
#    neeche wala --version check hi is ka saboot hai)
mkdir -p gradle/wrapper
curl -L -o gradle/wrapper/gradle-wrapper.jar \
  https://raw.githubusercontent.com/gradle/gradle/v8.2.0/gradle/wrapper/gradle-wrapper.jar

# 4. wrapper properties — TAG WALI FILE COPY MAT KARO: us me
#    gradle-8.2-rc-3 likha hai (RC, final nahi). Ye final wali likho:
cat > gradle/wrapper/gradle-wrapper.properties <<'EOF'
distributionBase=GRADLE_USER_HOME
distributionPath=wrapper/dists
distributionUrl=https\://services.gradle.org/distributions/gradle-8.2-bin.zip
networkTimeout=10000
validateDistributionUrl=true
zipStoreBase=GRADLE_USER_HOME
zipStorePath=wrapper/dists
EOF
```

## Verify karo (yehi asal saboot hai)

```bash
./gradlew --version
```

`Gradle 8.2` likha aana chahiye. Ye command distribution download
karta hai (pehli dafa ~2 min) — agar jar ghalat hota to yehi fail hota.

## Phir commit karo

```bash
git add gradlew gradlew.bat gradle/wrapper/
git commit -m "Add Gradle wrapper 8.2"
```

**Zaroori:** `gradlew` executable rehna chahiye (`chmod +x`) — git me
executable bit ke sath commit ho, warna runner par "Permission denied"
aayega. Check: `git ls-files -s gradlew` me mode `100755` hona chahiye.

## Version badalni ho to

Sirf `gradle-wrapper.properties` me `distributionUrl` badlo (masalan
`gradle-8.13-bin.zip` — dekho UPGRADE-8.13.md). Workflow me kuch badalne
ki zaroorat nahi — setup-gradle default `wrapper` use karta hai.
