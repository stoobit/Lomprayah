//
//  QueryModel.swift
//  Lomprayah
//
//  Created by Till Brügmann on 17.09.26.
//

import SwiftUI
import Foundation

@Observable final class QueryModel {
    // MARK: - Trip Type
    var tripType: TripType = .oneWay
    
    enum TripType: LocalizedStringKey, CaseIterable, Identifiable {
        var id: Int { self.hashValue }
        
        case oneWay = "One Way"
        case roundTrip = "Round Trip"
        case multiDestination = "Multi-Dest."
    }
    
    // MARK: - Passengers
    var passengers: PassengersModel = .init()
    
    struct PassengersModel {
        var adult: Int = 1 /// Age 11 and over
        var child: Int = 0 /// Age 2 - 11
    }
    
    // MARK: - Crossings
    var crossings: [CrossingModel] = [
        CrossingModel(), CrossingModel()
    ]
    
    @Observable final class CrossingModel: Identifiable {
        let id: UUID = UUID()
        var date: Date = .now
        
        var sourceStation: String = ""
        var destinationStation: String = ""
    }
}
