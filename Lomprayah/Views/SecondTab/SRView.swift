//
//  SRView.swift
//  Lomprayah
//
//  Created by Till Brügmann on 23.09.26.
//

import SwiftUI

struct SRView: View {
    @Environment(SecondTabManager.self) private var manager
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationStack {
            GeometryReader {
                let topPadding = $0.safeAreaInsets.top
                
                VStack {
                    HStack(spacing: 15) {
                        Label(title: { Text("Select Sailing") }) {
                            Image(systemName: "1.circle.fill")
                                .foregroundStyle(Color.white, Color.accent)
                        }
                        .foregroundStyle(Color.accent)
                        .fontWeight(.semibold)
                        
                        Image(systemName: "chevron.right")
                            .imageScale(.small)
                            .foregroundStyle(.quinary)
                        
                        Label(title: {  }) {
                            Image(systemName: "2.circle.fill")
                                .foregroundStyle(Color.white, Color.secondary.quaternary)
                        }
                        .foregroundStyle(Color.accent)
                        .fontWeight(.semibold)
                        
                        Image(systemName: "chevron.right")
                            .imageScale(.small)
                            .foregroundStyle(.quinary)
                        
                        Label(title: {  }) {
                            Image(systemName: "3.circle.fill")
                                .foregroundStyle(Color.white, Color.secondary.quaternary)
                        }
                        .foregroundStyle(Color.accent)
                        .fontWeight(.semibold)
                    }
                    .font(.callout)
                    .scenePadding()
                    .frame(maxWidth: .infinity)
                    .padding(.top, topPadding)
                    .glassEffect(.regular.tint(
                        .white.opacity(0.5)
                    ), in: .rect)
                    .background {
                        Image(.header)
                            .resizable()
                            .scaledToFill()
                    }
                    .clipped()
                    .ignoresSafeArea(.all, edges: .top)
                    
                    Spacer()
                    
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(.background.secondary)
                .navigationTitle("Koh Phangan → Koh Tao")
                .navigationSubtitle(Text("1 Adult • 2 Dec 2026"))
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .cancellationAction) {
                        Button("Cancel", systemImage: "xmark") {
                            dismiss()
                        }
                    }
                }
            }
        }
        .task { await fetch() }
    }
    
    private func fetch() async {
        do {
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
        } catch {
            
        }
    }
}

#Preview {
    NavigationStack {
        SRView()
            .environment(SecondTabManager())
    }
}
