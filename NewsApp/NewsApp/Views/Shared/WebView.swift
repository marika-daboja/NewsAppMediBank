//
//  WebView.swift
//  NewsApp
//
//  Created by Gosia Connors on 16/2/2026.
//

import SwiftUI
import WebKit

struct WebView: UIViewRepresentable {
    private let url: URL?

    // Init with URL
    init(url: URL) {
        self.url = url
    }

    // Init with String
    init(urlString: String) {
        self.url = URL(string: urlString)
    }

    func makeUIView(context: Context) -> WKWebView {
        WKWebView()
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {
        guard let url = url else { return }
        uiView.load(URLRequest(url: url))
    }
}
