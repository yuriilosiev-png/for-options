# Правила R8 для Crypto Options (включены с 2.5.2).
#
# Приложение — обёртка WebView: страница вызывает Java через window.AndroidBridge.
# R8 не видит эти вызовы и без правил удалил или переименовал бы методы моста —
# кнопки и пуш-алерты на странице молча перестали бы работать. Поэтому:

# 1. Все классы приложения сохраняются как есть (MainActivity, мост, сервис FCM).
-keep class com.options.analyst.** { *; }

# 2. На всякий случай — любые методы с @JavascriptInterface в любом классе.
-keepclassmembers class * {
    @android.webkit.JavascriptInterface <methods>;
}
-keepattributes JavascriptInterface
-keepattributes *Annotation*

# 3. Без переименования: стек-трейсы сбоев в Play Console остаются читаемыми,
#    и не нужно загружать файл деобфускации.
-dontobfuscate
