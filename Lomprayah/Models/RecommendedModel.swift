//
//  RecommendedModel.swift
//  Lomprayah
//
//  Created by Till Brügmann on 17.09.26.
//

import Foundation
import Playgrounds

struct RecommendedModel: Codable, Identifiable, Equatable {
    var id: String { "\(sourceStationId)>\(destinationStationId)" }
    
    var sourceStation: String
    var destinationStation: String
    
    var sourceStationId: Int
    var destinationStationId: Int
    
    var departures: [String]
    var nextDeparture: String?
    
    var isAllPast: Bool
}

struct RecommendedGroupModel: Codable {
    var fromBangkokTab: [RecommendedModel]
    var fromIslandTab: [RecommendedModel]
    
    enum CodingKeys: String, CodingKey {
        case fromBangkokTab = "one"
        case fromIslandTab = "two"
    }
}

#Playground {
    guard let url = URL(string: "https://lomprayah.com/api/ferry-schedule-panel") else {
        return
    }
    
    let (data, response) = try await URLSession.shared.data(from: url)
    
    struct Payload: Codable {
        let tabs: RecommendedGroupModel
        let travelDate: String
        
        let error: String?
    }
    
    let decoder = JSONDecoder()
    let result = try decoder.decode(Payload.self, from: data)
    
    print(result)
}
