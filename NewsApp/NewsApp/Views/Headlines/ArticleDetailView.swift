//
//  ArticleDetailView.swift
//  NewsApp
//
//  Created by Gosia Connors on 16/2/2026.
//

import SwiftUI

struct ArticleDetailView: View {
    let article: Article

    var body: some View {
        if let url = URL(string: article.url) {
            WebView(url: url)
                .navigationTitle(article.title)
                .navigationBarTitleDisplayMode(.inline)
        } else {
            Text("Invalid URL")
                .foregroundColor(.red)
                .navigationTitle("Error")
        }
    }
}
