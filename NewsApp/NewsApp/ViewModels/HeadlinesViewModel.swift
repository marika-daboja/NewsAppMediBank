//
//  HeadlinesViewModel.swift
//  NewsApp
//
//  Created by Gosia Connors on 16/2/2026.
//

import Combine
import SwiftUI

@MainActor
final class HeadlinesViewModel: ObservableObject {

    @Published var articles: [Article] = []
    @Published var isLoading = false

    private var service: NewsAPIServiceProtocol
    private var sourcesStore: SourcesStore
    private var cancellables = Set<AnyCancellable>()

    init(sourcesStore: SourcesStore, service: NewsAPIServiceProtocol) {
        self.sourcesStore = sourcesStore
        self.service = service
        observeSources()
    }

    // Expose selected sources to the view
    var selectedSources: [String] {
        Array(sourcesStore.selectedSources)
    }

    func fetch() async {
        guard !sourcesStore.selectedSources.isEmpty else {
            articles = []
            return
        }

        isLoading = true
        defer { isLoading = false }

        do {
            articles = try await service.fetchHeadlines(
                for: Array(sourcesStore.selectedSources)
            )
        } catch {
            print("Failed to fetch headlines:", error)
            articles = []
        }
    }

    // Observe changes in selectedSources
    private func observeSources() {
        sourcesStore.$selectedSources
            .sink { [weak self] _ in
                Task { await self?.fetch() }
            }
            .store(in: &cancellables)
    }

    // Allow setting sourcesStore from environment
    func setSourcesStore(_ store: SourcesStore) {
        // Remove old subscriptions
        cancellables.removeAll()
        self.sourcesStore = store
        observeSources()
    }
}
