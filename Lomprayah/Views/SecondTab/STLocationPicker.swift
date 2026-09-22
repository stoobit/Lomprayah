//
//  STLocationPicker.swift
//  Lomprayah
//
//  Created by Till Brügmann on 20.09.26.
//

import SwiftUI

struct STLocationPicker: View {
    @State private var isPresented: Bool = false
    
    var label: LocalizedStringKey
    @Binding var selectedLocation: String
    
    var body: some View {
        Button(action: { isPresented.toggle() }) {
            VStack {
                Text(label)
                    .font(.footnote)
                    .foregroundStyle(Color.secondary)
                
                Text(location)
                    .lineLimit(1)
                    .fontWeight(.semibold)
                    .foregroundStyle(Color.primary)
            }
            .padding()
            .frame(maxWidth: .infinity)
            .background(.background.secondary)
        }
        .sheet(isPresented: $isPresented) {
            STLocationPickerView(selectedLocation: $selectedLocation)
        }
    }
    
    var location: LocalizedStringKey {
        return selectedLocation.isEmpty ? "Select" : "\(selectedLocation)"
    }
}


fileprivate struct STLocationPickerView: View {
    @Environment(\.dismiss) private var dismiss

    @State private var payload: Payload?
    @Binding var selectedLocation: String
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(payload?.groups ?? []) { group in
                    Section(group.name) {
                        Picker("", selection: $selectedLocation) {
                            ForEach(group.items) { station in
                                Text(station.name)
                                    .tag(station.name)
                            }
                        }
                        .labelsHidden()
                        .pickerStyle(.inline)
                    }
                }
                
                Section {
                    Picker("", selection: $selectedLocation) {
                        ForEach(payload?.items ?? []) { station in
                            Text(station.name)
                                .tag(station.name)
                        }
                    }
                    .labelsHidden()
                    .pickerStyle(.inline)
                }
            }
            .navigationTitle("Destination")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel", systemImage: "xmark") {
                        dismiss()
                    }
                }
            }
        }
        .task { await fetch() }
        .onChange(of: selectedLocation) { dismiss() }
    }
    
    private func fetch() async {
        do {
            guard let url = URL(string: "https://lomprayah.com/api/source-station") else {
                return
            }
            
            let (data, _) = try await URLSession.shared.data(from: url)
            
            let decoder = JSONDecoder()
            self.payload = try? decoder.decode(Payload.self, from: data)
        } catch {
            
        }
    }
    
    private struct Payload: Codable {
        let items: [StationModel]
        let groups: [StationGroupModel]
        
        let error: String?
    }
}
