//
//  SavedArticleRowView.swift
//  NewsApp
//
//  Created by Gosia Connors on 16/2/2026.
//

import SwiftUI

struct SavedArticleRowView: View {
    let article: Article

    var body: some View {
        HStack(alignment: .top, spacing: Constants.UI.largeSpacing) {

            // Thumbnail
            AsyncImage(url: URL(string: article.urlToImage ?? "")) { phase in
                switch phase {
                case .empty:
                    Color.gray.opacity(Constants.UI.opacity)
                        .overlay(ProgressView())
                case .success(let image):
                    image
                        .resizable()
                        .scaledToFill()
                case .failure(_):
                    Color.gray.opacity(Constants.UI.opacity)
                        .overlay(
                            Image(systemName: "photo")
                                .font(.largeTitle)
                                .foregroundColor(.white)
                        )
                @unknown default:
                    EmptyView()
                }
            }
            .frame(width: Constants.UI.thumbnailSize, height: Constants.UI.thumbnailSize)
            .clipped()
            .cornerRadius(Constants.UI.cornerRadius)

            // Article Info
            VStack(alignment: .leading, spacing: Constants.UI.compactSpacing) {
                Text(article.title)
                    .font(.headline)
                    .lineLimit(2)

                if let description = article.description {
                    Text(description)
                        .font(.subheadline)
                        .lineLimit(3)
                        .foregroundColor(.gray)
                }

                if let author = article.author {
                    Text(author)
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }

            Spacer()
        }
        .padding(.vertical, Constants.UI.standardSpacing)
    }
}
