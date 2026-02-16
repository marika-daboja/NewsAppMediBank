//
//  SavedViewModelTests.swift
//  NewsApp
//
//  Created by Gosia Connors on 16/2/2026.
//


import XCTest
import SwiftUI
@testable import NewsApp
import Combine

@MainActor
final class SavedViewModelSimpleTests: XCTestCase {
    func testSaveAndDeleteArticle() async {
        let article = Article(title: "Test", description: nil, author: nil, url: "url", urlToImage: nil)
        let store = BookmarkStore()
        let viewModel = SavedViewModel(bookmarkStore: store)
        
        store.toggleBookmark(article)
        await Task.yield()
        
        XCTAssertTrue(viewModel.savedArticles.contains(where: { $0.id == article.id }))
        XCTAssertTrue(viewModel.isBookmarked(article))
        
        // Delete the article
        viewModel.delete(at: IndexSet(integer: 0))
        await Task.yield()
        
        XCTAssertTrue(viewModel.savedArticles.isEmpty)
        XCTAssertFalse(viewModel.isBookmarked(article))
        XCTAssertTrue(store.savedArticles.isEmpty)
    }
}
