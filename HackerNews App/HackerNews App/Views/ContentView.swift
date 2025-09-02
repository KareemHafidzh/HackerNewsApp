//
//  ContentView.swift
//  HackerNews App
//
//  Created by Kareem Abdul Hafidzh on 28/08/25.
//

import SwiftUI

struct ContentView: View {
    @StateObject var networkManager = NetworkManager()
    
    var body: some View {
        NavigationView {
            
            List(networkManager.posts) { post in
                NavigationLink(destination: DetailView(url: post.url)) {
                    HStack {
                        VStack {
                            Text("Total Points")
                                .font(.system(size: 15))
                            Text(String(post.points))
                                .font(.system(size: 15))
                        }
                        Text(post.title)
                    }
                }
                
                
            }
            .listRowSeparator(.visible, edges: .bottom)
            .navigationTitle(Text("Hacker News App"))
        }
        .onAppear {
            networkManager.fetchData()
        }
    }
}

#Preview {
    ContentView()
}
