//
//  onesignaltestApp.swift
//  onesignaltest
//
//  Created by Michael Miroshnikov on 24/08/2025.
//

import SwiftUI
import OneSignalFramework

@main
struct onesignaltestApp: App {
    init() {
        // Инициализация OneSignal через конфигурационный класс
        OneSignalConfig.shared.configure()
    }
    
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
