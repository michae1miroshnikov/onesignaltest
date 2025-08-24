//
//  OneSignalNotificationService.swift
//  onesignaltest
//
//  Created by Michael Miroshnikov on 24/08/2025.
//

import Foundation

class OneSignalNotificationService {
    static let shared = OneSignalNotificationService()
    
    // OneSignal REST API ключи
    private let appId = "6cdd169d-32d7-49b2-abc4-3bafb25ad869"
    
    // 🔑 REST API КЛЮЧ НАСТРОЕН:
    // Ключ получен из OneSignal Dashboard
    // Settings → Keys & IDs → + Add Key
    private let restApiKey = "os_v2_app_ntornhjs25e3fk6ehox3ewwynfjh3zjtvuvegwvbvu7jjmpisehsegbmvlimggy6ephxd7gkfe2gxbzs4ows7byul6jtywjha7pidny"
    
    private init() {}
    
    func sendNotification(title: String, message: String, playerIds: [String]? = nil) {
        // Проверяем, настроен ли API ключ
        if restApiKey == "YOUR_REST_API_KEY" {
            print("❌ REST API ключ не настроен!")
            print("📋 Инструкция по настройке:")
            print("1. Зайдите на https://app.onesignal.com")
            print("2. Найдите ваше приложение")
            print("3. Перейдите в Settings → Keys & IDs")
            print("4. Скопируйте 'REST API Key'")
            print("5. Замените 'YOUR_REST_API_KEY' в OneSignalNotificationService.swift")
            return
        }
        
        // URL для OneSignal REST API
        let url = URL(string: "https://onesignal.com/api/v1/notifications")!
        
        // Подготавливаем данные для отправки
        var requestData: [String: Any] = [
            "app_id": appId,
            "headings": ["en": title],
            "contents": ["en": message],
            "included_segments": ["All"] // Отправляем всем подписчикам
        ]
        
        // Если указаны конкретные player IDs, отправляем только им
        if let playerIds = playerIds, !playerIds.isEmpty {
            requestData["include_player_ids"] = playerIds
            requestData.removeValue(forKey: "included_segments")
        }
        
        // Создаем HTTP запрос
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue("Basic \(restApiKey)", forHTTPHeaderField: "Authorization")
        
        do {
            request.httpBody = try JSONSerialization.data(withJSONObject: requestData)
        } catch {
            print("Ошибка создания JSON: \(error)")
            return
        }
        
        // Отправляем запрос
        URLSession.shared.dataTask(with: request) { data, response, error in
            if let error = error {
                print("Ошибка отправки уведомления: \(error)")
                return
            }
            
            if let data = data {
                do {
                    let json = try JSONSerialization.jsonObject(with: data)
                    print("Ответ OneSignal API: \(json)")
                    
                    // Проверяем на ошибки
                    if let jsonDict = json as? [String: Any],
                       let errors = jsonDict["errors"] as? [String] {
                        print("❌ Ошибки OneSignal API:")
                        for error in errors {
                            print("   - \(error)")
                        }
                    } else {
                        print("✅ Уведомление успешно отправлено!")
                    }
                } catch {
                    print("Ошибка парсинга ответа: \(error)")
                }
            }
        }.resume()
    }
    
    // Метод для отправки тестового уведомления
    func sendTestNotification() {
        sendNotification(
            title: "Тестовое уведомление",
            message: "Это тестовое push-уведомление от OneSignal!"
        )
    }
}
