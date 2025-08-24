//
//  OneSignalConfig.swift
//  onesignaltest
//
//  Created by Michael Miroshnikov on 24/08/2025.
//

import Foundation
import OneSignalFramework

class OneSignalConfig: NSObject {
    static let shared = OneSignalConfig()
    
    private let appId = "6cdd169d-32d7-49b2-abc4-3bafb25ad869"
    
    private override init() {
        super.init()
    }
    
    func configure() {
        // Инициализация OneSignal БЕЗ автоматического запроса разрешений
        OneSignal.initialize(appId, withLaunchOptions: nil)
        
        print("OneSignal инициализирован с App ID: \(appId)")
        print("OneSignal автоматически запросит разрешения при необходимости")
    }
    
    // Отдельный метод для запроса разрешений (вызывается по кнопке)
    func requestNotificationPermission() {
        OneSignal.Notifications.requestPermission({ accepted in
            print("Разрешение на уведомления: \(accepted)")
            
            if accepted {
                // Подписываемся на push-уведомления
                OneSignal.User.pushSubscription.optIn()
                print("Пользователь подписан на push-уведомления")
            } else {
                print("Пользователь отклонил push-уведомления")
            }
        }, fallbackToSettings: true)
    }
    
    // Метод для отправки тестового уведомления через OneSignal Dashboard
    func sendTestNotification() {
        print("Для отправки тестового уведомления используйте OneSignal Dashboard")
        print("App ID: \(appId)")
    }
    
    // Получить информацию о подписке
    func getSubscriptionInfo() -> (id: String?, token: String?) {
        let subscription = OneSignal.User.pushSubscription
        return (subscription.id, subscription.token)
    }
}
