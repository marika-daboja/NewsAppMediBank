//
//  NewsAPIService.swift
//  NewsApp
//
//  Created by Gosia Connors on 16/2/2026.
//

import Foundation

protocol NewsAPIServiceProtocol {
    func fetchSources() async throws -> [Source]
    func fetchHeadlines(for sources: [String]) async throws -> [Article]
}

final class NewsAPIService: NewsAPIServiceProtocol {

    private let apiKey = "cf3c34e062aa45418a28e7fcef0d6826"
    private let baseURL = "https://newsapi.org/v2"

    func fetchHeadlines(for sources: [String]) async throws -> [Article] {
        let sourcesString = sources.joined(separator: ",")
        let urlString = "\(baseURL)/top-headlines?sources=\(sourcesString)&apiKey=\(apiKey)"
        guard let url = URL(string: urlString) else { throw URLError(.badURL) }

        let response: ArticlesResponse = try await APIClient.shared.fetch(url: url)
        return response.articles
    }

    func fetchSources() async throws -> [Source] {
        let urlString = "\(baseURL)/top-headlines/sources?language=en&apiKey=\(apiKey)"
        guard let url = URL(string: urlString) else { throw URLError(.badURL) }

        let response: SourcesResponse = try await APIClient.shared.fetch(url: url)
        return response.sources
    }
}
