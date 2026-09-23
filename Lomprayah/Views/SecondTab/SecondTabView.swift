//
//  SecondTabView.swift
//  Lomprayah
//
//  Created by Till Brügmann on 17.09.26.
//

import SwiftUI

struct SecondTabView: View {
    @State private var manager = SecondTabManager()
    
    @State private var query: QueryModel = .init()
    @State private var isDisabled: Bool = true
    
    var body: some View {
        GeometryReader { proxy in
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
                            switch $0.type {
                            case .addButton:
                                Button(action: {}) {
                                    Image(systemName: "plus")
                                        .fontWeight(.semibold)
                                        .imageScale(.large)
                                        .padding()
                                        .background(in: Circle())
                                        .backgroundStyle(.background.secondary)
                                }
                                .transition(
                                    .asymmetric(
                                        insertion: .push(from: .bottom),
                                        removal: .push(from: .top)
                                    )
                                )
                            default:
                                STCrossingView(query: query, crossing: $0)
                                    .onChange(of: $0.sourceStation, reevaluate)
                                    .onChange(of: $0.destinationStation, reevaluate)
                            }
                        }
                    }
                    .scenePadding()
                }
                .swipeActionsContainer()
                .scrollIndicators(.hidden)
                .navigationTitle("Book Ferry")
                .background(.background.secondary)
                .navigationBarTitleDisplayMode(.inline)
                .scrollEdgeEffectStyle(.soft, for: .bottom)
                .safeAreaBar(edge: .bottom) {
                    STSearchButton(query: query, action: {})
                        .offset(y: isDisabled ? (proxy.safeAreaInsets.bottom * 2) : 0)
                        .animation(.bouncy, value: isDisabled)
                }
            }
        }
        .onChange(of: query.passengers, reevaluate)
        .onChange(of: query.tripType, reevaluate)
        .task { await manager.fetchStations() }
    }
    
    private func reevaluate() {
        if query.passengers.adult == 0 && query.passengers.child == 0 {
            isDisabled = true
            return
        }
        
        if query.tripType == .oneWay || query.tripType == .roundTrip {
            let crossing: QueryModel.CrossingModel = query.crossings[0]
            isDisabled = crossing.sourceStation == nil || crossing.destinationStation == nil
            return
        }
        
        for crossing in query.crossings {
            if crossing.sourceStation == nil || crossing.destinationStation == nil {
                isDisabled = true
                return
            }
        }
        
        isDisabled = false
        return
    }
    
    private var crossings: [QueryModel.CrossingModel] {
        if query.tripType != .multiDestination { return [query.crossings[0]] }
        
        var crossings = query.crossings
        crossings.append(QueryModel.CrossingModel(.addButton))
        
        return crossings
    }
}

#Preview {
    SecondTabView()
}
