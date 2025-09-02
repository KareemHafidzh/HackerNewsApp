//
//  PostData.swift
//  HackerNews App
//
//  Created by Kareem Abdul Hafidzh on 28/08/25.
//

import Foundation

struct Results: Decodable {
    let hits: [Post]
}

struct Post: Decodable, Identifiable {
    var id: String {
        return objectID
    }
    let objectID: String
    let title: String
    let points: Int
    let url: String? // This optional '?' allows the value to be nil
    
    enum CodingKeys: String, CodingKey {
        case objectID, title, points, url
    }
    
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        
        // These will fail if missing, which is good for required data
        self.objectID = try container.decode(String.self, forKey: .objectID)
        self.title = try container.decode(String.self, forKey: .title)
        self.points = try container.decode(Int.self, forKey: .points)
        
        // 👇 This is the line that handles the missing "url" attribute
        self.url = try container.decodeIfPresent(String.self, forKey: .url)
    }
}
