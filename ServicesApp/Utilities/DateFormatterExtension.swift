//
//  DateFormatterExtension.swift
//  ServicesApp
//

import Foundation

extension String {
    /// Formats an ISO 8601 date string smartly relative to today:
    /// - "Today, 2:30 PM"
    /// - "Tomorrow, 10:00 AM"
    /// - "Yesterday, 3:00 PM"
    /// - "15/11/2024, 2:30 PM" for all other dates
    ///
    /// The ServicesSampleData package stores dates as ISO 8601 strings
    /// via `ISO8601DateFormatter`, so we parse with that first.
    func smartFormattedDate() -> String {
        // Try ISO8601 first (matches what SampleData package generates)
        var parsedDate: Date?

        let isoFormatter = ISO8601DateFormatter()
        parsedDate = isoFormatter.date(from: self)

        // Fallback: try common alternate formats
        if parsedDate == nil {
            let fallbackFormatter = DateFormatter()
            fallbackFormatter.locale = Locale(identifier: "en_US_POSIX")
            for format in ["yyyy-MM-dd'T'HH:mm:ss", "yyyy-MM-dd HH:mm:ss", "yyyy-MM-dd"] {
                fallbackFormatter.dateFormat = format
                if let d = fallbackFormatter.date(from: self) {
                    parsedDate = d
                    break
                }
            }
        }

        guard let date = parsedDate else { return self }

        // 12-hour time format with AM/PM
        let timeFormatter = DateFormatter()
        timeFormatter.locale = Locale(identifier: "en_US_POSIX")
        timeFormatter.dateFormat = "h:mm a"
        let timeString = timeFormatter.string(from: date)

        let calendar = Calendar.current

        if calendar.isDateInToday(date) {
            return "Today, \(timeString)"
        } else if calendar.isDateInTomorrow(date) {
            return "Tomorrow, \(timeString)"
        } else if calendar.isDateInYesterday(date) {
            return "Yesterday, \(timeString)"
        } else {
            let datePartFormatter = DateFormatter()
            datePartFormatter.locale = Locale(identifier: "en_US_POSIX")
            datePartFormatter.dateFormat = "dd/MM/yyyy"
            return "\(datePartFormatter.string(from: date)), \(timeString)"
        }
    }
}
