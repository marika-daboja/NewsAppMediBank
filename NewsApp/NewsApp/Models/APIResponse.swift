//
//  APIResponse.swift
//  NewsApp
//
//  Created by Gosia Connors on 16/2/2026.
//

import Foundation

struct ArticlesResponse: Codable {
    let articles: [Article]
}

struct SourcesResponse: Codable {
    let sources: [Source]
}
