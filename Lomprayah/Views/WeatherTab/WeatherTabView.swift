//
//  WeatherTabView.swift
//  Lomprayah
//
//  Created by Till Brügmann on 18.09.26.
//

import SwiftUI

struct WeatherTabView: View {
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationStack {
            List {
                
            }
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Close", systemImage: "xmark") {
                        dismiss()
                    }
                }
            }
        }
        .interactiveDismissDisabled()
    }
}

#Preview {
    WeatherTabView()
}
