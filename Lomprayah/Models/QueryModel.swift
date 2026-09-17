//
//  QueryModel.swift
//  Lomprayah
//
//  Created by Till Brügmann on 17.09.26.
//

import SwiftUI
import Foundation

struct QueryModel {
    // MARK: - Trip Type
    var tripType: TripType = .oneWay
    
    enum TripType: LocalizedStringKey {
        case oneWay = "One Way"
        case roundTrip = "Round Trip"
        case multiDestination = "Multi-Destination"
    }
    
    // MARK: - Passengers
    var passengers: PassengersModel = .init()
    
    struct PassengersModel {
        var adult: Int = 1 /// Age 11 and over
        var child: Int = 0 /// Age 2 - 11
    }
    
    // MARK: - Crossings
    var crossings: [CrossingModel]
    
    struct CrossingModel {
        var date: Date
        
        var sourceStation: String
        var destinationStation: String
    }
}
