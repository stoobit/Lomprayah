//
//  SecondTabManager.swift
//  Lomprayah
//
//  Created by Till Brügmann on 23.09.26.
//

import Foundation

@Observable final class SecondTabManager {
    static let url = URL.documentsDirectory.appending(path: "stations.json")
    
    func fetchStations() async {
        if FileManager.default.fileExists(atPath: SecondTabManager.url.path()) {
            return
        }
        
        do {
            guard let url = URL(string: "https://lomprayah.com/api/source-station") else {
                return
            }
            
            let (data, _) = try await URLSession.shared.data(from: url)
            FileManager.default.createFile(atPath: SecondTabManager.url.path(), contents: data)
        } catch {

        }
    }
}
