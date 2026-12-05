# Test APK Build

Chhota sa Android Notes app — phone se APK banane ka rasta (GitHub Actions) test karne ke liye.

- Ek screen: note likho, Add dabao, list me dikhe. Notes SharedPreferences me save hote hain (band karke kholo to bhi rehte hain).
- Long-press karke note delete hota hai.
- Har push par GitHub Actions `assembleDebug` chalata hai aur debug APK artifact ke tor par upload karta hai.

Build: `.github/workflows/android.yml` dekho.
