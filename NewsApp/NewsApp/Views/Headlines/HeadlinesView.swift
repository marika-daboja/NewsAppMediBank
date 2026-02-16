//
//  HeadlinesView.swift
//  NewsApp
//
//  Created by Gosia Connors on 16/2/2026.
//

import SwiftUI

struct HeadlinesView: View {
    @ObservedObject var viewModel: HeadlinesViewModel
    @EnvironmentObject var bookmarkStore: BookmarkStore

    var body: some View {
        NavigationView {
            Group {
                if viewModel.isLoading {
                    ProgressView("Loading...")
                } else if viewModel.articles.isEmpty {
                    Text(viewModel.selectedSources.isEmpty
                         ? "No sources selected"
                         : "No articles available for the selected sources")
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                        .padding()
                } else {
                    List(viewModel.articles) { article in
                        // Row with NavigationLink for webview + separate bookmark button
                        HStack(alignment: .top) {
                            NavigationLink(destination: WebView(urlString: article.url)) {
                                ArticleRowContent(article: article)
                            }
                            .buttonStyle(PlainButtonStyle())

                            // Bookmark button
                            Button(action: {
                                bookmarkStore.toggleBookmark(article)
                            }) {
                                Image(systemName: bookmarkStore.isBookmarked(article)
                                      ? "bookmark.fill"
                                      : "bookmark")
                                    .foregroundColor(bookmarkStore.isBookmarked(article) ? .blue : .gray)
                            }
                            .buttonStyle(BorderlessButtonStyle())
                        }
                        .padding(.vertical, Constants.UI.compactSpacing)
                    }
                    .listStyle(.plain)
                }
            }
            .navigationTitle("Headlines")
        }
    }
}
