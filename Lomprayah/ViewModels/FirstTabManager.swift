//
//  FirstTabManager.swift
//  Lomprayah
//
//  Created by Till Brügmann on 18.09.26.
//

import Foundation
import SwiftUI

@Observable final class FirstTabManager {
    var selectedTab: TabType = .fromBangkok
    var tabs: [TabType: [RecommendedModel]] = [:]
    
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
    
    enum TabType: Hashable {
        case fromBangkok, fromIslands
    }
}
