//
//  ArticleRowContent.swift
//  NewsApp
//
//  Created by Gosia Connors on 16/2/2026.
//

import SwiftUI

struct ArticleRowContent: View {
    let article: Article

    var body: some View {
        HStack(alignment: .top) {
            // Thumbnail
            if let urlString = article.urlToImage,
               let url = URL(string: urlString) {
                AsyncImage(url: url) { image in
                    image.resizable()
                         .scaledToFill()
                } placeholder: {
                    Color.gray.opacity(Constants.UI.opacity)
                }
                .frame(width: Constants.UI.thumbnailSize, height: Constants.UI.thumbnailSize)
                .clipped()
                .cornerRadius(Constants.UI.standardSpacing)
            }

            // Title + description
            VStack(alignment: .leading, spacing: Constants.UI.compactSpacing) {
                Text(article.title)
                    .font(.headline)
                if let desc = article.description {
                    Text(desc)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .lineLimit(3)
                }
                if let author = article.author {
                    Text(author)
                        .font(.caption)
                        .foregroundColor(.gray)
                }
            }
        }
    }
}
