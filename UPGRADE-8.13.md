# ALAG QADAM — AGP 8.13.2 + Gradle 8.13 bump (pehle wale fix se MIX NAHI)

Ye qadam v2 draft se ALAG hai. Pehle v2 draft (wrapper + versionCode fix)
ki build green ho jaye, TAB ye bump karna — dono ek sath karne par agar
build fail ho to pata nahi chalega ke wajah fix thi ya bump.

## Pehle se tay: "out-of-date" sirf notice hai

Gradle 8.2 par "out-of-date" warning aati hai — ye fail ki wajah NAHI
hai. Bump sirf taazgi ke liye hai, fix ke liye nahi.

## Verify-shuda versions

- **AGP 8.13.2 maujood hai** — Google Maven metadata se check kiya
  (8.13.0, 8.13.1, 8.13.2 sab listed hain).
- **Gradle 8.13 maujood hai** — gradle/gradle repo me tag `v8.13.0` hai.

## Badlo (sirf 2 jagah)

**1. Root `build.gradle`** — AGP plugin version:

```groovy
plugins {
    id 'com.android.application' version '8.13.2' apply false
    id 'org.jetbrains.kotlin.android' version '1.9.22' apply false
}
```

**2. `gradle/wrapper/gradle-wrapper.properties`** — distribution URL:

```properties
distributionUrl=https\://services.gradle.org/distributions/gradle-8.13-bin.zip
```

Workflow me kuch NAHI badalna — setup-gradle wrapper use karta hai.

## ⚠️ Verify NAHI hua — is liye ye note me hai, draft files me nahi

- **Kotlin 1.9.22 + Gradle 8.13 ka combination** is note me verify NAHI
  hua. Agar bump wali run me Kotlin/Gradle compatibility error aaye to
  Kotlin plugin ko bhi 2.x par le jana hoga — wo us waqt ka alag faisla
  hai, andaze se version mat likhna.
- Bump ki apni alag run se verify hoga — green hone par hi aage badhna.
