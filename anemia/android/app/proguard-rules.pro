# حماية كلاسات التعرف على النصوص في ML Kit من أداة R8
-keep class com.google.mlkit.vision.text.chinese.** { *; }
-keep class com.google.mlkit.vision.text.devanagari.** { *; }
-keep class com.google.mlkit.vision.text.japanese.** { *; }
-keep class com.google.mlkit.vision.text.korean.** { *; }

# سطر عام إضافي لمنع أخطاء كلاسات ML Kit الأخرى في الـ Release
-dontwarn com.google.mlkit.vision.text.**