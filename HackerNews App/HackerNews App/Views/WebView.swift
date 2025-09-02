//
//  WebView.swift
//  HackerNews App
//
//  Created by Kareem Abdul Hafidzh on 28/08/25.
//

import SwiftUI
import WebKit
import Foundation

//template code
struct WebView: UIViewRepresentable {
    
    let urlString: String?
    
    func makeUIView(context: Context) -> WKWebView {
        return WKWebView()
    }
    
    func updateUIView(_ uiView: WKWebView, context: Context) {
        if let safeString = urlString {
            if let url = URL(string: safeString) {
                let request = URLRequest(url: url)
                uiView.load(request)
            }
        }
    }
}
