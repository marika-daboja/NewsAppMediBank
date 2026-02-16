//
//  SourcesStore.swift
//  NewsApp
//
//  Created by Gosia Connors on 16/2/2026.
//

import SwiftUI
import Combine

final class SourcesStore: ObservableObject {

    @Published var selectedSources: Set<String> = [] {
        didSet {
            save() // automatically save whenever selectedSources changes
        }
    }

    private let key = "selected_sources"

    init() {
        load()
    }

    // MARK: - Toggle by source ID
    func toggle(_ sourceId: String) {
        if selectedSources.contains(sourceId) {
            selectedSources.remove(sourceId)
        } else {
            selectedSources.insert(sourceId)
        }
    }

    // MARK: - Toggle by Source object
    func toggleSelection(_ source: Source) {
        if selectedSources.contains(source.id) {
            selectedSources.remove(source.id)
        } else {
            selectedSources.insert(source.id)
        }
    }

    // MARK: - Persistence
    private func save() {
        UserDefaults.standard.set(Array(selectedSources), forKey: key)
    }

    private func load() {
        if let saved = UserDefaults.standard.stringArray(forKey: key) {
            selectedSources = Set(saved)
        }
    }
}
