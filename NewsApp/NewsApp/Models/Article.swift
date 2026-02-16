//
//  Article.swift
//  NewsApp
//
//  Created by Gosia Connors on 16/2/2026.
//

import Foundation

struct Article: Codable, Identifiable, Hashable {
    var id: String { url }  // URL as unique identifier
    let title: String
    let description: String?
    let author: String?
    let url: String
    let urlToImage: String?
}
