//
//  FirstTabManager.swift
//  Lomprayah
//
//  Created by Till Brügmann on 18.09.26.
//

import Foundation
import SwiftUI

@Observable final class FirstTabManager {
    static let url = URL.documentsDirectory.appending(path: "timetable.pdf")
    
    var selectedTab: TabType = .fromBangkok
    var tabs: [TabType: [RecommendedModel]] = [:]
    
    var isSuccessful: Bool? = nil
    
    @discardableResult
    func fetchRecommendations() async -> Bool {
        do {
            let string = "https://lomprayah.com/api/ferry-schedule-panel"
            guard let url = URL(string: string) else { return false }
            
            let (data, _) = try await URLSession.shared.data(from: url)
            
            struct Payload: Codable {
                let tabs: RecommendedGroupModel
                let travelDate: String
                
                let error: String?
            }
            
            let decoder = JSONDecoder()
            let result = try decoder.decode(Payload.self, from: data)
            
            tabs[.fromBangkok] = result.tabs.fromBangkokTab
            tabs[.fromIslands] = result.tabs.fromIslandTab
        } catch {
            return false
        }
        
        return true
    }
    
    @concurrent func fetchPDF() async {
        do {
            if await FileManager.default.fileExists(atPath: FirstTabManager.url.path()) {
                return
            }
            
            if let url = URL(string: "https://cdnm.heyzine.com/files/uploaded/15c14f82883e25cc5239e9dc9760b05fce1325b6-82.pdf") {
                let (temporaryURL, _) = try await URLSession.shared.download(from: url)
                try await FileManager.default.moveItem(at: temporaryURL, to: FirstTabManager.url)
            }
        } catch {  }
    }
    
    enum TabType: Hashable {
        case fromBangkok, fromIslands
    }
}
