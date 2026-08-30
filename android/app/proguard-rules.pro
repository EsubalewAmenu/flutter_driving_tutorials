# Flutter and Google Mobile Ads publish their required consumer rules.
# Keep project-specific rules in this file when reflection-based libraries are added.

# Room creates generated database implementations through reflection.
-keepclassmembers class * extends androidx.room.RoomDatabase {
    <init>();
}
