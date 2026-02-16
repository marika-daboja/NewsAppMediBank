//
//  SourcesViewModelTests.swift
//  NewsApp
//
//  Created by Gosia Connors on 16/2/2026.
//

import XCTest
import SwiftUI
@testable import NewsApp

final class SourcesViewModelTests: XCTestCase {
    func testFetchSources_returnsSources() async {
        let mockService = MockNewsAPIService()
        let source1 = Source(id: "1", name: "CNN")
        let source2 = Source(id: "2", name: "BBC")
        mockService.fetchSourcesResult = [source1, source2]

        let viewModel = await MainActor.run {
            SourcesViewModel(service: mockService)
        }

        await viewModel.fetchSources()
        let sources = await MainActor.run { viewModel.sources }

        XCTAssertEqual(sources.count, 2)
        XCTAssertTrue(sources.contains(source1))
        XCTAssertTrue(sources.contains(source2))
    }
}
