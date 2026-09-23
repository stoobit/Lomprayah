//
//  StationModel.swift
//  Lomprayah
//
//  Created by Till Brügmann on 17.09.26.
//

import Foundation
import Playgrounds

struct StationModel: Codable, Hashable, Identifiable {
    let id: String
    let name: String
    
    enum CodingKeys: String, CodingKey {
        case id = "value"
        case name = "text"
    }
}

struct StationGroupModel: Codable, Identifiable {
    let id: Int
    
    let name: String
    let slug: String
    
    let isPinned: Bool
    let items: [StationModel]
    
    enum CodingKeys: String, CodingKey {
        case id, name, slug, items
        case isPinned = "is_pinned"
    }
}

#Playground {
    guard let url = URL(string: "https://lomprayah.com/api/source-station") else {
        return
    }
    
    let (data, response) = try await URLSession.shared.data(from: url)
    
    struct Payload: Codable {
        let items: [StationModel]
        let groups: [StationGroupModel]
        
        let error: String?
    }
    
    let decoder = JSONDecoder()
    let result = try decoder.decode(Payload.self, from: data)
    
    print(result)
}
