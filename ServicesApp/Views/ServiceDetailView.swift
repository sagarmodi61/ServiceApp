//
//  ServiceDetailView.swift
//  ServicesApp
//
//  Matches reference design:
//  • Map at the TOP (full-width, rounded)
//  • Title + Status badge on same row
//  • Labeled rows: blue circle icon + bold title + value
//  • No section backgrounds — clean white
//

import SwiftUI
import MapKit
import ServicesSampleData

// MARK: - Map Annotation Model

struct ServiceLocation: Identifiable {
    let id = UUID()
    let coordinate: CLLocationCoordinate2D
}

// MARK: - Detail View

struct ServiceDetailView: View {
    let service: Service

    // Hardcoded coordinates – Apple Park, Cupertino, CA
    private static let lat: Double = 37.3349
    private static let lon: Double = -122.0090

    private let mapLocation = ServiceLocation(
        coordinate: CLLocationCoordinate2D(latitude: lat, longitude: lon)
    )

    @State private var region = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: lat, longitude: lon),
        span: MKCoordinateSpan(latitudeDelta: 0.012, longitudeDelta: 0.012)
    )

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {

                // ── Map at top ──────────────────────────────────────────
                mapSection

                // ── Title + Status badge ────────────────────────────────
                HStack(alignment: .center, spacing: 10) {
                    Text(service.title)
                        .font(.title2)
                        .fontWeight(.bold)
                        .fixedSize(horizontal: false, vertical: true)
                    Spacer()
                    StatusBadgeView(status: service.status)
                }
                .padding(.horizontal, 16)
                .padding(.top, 14)
                .padding(.bottom, 8)

                Divider()

                // ── Detail rows ─────────────────────────────────────────
                DetailInfoRow(
                    systemName: "person.fill",
                    title: "Customer",
                    value: service.customerName
                )

                DetailInfoRow(
                    systemName: "doc.fill",
                    title: "Description",
                    value: service.description
                )

                DetailInfoRow(
                    systemName: "clock.fill",
                    title: "Scheduled Time",
                    value: service.scheduledDate.smartFormattedDate()
                )

                DetailInfoRow(
                    systemName: "mappin.fill",
                    title: "Location",
                    value: service.location
                )

                DetailInfoRow(
                    systemName: "note.text",
                    title: "Service Notes",
                    value: service.serviceNotes.isEmpty ? "No notes provided." : service.serviceNotes,
                    isLast: true
                )

                Spacer(minLength: 32)
            }
        }
        .background(Color(.systemBackground))
        .navigationTitle("Service Detail")
        .navigationBarTitleDisplayMode(.inline)
    }

    // MARK: - Map

    private var mapSection: some View {
        Map(
            coordinateRegion: $region,
            interactionModes: [.zoom, .pan],
            annotationItems: [mapLocation]
        ) { location in
            MapMarker(coordinate: location.coordinate, tint: .blue)
        }
        .frame(height: 210)
        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
        .padding(.horizontal, 16)
        .padding(.top, 12)
        .overlay(alignment: .bottomTrailing) {
            Button {
                openInAppleMaps()
            } label: {
                Image(systemName: "arrow.up.right.square.fill")
                    .font(.title3)
                    .foregroundStyle(.white)
                    .shadow(radius: 2)
            }
            .padding(.trailing, 28)
            .padding(.bottom, 10)
        }
    }

    // MARK: - Apple Maps

    private func openInAppleMaps() {
        let coordinate = mapLocation.coordinate
        let placemark = MKPlacemark(coordinate: coordinate)
        let mapItem = MKMapItem(placemark: placemark)
        mapItem.name = service.location
        mapItem.openInMaps()
    }
}

// MARK: - Detail Info Row

/// A single labeled row matching the reference:
/// [blue circle icon]  Title (bold)
///                     Value text (secondary)
struct DetailInfoRow: View {
    let systemName: String
    let title: String
    let value: String
    var isLast: Bool = false

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack(alignment: .top, spacing: 12) {
                CircleIcon(systemName: systemName, size: 32, iconSize: 15)
                    .padding(.top, 2)

                VStack(alignment: .leading, spacing: 3) {
                    Text(title)
                        .font(.subheadline)
                        .fontWeight(.semibold)
                        .foregroundStyle(.primary)
                    Text(value)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 14)

            if !isLast {
                Divider()
                    .padding(.leading, 60)
            }
        }
    }
}

// MARK: - Preview

#Preview {
    NavigationStack {
        ServiceDetailView(service: SampleData.generateSingleService())
    }
}
