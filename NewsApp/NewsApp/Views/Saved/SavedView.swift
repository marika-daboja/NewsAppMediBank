//
//  SavedView.swift
//  NewsApp
//
//  Created by Gosia Connors on 16/2/2026.
//

import SwiftUI
import Foundation

struct SavedView: View {
    @EnvironmentObject var bookmarkStore: BookmarkStore

    var body: some View {
        NavigationStack {
            if bookmarkStore.savedArticles.isEmpty {
                VStack(spacing: Constants.UI.extraLargeSpacing) {
                    Image(systemName: "bookmark.slash")
                        .resizable()
                        .frame(width: Constants.UI.frameSize, height: Constants.UI.frameSize)
                        .foregroundColor(.gray)
                    Text("No saved articles yet")
                        .font(.headline)
                    Text("Tap the bookmark icon in Headlines to save articles.")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                        .multilineTextAlignment(.center)
                }
                .padding()
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else {
                List {
                    ForEach(bookmarkStore.savedArticles) { article in
                        Button {
                            // Open WebView
                            selectedArticle = article
                            showDetail = true
                        } label: {
                            SavedArticleRowView(article: article)
                        }
                        .buttonStyle(.plain) // removes default chevron
                    }
                    .onDelete { indexSet in
                        for index in indexSet {
                            let article = bookmarkStore.savedArticles[index]
                            bookmarkStore.delete(article)
                        }
                    }
                }
                .listStyle(.plain)
                .navigationTitle("Saved")
                .sheet(item: $selectedArticle) { article in
                    ArticleDetailView(article: article)
                }
            }
        }
    }

    // MARK: - WebView presentation
    @State private var selectedArticle: Article? = nil
    @State private var showDetail = false
}
