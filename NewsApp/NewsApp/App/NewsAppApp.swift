//
//  NewsAppApp.swift
//  NewsApp
//
//  Created by Gosia Connors on 16/2/2026.
//
import SwiftUI

@main
struct NewsAppApp: App {
    @StateObject private var sourcesStore = SourcesStore()
    @StateObject private var bookmarkStore = BookmarkStore()
    private let service = NewsAPIService()

    var body: some Scene {
        WindowGroup {
            RootTabView(service: service)
                .environmentObject(sourcesStore)
                .environmentObject(bookmarkStore)
        }
    }
}
