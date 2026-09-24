//
//  FerryModel.swift
//  Lomprayah
//
//  Created by Till Brügmann on 24.09.26.
//

import Foundation
import Playgrounds

struct VehicleTrip: Codable {
    let vehicleCode: String
    let vehicleName: String
    let vehicleNameEn: String
    
    let vehicleDescription: String
    let vehicleDescriptionEn: String
    
    let image: String
    let noOfSeats: Int
    
    let tripDescription: String
    let tripDescriptionEN: String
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
