package com.example.belgorod_shelter

import android.app.Application
import com.yandex.mapkit.MapKitFactory

class MainApplication : Application() {
    override fun onCreate() {
        super.onCreate()
        MapKitFactory.setApiKey("dc7b49ae-204e-446e-a0f2-89608095f72a")
    }
}
