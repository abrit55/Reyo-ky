# Reyo HarmonyOS Keyboard (AR/EN Offline)

كيبورد عربي / إنجليزي / أرقام خفيف وأوفلاين بالكامل لنظام HarmonyOS NEXT (بتصميم AMOLED Black).

## هيكل المجلد
- `.github/workflows/build.yml` : قالب البناء السحابي عبر GitHub Actions.
- `entry/src/main/module.json5` : تعريف `InputMethodExtensionAbility`.
- `entry/src/main/resources/base/profile/input_method_config.json` : إعدادات اللغة الفرعية (`ar-SA`).
- `entry/src/main/resources/base/profile/main_pages.json` : مسار واجهة الكيبورد.
- `entry/src/main/ets/InputMethodExtAbility/InputMethodExtAbility.ets` : خدمة الكيبورد.
- `entry/src/main/ets/pages/KeyboardPage.ets` : واجهة الأزرار والتخطيطات.
