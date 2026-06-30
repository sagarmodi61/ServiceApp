//
//  ServiceExtensions.swift
//  ServicesApp
//
//  Adds display-ready properties to ServiceStatus and Priority from the
//  ServicesSampleData SPM package.
//

import SwiftUI
import ServicesSampleData

// MARK: - ServiceStatus Display Helpers

extension ServiceStatus {

    /// Human-readable label for the status badge.
    var displayName: String {
        switch self {
        case .active:     return "Active"
        case .scheduled:  return "Scheduled"
        case .completed:  return "Completed"
        case .inProgress: return "In Progress"
        case .urgent:     return "Urgent"
        }
    }

    /// Semantic color for status badge background and foreground.
    var color: Color {
        switch self {
        case .active:     return Color(red: 0.27, green: 0.51, blue: 0.96) // Blue
        case .scheduled:  return Color(red: 0.40, green: 0.60, blue: 0.85) // Sky blue
        case .completed:  return Color(red: 0.20, green: 0.73, blue: 0.47) // Emerald
        case .inProgress: return Color(red: 0.96, green: 0.62, blue: 0.10) // Amber
        case .urgent:     return Color(red: 0.86, green: 0.26, blue: 0.25) // Crimson
        }
    }

    /// SF Symbol icon associated with each status.
    var iconName: String {
        switch self {
        case .active:     return "bolt.fill"
        case .scheduled:  return "clock.badge"
        case .completed:  return "checkmark.circle.fill"
        case .inProgress: return "arrow.clockwise"
        case .urgent:     return "exclamationmark.triangle.fill"
        }
    }
}

// MARK: - Priority Display Helpers

extension Priority {

    /// Human-readable priority label.
    var displayName: String {
        switch self {
        case .low:      return "Low"
        case .medium:   return "Medium"
        case .high:     return "High"
        case .critical: return "Critical"
        }
    }

    /// Semantic color for priority indicator.
    var color: Color {
        switch self {
        case .low:      return Color(red: 0.20, green: 0.73, blue: 0.47) // Emerald
        case .medium:   return Color(red: 0.96, green: 0.62, blue: 0.10) // Amber
        case .high:     return Color(red: 0.86, green: 0.26, blue: 0.25) // Crimson
        case .critical: return Color(red: 0.60, green: 0.10, blue: 0.70) // Purple
        }
    }

    /// SF Symbol icon for priority.
    var iconName: String {
        switch self {
        case .low:      return "arrow.down.circle"
        case .medium:   return "minus.circle"
        case .high:     return "arrow.up.circle.fill"
        case .critical: return "exclamationmark.3"
        }
    }
}
