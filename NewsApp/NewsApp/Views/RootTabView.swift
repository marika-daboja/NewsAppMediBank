//
//  RootTabView.swift
//  NewsApp
//
//  Created by Gosia Connors on 16/2/2026.
//

import SwiftUI
import Combine

struct RootTabView: View {
    @EnvironmentObject var sourcesStore: SourcesStore
    @EnvironmentObject var bookmarkStore: BookmarkStore

    @StateObject private var headlinesVM: HeadlinesViewModel

    init(service: NewsAPIServiceProtocol) {
        let sourcesStore = SourcesStore()
        _headlinesVM = StateObject(wrappedValue:
            HeadlinesViewModel(sourcesStore: sourcesStore, service: service)
        )
    }

    var body: some View {
        TabView {
            HeadlinesView(viewModel: headlinesVM)
                .tabItem { Label("Headlines", systemImage: "newspaper") }

            SourcesView()
                .tabItem { Label("Sources", systemImage: "list.bullet") }

            SavedView()
                .tabItem { Label("Saved", systemImage: "bookmark") }
        }
        .onAppear {
            headlinesVM.setSourcesStore(sourcesStore)
        }
    }
}
