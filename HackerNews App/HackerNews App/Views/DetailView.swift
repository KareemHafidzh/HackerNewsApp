//
//  DetailView.swift
//  HackerNews App
//
//  Created by Kareem Abdul Hafidzh on 28/08/25.
//

import SwiftUI

struct DetailView: View {
    
    let url: String?
    var body: some View {
        WebView(urlString: url)
            .navigationTitle("Article")
            .navigationBarTitleDisplayMode(.inline)
            .ignoresSafeArea(edges: .bottom)
    }
}

#Preview {
    DetailView(url: "https://www.google.com")
}


