//
//  MockNewsAPIService.swift
//  NewsApp
//
//  Created by Gosia Connors on 16/2/2026.
//

import XCTest
import SwiftUI
@testable import NewsApp

// MARK: - Mock Services

final class MockNewsAPIService: NewsAPIServiceProtocol {
    
    var fetchSourcesResult: [Source] = []
    var fetchHeadlinesResult: [Article] = []

    func fetchSources() async throws -> [Source] {
        return fetchSourcesResult
    }
    
    func fetchHeadlines(for sources: [String]) async throws -> [Article] {
        return fetchHeadlinesResult
    }
}

