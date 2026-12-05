# Production keystore — Play Store ka rasta (OPTIONAL, abhi implement NAHI)

Abhi ka draft release ko **DEBUG keystore** se sign karta hai (Android SDK
runner par khud banata hai). Us se APK installable banta hai aur AAB bhi
banta hai — test ke liye kaafi hai. **Play Store par ye NAHI chalega.**
Play Store ke liye asli keystore chahiye. Ye rasta OPTIONAL hai — jab
Play Store jana ho tab karna hai, us se pehle murad ko bulana hai.

## 1. Keystore banao (ek dafa, apne computer par)

```bash
bash tools/make-keystore.sh
```

Script passwords poochhega (khali chhor do to random banayega). Keystore
aur passwords sirf yahan save honge (repo se BAHAR, 600 perms):

- `~/.config/notes-release/notes-release.keystore`
- `~/.config/notes-release/keystore.properties`

**BACKUP LAZMI:** keystore kho gaya to Play Store par app ka update kabhi
nahi ho sakega. Is file ki 2 copies alag jagah (USB / Drive) rakho.

**KABHI NA KARO:** keystore ya passwords ko repo me commit mat karo, chat
me mat bhejo, screenshot me mat dikhao.

## 2. GitHub Secrets me daalo

Repo → Settings → Secrets and variables → Actions → New repository secret:

| Secret naam | Value |
|---|---|
| `ANDROID_KEYSTORE_BASE64` | keystore file ka base64 (`base64 -w0 ~/.config/notes-release/notes-release.keystore`) |
| `KEYSTORE_PASSWORD` | keystore.properties wali storePassword |
| `KEY_ALIAS` | keystore.properties wali keyAlias |
| `KEY_PASSWORD` | keystore.properties wali keyPassword |

## 3. CI me signing block (tab lagana jab upar wale secrets hon)

Workflow ke build job me, Gradle step se pehle keystore restore karo aur
`build.gradle` me release signing ko secrets se joro — ye snippet abhi
draft me NAHI laga, sirf yahan likha hai:

```yaml
- name: Restore keystore
  run: |
    echo "${{ secrets.ANDROID_KEYSTORE_BASE64 }}" | base64 -d > release.keystore
```

```groovy
signingConfigs {
    release {
        storeFile file("release.keystore")
        storePassword System.getenv("KEYSTORE_PASSWORD")
        keyAlias System.getenv("KEY_ALIAS")
        keyPassword System.getenv("KEY_PASSWORD")
    }
}
buildTypes {
    release {
        signingConfig signingConfigs.release
        minifyEnabled false
    }
}
```

Secrets hone par bhi agar koi secret missing ho to build fail hoga —
is liye ye tab hi lagana jab chaaron secrets maujood hon.
