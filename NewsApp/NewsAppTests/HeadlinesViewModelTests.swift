//
//  HeadlinesViewModelTests.swift
//  NewsApp
//
//  Created by Gosia Connors on 16/2/2026.
//

import XCTest
import SwiftUI
@testable import NewsApp

@MainActor
final class HeadlinesViewModelTests: XCTestCase {
    
    func testFetchArticles_whenNoSources_returnsEmpty() async {
        let mockService = MockNewsAPIService()
        let sourcesStore = SourcesStore()
        
        let viewModel = await MainActor.run {
            HeadlinesViewModel(sourcesStore: sourcesStore, service: mockService)
        }
        
        await viewModel.fetch()
        await Task.yield()
        
        let articles = await MainActor.run { viewModel.articles }
        XCTAssertTrue(articles.isEmpty)
    }
    
    func testFetchArticles_returnsCorrectArticles() async {
        let mockService = MockNewsAPIService()
        let article1 = Article(title: "Title 1", description: nil, author: nil, url: "url1", urlToImage: nil)
        let article2 = Article(title: "Title 2", description: nil, author: nil, url: "url2", urlToImage: nil)
        mockService.fetchHeadlinesResult = [article1, article2]
        
        let sourcesStore = SourcesStore()
        sourcesStore.selectedSources = ["cnn"]
        
        let viewModel = await MainActor.run {
            HeadlinesViewModel(sourcesStore: sourcesStore, service: mockService)
        }
        await viewModel.fetch()
        await Task.yield()
        
        let articles = await MainActor.run { viewModel.articles }
        
        XCTAssertEqual(articles.count, 2)
        XCTAssertTrue(articles.contains(where: { $0.id == article1.id }))
        XCTAssertTrue(articles.contains(where: { $0.id == article2.id }))
    }
}
