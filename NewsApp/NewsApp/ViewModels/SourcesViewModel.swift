//
//  SourcesViewModel.swift
//  NewsApp
//
//  Created by Gosia Connors on 16/2/2026.
//

import SwiftUI
import Combine

@MainActor
final class SourcesViewModel: ObservableObject {
    @Published var sources: [Source] = []
    private let service: NewsAPIServiceProtocol

    // Add a parameter with default
    init(service: NewsAPIServiceProtocol = NewsAPIService()) {
        self.service = service
    }

    func fetchSources() async {
        do {
            sources = try await service.fetchSources()
        } catch {
            sources = []
        }
    }
}
