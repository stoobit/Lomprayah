//
//  URLComposer.swift
//  Lomprayah
//
//  Created by Till Brügmann on 24.09.26.
//

import Foundation

enum URLComposer {
    static func tripRequestURL(sourceID SID: String, destinationID DID: String, date: Date) -> URL? {
        let path = "https://lomprayah.com/api/quota"
        let date = date.formatted(.iso8601.year().month().day().dateSeparator(.dash))
        
        let url = "\(path)?sourceStationId=\(SID)&destinationStationId=\(DID)&travelDate=\(date)"
        return URL(string: url)
    }
    
    static func boatRequestURL(sourceID SID: String, destinationID DID: String, timeID TID: Int) -> URL? {
        let path = "https://lomprayah.com/api/boat-info"
        
        let url = "\(path)?sourceId=\(SID)&destinationId=\(DID)&departureTimeId=\(TID)"
        return URL(string: url)
    }
}
