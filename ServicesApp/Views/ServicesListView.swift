//
//  ServicesListView.swift
//  ServicesApp
//

import SwiftUI
import ServicesSampleData

struct ServicesListView: View {

    @StateObject private var viewModel = ServicesViewModel()

    var body: some View {
        NavigationStack {
            ZStack {
                Color(.systemBackground).ignoresSafeArea()

                if viewModel.isLoading {
                    loadingView
                } else if viewModel.filteredServices.isEmpty {
                    emptyStateView
                } else {
                    servicesList
                }
            }
            .navigationTitle("Services")
            .navigationBarTitleDisplayMode(.inline)
            .searchable(
                text: $viewModel.searchText,
                placement: .navigationBarDrawer(displayMode: .always),
                prompt: "Search"
            )
        }
    }

    // MARK: - List

    private var servicesList: some View {
        List {
            ForEach(viewModel.filteredServices) { service in
                NavigationLink(destination: ServiceDetailView(service: service)) {
                    ServiceRowView(service: service)
                }
                .listRowInsets(EdgeInsets(top: 0, leading: 16, bottom: 0, trailing: 16))
                .listRowSeparator(.visible)
            }
        }
        .listStyle(.plain)
        .refreshable {
            await viewModel.loadServices()
        }
    }

    // MARK: - Loading

    private var loadingView: some View {
        VStack(spacing: 16) {
            ProgressView()
                .scaleEffect(1.3)
            Text("Loading Services...")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    // MARK: - Empty State

    private var emptyStateView: some View {
        VStack(spacing: 12) {
            Image(systemName: viewModel.searchText.isEmpty ? "tray" : "magnifyingglass")
                .font(.system(size: 44))
                .foregroundStyle(.tertiary)

            Text(viewModel.searchText.isEmpty ? "No Services" : "No Results")
                .font(.headline)

            Text(viewModel.searchText.isEmpty
                 ? "Pull down to refresh."
                 : "No services match '\(viewModel.searchText)'.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
        }
        .padding(40)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

#Preview {
    ServicesListView()
}
