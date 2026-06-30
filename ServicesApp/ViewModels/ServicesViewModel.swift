//
//  ServicesViewModel.swift
//  ServicesApp
//

import Foundation
import Combine
import ServicesSampleData

/// ViewModel for the Services list screen.
/// Uses Combine to power a 300ms-debounced search pipeline across
/// title, customerName, and description fields.
@MainActor
final class ServicesViewModel: ObservableObject {

    // MARK: - Published State

    /// The text the user has typed in the search bar.
    @Published var searchText: String = ""

    /// The currently visible (filtered) services list.
    @Published var filteredServices: [Service] = []

    /// Whether data is currently being loaded.
    @Published var isLoading: Bool = false

    // MARK: - Private

    private var allServices: [Service] = []
    private var cancellables = Set<AnyCancellable>()

    // MARK: - Init

    init() {
        setupSearchPipeline()
        Task {
            await loadServices()
        }
    }

    // MARK: - Public

    /// Loads (or reloads) services with a simulated 2-3 second network delay.
    /// Call this from the `refreshable` modifier for pull-to-refresh.
    func loadServices() async {
        isLoading = true
        // Simulate 2.5 second network delay
        try? await Task.sleep(nanoseconds: 2_500_000_000)
        allServices = SampleData.generateServices(count: 20)
        applyFilter(query: searchText)
        isLoading = false
    }

    // MARK: - Private Combine Setup

    /// Wires up the Combine search pipeline:
    /// $searchText → debounce(300ms) → removeDuplicates → filter
    private func setupSearchPipeline() {
        $searchText
            .debounce(for: .milliseconds(300), scheduler: RunLoop.main)
            .removeDuplicates()
            .sink { [weak self] query in
                self?.applyFilter(query: query)
            }
            .store(in: &cancellables)
    }

    /// Filters `allServices` case-insensitively across title, customerName, and description.
    private func applyFilter(query: String) {
        guard !query.trimmingCharacters(in: .whitespaces).isEmpty else {
            filteredServices = allServices
            return
        }
        let q = query.lowercased()
        filteredServices = allServices.filter {
            $0.title.lowercased().contains(q) ||
            $0.customerName.lowercased().contains(q) ||
            $0.description.lowercased().contains(q)
        }
    }
}
