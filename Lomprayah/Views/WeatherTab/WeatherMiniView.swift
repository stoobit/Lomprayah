//
//  WeatherMiniView.swift
//  Lomprayah
//
//  Created by Till Brügmann on 18.09.26.
//

import SwiftUI

struct WeatherMiniView: View {
    @Namespace private var namespace
    @State private var isPresented: Bool = false
    
    var body: some View {
        Button(action: { isPresented.toggle() }) {
            HStack(spacing: 12) {
                Image(systemName: "cloud.sun.fill")
                    .foregroundStyle(Color.gray, Color.yellow)
                    .imageScale(.large)
                
                VStack(alignment: .leading, spacing: 2) {
                    HStack {
                        Text("\(Text("24").fontWeight(.semibold))°C")
                            .foregroundStyle(Color.primary)
                        
                        Text("•")
                            .foregroundStyle(Color.accent)
                        
                        Text("Drizzle")
                            .foregroundStyle(Color.primary)
                            .fontWeight(.semibold)
                    }
                    .font(.callout)
                    
                    Text("Bangkok")
                        .foregroundStyle(Color.secondary)
                        .font(.caption2)
                }
                
                Spacer()
                
                Image(systemName: "chevron.up")
                    .foregroundStyle(Color.primary)
            }
            .padding()
        }
        .matchedTransitionSource(id: "source", in: namespace)
        .fullScreenCover(isPresented: $isPresented) {
            WeatherView()
                .navigationTransition(.zoom(sourceID: "source", in: namespace))
        }
    }
}
