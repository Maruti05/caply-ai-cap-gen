package com.vedica.labs.ind.app.caply

import android.os.Bundle
import androidx.activity.enableEdgeToEdge
import io.flutter.embedding.android.FlutterFragmentActivity

class MainActivity : FlutterFragmentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        // Apply after super.onCreate so Flutter's legacy status bar scrim
        // (configureStatusBarForFullscreenFlutterExperience) is replaced.
        enableEdgeToEdge()
    }
}
