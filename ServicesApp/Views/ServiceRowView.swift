//
//  ServiceRowView.swift
//  ServicesApp
//

import SwiftUI
import ServicesSampleData

// MARK: - Service Row

/// Plain list row matching the reference design:
/// Title + priority dot | customer icon + name | description icon + text | status badge + date
struct ServiceRowView: View {
    let service: Service

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {

            // ── Row 1: Title + Priority dot ──────────────────────────────
            HStack(alignment: .top, spacing: 8) {
                Text(service.title)
                    .font(.headline)
                    .fontWeight(.bold)
                    .foregroundStyle(.primary)
                    .fixedSize(horizontal: false, vertical: true)
                Spacer(minLength: 8)
                Circle()
                    .fill(service.priority.color)
                    .frame(width: 10, height: 10)
                    .padding(.top, 4)
            }

            // ── Row 2: Customer ──────────────────────────────────────────
            HStack(spacing: 8) {
                CircleIcon(systemName: "person.fill")
                Text(service.customerName)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
            }

            // ── Row 3: Description ───────────────────────────────────────
            HStack(alignment: .top, spacing: 8) {
                CircleIcon(systemName: "doc.fill")
                Text(service.description)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .lineLimit(2)
                    .fixedSize(horizontal: false, vertical: true)
            }

            // ── Row 4: Status badge + Date ───────────────────────────────
            HStack {
                StatusBadgeView(status: service.status)
                Spacer()
                Text(service.scheduledDate.smartFormattedDate())
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            .padding(.top, 2)
        }
        .padding(.vertical, 12)
    }
}

// MARK: - Status Badge

struct StatusBadgeView: View {
    let status: ServiceStatus

    var body: some View {
        Text(status.displayName)
            .font(.caption)
            .fontWeight(.medium)
            .padding(.horizontal, 10)
            .padding(.vertical, 4)
            .background(status.color.opacity(0.15))
            .foregroundStyle(status.color)
            .clipShape(Capsule())
    }
}

// MARK: - Circle Icon Helper

/// Small blue-tinted circle with an SF Symbol inside — matches reference icon style.
struct CircleIcon: View {
    let systemName: String
    var size: CGFloat = 22
    var iconSize: CGFloat = 11
    var tint: Color = .blue

    var body: some View {
        ZStack {
            Circle()
                .fill(tint.opacity(0.12))
                .frame(width: size, height: size)
            Image(systemName: systemName)
                .font(.system(size: iconSize, weight: .medium))
                .foregroundStyle(tint)
        }
    }
}

// MARK: - Preview

#Preview {
    List {
        ServiceRowView(service: SampleData.generateSingleService())
        ServiceRowView(service: SampleData.generateSingleService())
    }
    .listStyle(.plain)
}
