//
//  BookmarkStore.swift
//  NewsApp
//
//  Created by Gosia Connors on 16/2/2026.
//

import Foundation
import Combine

@MainActor
final class BookmarkStore: ObservableObject {

    @Published private(set) var savedArticles: [Article] = []

    private let fileURL: URL

    init() {
        let documents = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
        fileURL = documents.appendingPathComponent("bookmarks.json")
        load()
    }

    func toggleBookmark(_ article: Article) {
        if savedArticles.contains(article) {
            savedArticles.removeAll { $0.id == article.id }
        } else {
            savedArticles.append(article)
        }
        save()
    }

    func delete(_ article: Article) {
        savedArticles.removeAll { $0.id == article.id }
        save()
    }

    func isBookmarked(_ article: Article) -> Bool {
        savedArticles.contains { $0.id == article.id }
    }

    private func save() {
        do {
            let data = try JSONEncoder().encode(savedArticles)
            try data.write(to: fileURL)
        } catch {
            print("Failed to save bookmarks:", error)
        }
    }

    private func load() {
        guard let data = try? Data(contentsOf: fileURL) else { return }
        savedArticles = (try? JSONDecoder().decode([Article].self, from: data)) ?? []
    }
}
