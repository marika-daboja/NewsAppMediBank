//
//  SourcesView.swift
//  NewsApp
//
//  Created by Gosia Connors on 16/2/2026.
//

import SwiftUI

struct SourcesView: View {
    @EnvironmentObject var sourcesStore: SourcesStore
    @StateObject private var viewModel = SourcesViewModel()

    var body: some View {
        NavigationView {
            List(viewModel.sources) { source in
                HStack {
                    Text(source.name)
                    Spacer()
                    if sourcesStore.selectedSources.contains(source.id) {
                        Image(systemName: "checkmark")
                            .foregroundColor(.blue)
                    }
                }
                .contentShape(Rectangle())
                .onTapGesture {
                    sourcesStore.toggleSelection(source)
                }
            }
            .navigationTitle("Sources")
            .onAppear {
                Task { await viewModel.fetchSources() }
            }
        }
    }
}
