//
//  ContentView.swift
//  onesignaltest
//
//  Created by Michael Miroshnikov on 24/08/2025.
//

import SwiftUI
import OneSignalFramework
import UserNotifications

struct ContentView: View {
    @State private var deviceState: String = "Загрузка..."
    @State private var pushToken: String = "Не получен"
    
    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "bell.badge")
                .imageScale(.large)
                .foregroundStyle(.tint)
                .font(.system(size: 50))
            
            Text("OneSignal Test App")
                .font(.title)
                .fontWeight(.bold)
            
            VStack(alignment: .leading, spacing: 10) {
                Text("Статус устройства:")
                    .fontWeight(.semibold)
                Text(deviceState)
                    .foregroundColor(.secondary)
                
                Text("Push Token:")
                    .fontWeight(.semibold)
                Text(pushToken)
                    .foregroundColor(.secondary)
                    .lineLimit(3)
            }
            .padding()
            .background(Color.gray.opacity(0.1))
            .cornerRadius(10)
            
            Button("Обновить статус") {
                updateDeviceInfo()
            }
            .buttonStyle(.borderedProminent)
            
            Button("Запросить разрешения") {
                OneSignalConfig.shared.requestNotificationPermission()
            }
            .buttonStyle(.bordered)
            .foregroundColor(.blue)
            
            Button("Отправить тестовое уведомление") {
                sendTestNotification()
            }
            .buttonStyle(.bordered)
            
            Button("Отправить удаленное уведомление") {
                sendRemoteTestNotification()
            }
            .buttonStyle(.bordered)
            .foregroundColor(.orange)
            .disabled(ProcessInfo.processInfo.environment["SIMULATOR_DEVICE_NAME"] != nil)
        }
        .padding()
        .onAppear {
            updateDeviceInfo()
        }
    }
    
    private func updateDeviceInfo() {
        // Получаем информацию о состоянии устройства через OneSignalConfig
        let subscriptionInfo = OneSignalConfig.shared.getSubscriptionInfo()
        
        if ProcessInfo.processInfo.environment["SIMULATOR_DEVICE_NAME"] != nil {
            deviceState = "Симулятор - OneSignal не поддерживается"
            pushToken = "Недоступно на симуляторе"
            print("⚠️ OneSignal push-уведомления не работают на симуляторе")
            print("Для тестирования используйте реальное устройство")
        } else {
            if let id = subscriptionInfo.id, !id.isEmpty {
                deviceState = "Подключено"
                pushToken = id
            } else {
                deviceState = "Не подключено"
                pushToken = "Не получен"
            }
            
            // Дополнительная информация о подписке
            print("Push Subscription ID: \(subscriptionInfo.id ?? "Не получен")")
            print("Push Subscription Token: \(subscriptionInfo.token ?? "Не получен")")
        }
    }
    
    private func sendTestNotification() {
        // Отправляем только локальное тестовое уведомление
        let content = UNMutableNotificationContent()
        content.title = "Тестовое уведомление"
        content.body = "OneSignal SDK работает!"
        content.sound = .default
        
        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: 1, repeats: false)
        let request = UNNotificationRequest(identifier: "test", content: content, trigger: trigger)
        
        UNUserNotificationCenter.current().add(request)
        
        print("Локальное уведомление отправлено")
    }
    
    private func sendRemoteTestNotification() {
        if ProcessInfo.processInfo.environment["SIMULATOR_DEVICE_NAME"] != nil {
            print("❌ Удаленные push-уведомления не работают на симуляторе")
            print("Подключите реальное устройство для тестирования OneSignal")
            return
        } else {
            // Отправляем реальное удаленное уведомление через OneSignal API
            OneSignalNotificationService.shared.sendTestNotification()
            
            print("Отправка удаленного уведомления через OneSignal API...")
        }
    }
}

#Preview {
    ContentView()
}


