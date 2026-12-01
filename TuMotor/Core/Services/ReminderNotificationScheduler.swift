//
//  ReminderNotificationScheduler.swift
//  TuMotor
//
//  Programa notificaciones locales para vencimientos (documentos y mantenimientos).
//  Se reprograma cada vez que la app abre o cambian los datos.
//

import Foundation
import UserNotifications

struct ReminderNotificationScheduler {
    /// Días antes del vencimiento en los que se avisa.
    private let reminderOffsets: [Int] = [30, 7, 1]

    func requestAuthorization() async -> Bool {
        let center = UNUserNotificationCenter.current()
        return await (try? center.requestAuthorization(options: [.alert, .sound, .badge])) ?? false
    }

    /// Reprograma los recordatorios a partir de los próximos vencimientos.
    func schedule(upcoming: [UpcomingItem]) async throws {
        let center = UNUserNotificationCenter.current()
        center.removeAllPendingNotificationRequests()

        for item in upcoming {
            for offset in reminderOffsets {
                guard let fireDate = Calendar.current.date(
                    byAdding: .day,
                    value: -offset,
                    to: item.dueDate
                ), fireDate > .now else { continue }

                let content = UNMutableNotificationContent()
                content.title = "TuMotor · \(item.plate)"
                content.body = "\(item.title) vence el \(item.dueDate.formatted(date: .abbreviated, time: .omitted))."
                content.sound = .default

                let components = Calendar.current.dateComponents(
                    [.year, .month, .day, .hour, .minute],
                    from: fireDate
                )
                let trigger = UNCalendarNotificationTrigger(dateMatching: components, repeats: false)
                let request = UNNotificationRequest(
                    identifier: "\(item.id.uuidString)-\(offset)d",
                    content: content,
                    trigger: trigger
                )
                try await center.add(request)
            }
        }
    }
}
