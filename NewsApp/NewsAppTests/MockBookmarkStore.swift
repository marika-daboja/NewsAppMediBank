//
//  MockBookmarkStore.swift
//  NewsApp
//
//  Created by Gosia Connors on 16/2/2026.
//

import XCTest
import SwiftUI
@testable import NewsApp


@MainActor
final class MockBookmarkStore {
    private let store: BookmarkStore

    init() {
        store = BookmarkStore()
    }

    var savedArticles: [Article] {
        store.savedArticles
    }

    func toggleBookmark(_ article: Article) {
        store.toggleBookmark(article)
    }

    func delete(_ article: Article) {
        store.delete(article)
    }

    func addArticle(_ article: Article) {
        if !store.savedArticles.contains(where: { $0.id == article.id }) {
            store.toggleBookmark(article)
        }
    }
}
