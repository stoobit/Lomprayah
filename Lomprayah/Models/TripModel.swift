//
//  TripModel.swift
//  Lomprayah
//
//  Created by Till Brügmann on 17.09.26.
//

import Foundation
import Playgrounds

struct TripModel: Codable {
    let boatLineStationId: Int
    let departureTimeId: Int
    
    let departureTime: String
    let sourceStation: String
    
    let destinationStation: String
    let arrivalDateTime: String
    
    let availableAllotment: Int
    
    let adultOnewayPrice: Int
    let childOnewayPrice: Int
    
    let benefits: [String]
}


#Playground {
    let date = Calendar.current.date(byAdding: .day, value: 10, to: .now) ?? .now
    guard let url = URLComposer.tripRequestURL(sourceID: "10", destinationID: "11", date: date) else {
        return
    }
    
    print(url)
    
    let (data, response) = try await URLSession.shared.data(from: url)
    
    struct Payload: Codable {
        let items: [TripModel]
        let error: String?
    }
    
    let decoder = JSONDecoder()
    let result = try decoder.decode(Payload.self, from: data)
    
    print(result)
}
