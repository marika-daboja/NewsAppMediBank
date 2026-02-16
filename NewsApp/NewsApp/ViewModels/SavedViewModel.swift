//
//  SavedViewModel.swift
//  NewsApp
//
//  Created by Gosia Connors on 16/2/2026.
//

import SwiftUI
import Combine

@MainActor
final class SavedViewModel: ObservableObject {
    @Published private(set) var savedArticles: [Article] = []

    private let bookmarkStore: BookmarkStore

    init(bookmarkStore: BookmarkStore) {
        self.bookmarkStore = bookmarkStore

        // Bind store updates
        bookmarkStore.$savedArticles
            .receive(on: DispatchQueue.main)
            .assign(to: &$savedArticles)
    }

    func delete(at indexSet: IndexSet) {
        // Capture articles safely before deleting
        let articlesToDelete = indexSet.compactMap { savedArticles[safe: $0] }
        for article in articlesToDelete {
            bookmarkStore.delete(article)
        }
    }

    func isBookmarked(_ article: Article) -> Bool {
        savedArticles.contains { $0.id == article.id }
    }
}

extension Array {
    subscript(safe index: Index) -> Element? {
        return indices.contains(index) ? self[index] : nil
    }
}
