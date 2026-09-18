//
//  FTTableView.swift
//  Lomprayah
//
//  Created by Till Brügmann on 18.09.26.
//

import SwiftUI

struct FTTableView: View {
    var schedule: [RecommendedModel]
    
    var body: some View {
        VStack(spacing: 1) {
            ForEach(schedule) { route in
                HStack(alignment: .top) {
                    VStack(alignment: .leading) {
                        Text("FROM")
                            .foregroundStyle(Color.accent)
                            .fontWeight(.semibold)
                            .font(.caption)
                        
                        Text(route.sourceStation)
                            .font(.callout)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    
                    VStack(alignment: .leading) {
                        Text("TO")
                            .foregroundStyle(Color.accent)
                            .fontWeight(.semibold)
                            .font(.caption)
                        
                        Text(route.destinationStation)
                            .font(.callout)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    
                    VStack(alignment: .leading) {
                        Text("TIMES")
                            .foregroundStyle(Color.accent)
                            .fontWeight(.semibold)
                            .font(.caption)
                        
                       TimeStackView(route: route)
                    }
                    .padding(.horizontal, 5)
                }
                .padding()
                .frame(maxWidth: .infinity)
                .background(.background.secondary)
            }
        }
        .clipShape(.rect(cornerRadius: 25))
    }
}

fileprivate struct TimeStackView: View {
    var route: RecommendedModel
    
    var body: some View {
        ForEach(route.departures, id: \.self) { time in
            Text(time)
                .monospacedDigit()
                .foregroundStyle(
                    time == route.nextDeparture ? Color.green : Color.primary
                )
        }
        .font(.callout)
    }
}

#Preview {
    ContentView()
}
