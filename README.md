# Reyo-ky

> **Plug-and-Play HarmonyOS Keyboard Prototype (`InputMethodExtensionAbility`)**  
> **نموذج كيبورد HarmonyOS جاهز للوضع المباشر في البيئة**  
> **即插即用的 HarmonyOS 输入法键盘原型（基于 `InputMethodExtensionAbility`）**

`Reyo-ky` is an open repository hosting a HarmonyOS keyboard prototype built around `InputMethodExtensionAbility` and ArkTS (`entry/`), targeting a signed `.hap` package for deployment in HarmonyOS containers (such as Droidmony). It is structured so any developer or contributor who discovers the repository can **drop the project files and code directly into their build environment without wasting time rewriting everything from scratch**.

---

## العربية — نظرة عامة ودليل الاستخدام المباشر

### لماذا وُجد هذا المستودع؟
تم ترتيب `Reyo-ky` ليكون مرجعاً عملياً سريعاً: إذا عثر عليه مطوّر أو باحث أو فريق يملك بيئة HarmonyOS، فلن يحتاج إلى إعادة كتابة الأكواد من الصفر؛ بل يكفيه **سحب/تنزيل المستودع ووضع ملفاته وأكواده مباشرة داخل بيئة البناء** (DevEco Studio أو HarmonyOS Command Line Tools)، ثم إكمال ملفات التهيئة الناقصة (إن لزم) والتوقيع وإخراج حزمة `.hap`.

### خريطة الملفات والمسارات داخل المستودع
* `entry/src/main/module.json5` — تعريف الوحدة وإعدادات `InputMethodExtensionAbility` والصلاحيات الأساسية.
* `entry/src/main/ets/InputMethodExtAbility/InputMethodExtAbility.ets` — نقطة دخول خدمة الإدخال وإدارة دورة حياة الكيبورد.
* `entry/src/main/ets/pages/KeyboardPage.ets` — تصميم واجهة الأزرار والتفاعل مع المستخدم.
* `entry/src/main/resources/base/profile/input_method_config.json` — ضبط إعدادات أسلوب الإدخال واللغات الفرعية.
* `entry/src/main/resources/base/profile/main_pages.json` — تسجيل مسارات صفحات الواجهة.
* `.github/workflows/build.yml` — سير عمل للتحقق من سلامة البنية ومحاولة بناء `.hap` عند توفر بيئة SDK مناسبة.

### خطوات الوضع المباشر في البيئة والبناء
1. **تنزيل المستودع:** انسخ أو نزّل فرع `main` من `abrit55/Reyo-ky` إلى جهازك أو إلى الـ runner الخاص بك.
2. **إدراج الملفات مباشرة:** ضع مجلد `entry/` في مكانه داخل مشروع HarmonyOS/ArkTS دون تغيير المسارات الأساسية إلا إذا دعت الحاجة.
3. **إكمال ملفات التهيئة إن لم تكن موجودة:** تأكد من وجود ملفات `hvigor` وإدارة الحزم على مستوى المشروع والوحدة (مثل `build-profile.json5`، `oh-package.json5`، و`hvigorfile.ts` حسب إصدار SDK).
4. **التوقيع وتوليد `.hap`:** اربط شهادات التوقيع وملف الصلاحيات في بيئتك المحلية أو عبر أسرار CI، ثم شغّل البناء لإنتاج `*.hap`.
5. **التثبيت في الحاوية:** انقل ملف `.hap` الموقّع إلى بيئة التشغيل المستهدفة (مثل Droidmony) وثبّته مع مراعاة إعدادات التوقيع.

### ملاحظات مهمة حول GitHub Actions والـ Runners
* **الـ Runners السحابية الافتراضية (`ubuntu-latest`):** لا تحتوي مسبقاً على أدوات HarmonyOS Command Line Tools (`hvigorw` و`ohpm`) ولا على بيئة ArkTS/SDK الكاملة. لذلك فإن فشل خطوة `Build HAP` في السجل عند غياب `HOS_SDK_HOME` أمر متوقع وليس دليلاً على أن المستودع بلا فائدة.
* **الـ Self-hosted runners:** إذا أردت أتمتة البناء عبر GitHub Actions، فاستخدم Runner خاصاً مثبتاً عليه SDK وCommand Line Tools، وعرّف `HOS_SDK_HOME` في **Settings → Secrets and variables → Actions**.
* **الأمان:** لا ترفع أبداً ملفات الشهادات (`.p7b` / `.cer` / `.p12`) أو المفاتيح الخاصة أو كلمات المرور داخل المستودع.

