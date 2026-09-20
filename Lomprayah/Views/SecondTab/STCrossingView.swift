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
    
    var body: some View {
        VStack(spacing: 1) {
            HStack(spacing: 1) {
                VStack {
                    Text("FROM")
                        .font(.footnote)
                        .foregroundStyle(Color.secondary)
                    
                    Text("Koh Samui")
                        .fontWeight(.semibold)
                }
                .padding()
                .frame(maxWidth: .infinity)
                .background(.background.secondary)
                
                VStack {
                    Text("TO")
                        .font(.footnote)
                        .foregroundStyle(Color.secondary)
                    
                    Text("Koh Phangan")
                        .fontWeight(.semibold)
                }
                .padding()
                .frame(maxWidth: .infinity)
                .background(.background.secondary)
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
            
            DatePicker(selection: $crossing.date, displayedComponents: .date) {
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
                DatePicker(selection: $query.crossings[1].date, displayedComponents: .date) {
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
                removal: .push(from: .top)
            )
        )
        .modifier(STSwipeAction(isEnabled: crossing.type == .other))
        
    }
}
