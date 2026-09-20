//
//  STStepperView.swift
//  Lomprayah
//
//  Created by Till Brügmann on 20.09.26.
//

import SwiftUI

struct STStepperView: View {
    @Binding var value: Int
    
    var title: LocalizedStringKey
    var subtitle: LocalizedStringKey
    
    var body: some View {
        Stepper(value: $value, in: 0...100) {
            HStack {
                Image(systemName: "person.fill")
                    .foregroundStyle(Color.accent)
                    .imageScale(.large)
                
                VStack(alignment: .leading) {
                    Text(title)
                        .monospacedDigit()
                        .contentTransition(.numericText())
                    
                    Text(subtitle)
                        .foregroundStyle(Color.secondary)
                        .font(.footnote)
                }
            }
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(.background.secondary)
    }
}
