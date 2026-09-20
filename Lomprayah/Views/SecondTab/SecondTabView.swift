//
//  SecondTabView.swift
//  Lomprayah
//
//  Created by Till Brügmann on 17.09.26.
//

import SwiftUI

struct SecondTabView: View {
    @State private var query: QueryModel = .init()
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    Picker("", selection: $query.tripType.animation(.bouncy)) {
                        ForEach(QueryModel.TripType.allCases) { type in
                            Text(type.rawValue)
                                .tag(type)
                        }
                    }
                    .pickerStyle(.segmented)
                    .labelsHidden()
                    
                    VStack(spacing: 1) {
                        STStepperView(
                            value: $query.passengers.adult.animation(),
                            title: "^[\(query.passengers.adult) Adult](inflect: true)",
                            subtitle: "Age 11+"
                        )
                        
                        STStepperView(
                            value: $query.passengers.child.animation(),
                            title: "^[\(query.passengers.child) Child](inflect: true)",
                            subtitle: "Age 2 - 10"
                        )
                    }
                    .clipShape(.rect(cornerRadius: 25))
                    
                    ForEach(crossings) {
                        STCrossingView(query: query, crossing: $0)
                    }
                }
                .scenePadding()
            }
            .swipeActionsContainer()
            .scrollIndicators(.hidden)
            .navigationTitle("Book Ferry")
            .background(.background.secondary)
            .scrollEdgeEffectStyle(.soft, for: .bottom)
            .safeAreaBar(edge: .bottom) { STSearchButton(action: {}) }
        }
        .onAppear(perform: { query.crossings.append(.init(.other)) })
    }
    
    var crossings: [QueryModel.CrossingModel] {
        query.tripType == .multiDestination ? query.crossings : [query.crossings[0]]
    }
}

#Preview {
    ContentView()
}
