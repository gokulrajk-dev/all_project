package com.example.f_background_service;

import android.content.Intent;

public class MyService extends android.app.Service {

    @Override
    public int onStartCommand(Intent intent, int flags, int startId) {

        // Restart Flutter Background Service
        Intent flutterService = new Intent(getApplicationContext(),
                id.flutter.flutter_background_service.BackgroundService.class);

        startService(flutterService);

        return START_STICKY;
    }

    @Override
    public void onTaskRemoved(Intent rootIntent) {

        // Auto-restart MyService
        Intent restartServiceIntent = new Intent(getApplicationContext(), MyService.class);
        startService(restartServiceIntent);

        // ALSO restart Flutter service
        Intent flutterService = new Intent(getApplicationContext(),
                id.flutter.flutter_background_service.BackgroundService.class);
        startService(flutterService);

        super.onTaskRemoved(rootIntent);
    }

    @Override
    public android.os.IBinder onBind(Intent intent) {
        return null;
    }
}
