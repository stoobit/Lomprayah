//
//  STCrossingView.swift
//  Lomprayah
//
//  Created by Till Brügmann on 20.09.26.
//

import SwiftUI

struct STCrossingView: View {
    @Bindable var query: QueryModel
    @Bindable var crossing: QueryModel.CrossingModel
    
    @State private var isRemovalAnimation: Bool = false
    
    var body: some View {
        VStack(spacing: 1) {
            HStack(spacing: 1) {
                STLocationPicker(label: "FROM", selectedLocation: $crossing.sourceStation)
                STLocationPicker(label: "TO", selectedLocation: $crossing.destinationStation)
            }
            .overlay {
                let singleArrow: Bool = crossing.type != .primary || query.tripType != .roundTrip
                Image(systemName: singleArrow ? "arrow.right" : "arrow.left.arrow.right")
                    .contentTransition(.symbolEffect(.replace.downUp.byLayer, options: .nonRepeating))
                    .foregroundStyle(Color.secondary)
                    .imageScale(.small)
                    .padding(5)
                    .background(in: Circle())
                    .backgroundStyle(.background.secondary)
                    .scaleEffect(x: 1, y: -1)
            }
            
            DatePicker(selection: $crossing.date, in: range,  displayedComponents: .date) {
                HStack {
                    Image(systemName: "calendar")
                        .foregroundStyle(Color.accent)
                        .imageScale(.large)
                    
                    Text("Depature Date")
                        .monospacedDigit()
                        .contentTransition(.numericText())
                }
            }
            .padding()
            .frame(maxWidth: .infinity)
            .background(.background.secondary)
            
            if query.tripType == .roundTrip {
                DatePicker(selection: $query.crossings[1].date, in: range, displayedComponents: .date) {
                    HStack {
                        Image(systemName: "calendar")
                            .foregroundStyle(Color.accent)
                            .imageScale(.large)
                        
                        Text("Return Date")
                            .monospacedDigit()
                            .contentTransition(.numericText())
                    }
                }
                .padding()
                .frame(maxWidth: .infinity)
                .background(.background.secondary)
            }
        }
        .clipShape(.rect(cornerRadius: 25))
        .transition(
            .asymmetric(
                insertion: .push(from: .bottom),
                removal: isRemovalAnimation ? .push(from: .trailing) : .push(from: .top)
            )
        )
        .crossingSwipe(isEnabled: crossing.type == .other) {
            withAnimation(.bouncy) {
                query.crossings.removeAll(where: { $0.id == crossing.id })
            }
        } onPresentationChanged: {
            isRemovalAnimation = $0
        }
    }
    
    private var range: ClosedRange<Date> {
        return Date.now...Date.distantFuture
    }
}