### المساهمة والنشر
أي شخص يجد هذا المستودع مرحب به لتنزيله، وتجربته، وإكمال إعدادات البناء، ورفع تحسيناته أو نشر النسخ المبنية والموقّعة مع الالتزام بالترخيص المضاف في الجذر.

---

## English — Overview & Direct Environment Drop-In Guide

### Purpose
`Reyo-ky` is organized so anyone who discovers it can **drop the files and code straight into a HarmonyOS build environment instead of rewriting code from scratch**. Whether you are testing `InputMethodExtensionAbility` layouts, wiring up a self-hosted CI pipeline, or packaging a `.hap` for containers such as Droidmony, the layout is kept clean and predictable.

### Repository Layout
* `entry/src/main/module.json5` — Module manifest and `InputMethodExtensionAbility` declaration.
* `entry/src/main/ets/InputMethodExtAbility/InputMethodExtAbility.ets` — Input method extension lifecycle and service logic.
* `entry/src/main/ets/pages/KeyboardPage.ets` — Keyboard UI layout and key handling.
* `entry/src/main/resources/base/profile/input_method_config.json` — Input method profile configuration.
* `entry/src/main/resources/base/profile/main_pages.json` — ArkUI page route table.
* `.github/workflows/build.yml` — Structure verification and conditional `hvigorw` HAP build workflow.

### Direct Drop-In & Build Workflow
1. **Clone or download** the `main` branch of `abrit55/Reyo-ky`.
2. **Place the code directly into your environment** (DevEco Studio or HarmonyOS Command Line Tools), preserving `entry/src/main/...` paths.
3. **Ensure workspace metadata exists** (such as `build-profile.json5`, `oh-package.json5`, and `hvigorfile.ts` matching your SDK version).
4. **Configure signing & build** locally or via a self-hosted runner to produce `entry/build/default/outputs/default/*.hap`.
5. **Deploy & share** signed builds or pull requests/releases back to the community.

### CI / Runner Notes & Security
* GitHub-hosted `ubuntu-latest` runners do not ship HarmonyOS Command Line Tools (`hvigorw`, `ohpm`) out of the box; `Build HAP` intentionally exits if `HOS_SDK_HOME` is unset or lacks an executable `hvigorw`.
* Never commit signing certificates, private keys, or credentials to Git. Use repository/environment secrets on trusted runners.

---

## 简体中文 — 项目说明与直接放入环境指南

### 为什么建立这个仓库？
`Reyo-ky` 的目录结构经过整理，目的是让任何看到这个仓库的开发者都**不必从头手写代码，而是可以直接把代码和文件放进自己的构建环境中**进行调试、补全配置、签名打包与分发（例如用于 Droidmony 等 HarmonyOS 容器环境）。

### 仓库目录与路径说明
* `entry/src/main/module.json5` — 模块配置与 `InputMethodExtensionAbility` 声明。
* `entry/src/main/ets/InputMethodExtAbility/InputMethodExtAbility.ets` — 输入法扩展服务入口与生命周期逻辑。
* `entry/src/main/ets/pages/KeyboardPage.ets` — 键盘界面布局与按键交互实现。
* `entry/src/main/resources/base/profile/input_method_config.json` — 输入法配置文件。
* `entry/src/main/resources/base/profile/main_pages.json` — 页面路由配置。
* `.github/workflows/build.yml` — 目录校验与条件触发 `hvigorw` 构建 `.hap` 的工作流。

### 直接放入环境与构建步骤
1. **下载或克隆** `abrit55/Reyo-ky` 的 `main` 分支。
2. **直接放入构建环境**：将 `entry/` 及相关代码直接放入 DevEco Studio 或 HarmonyOS Command Line Tools 工程对应位置，尽量保持原有路径不变。
3. **补全工程级构建文件（如缺失）**：根据所用 SDK 版本确认 `build-profile.json5`、`oh-package.json5` 和 `hvigorfile.ts` 等配置。
4. **配置签名并生成 `.hap`**：在本地或自托管 Runner 中完成签名与编译，导出 `*.hap` 安装包。
5. **测试与传播**：欢迎下载、完善、打包并分享给更多需要的人。

### CI / Runner 说明与安全提示
* GitHub 官方托管的 `ubuntu-latest` 默认不包含 HarmonyOS Command Line Tools（`hvigorw`、`ohpm`）；当未配置有效的 `HOS_SDK_HOME` 时，`Build HAP` 步骤会主动中止。
* **切勿将签名证书、私钥或密码提交到仓库**；如需自动化构建，请在受信任的自托管 Runner 中使用 GitHub Secrets。

---

## License

Add a `LICENSE` file (for example, MIT) in the repository root so forks, modifications, and redistributions have clear legal terms.
