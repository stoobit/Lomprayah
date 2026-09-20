//
//  STSearchButton.swift
//  Lomprayah
//
//  Created by Till Brügmann on 20.09.26.
//

import SwiftUI

struct STSearchButton: View {
    @Bindable var query: QueryModel
    var action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Label("Search", systemImage: "magnifyingglass")
                .font(.headline)
                .padding(7)
        }
        .buttonStyle(.glassProminent)
        .buttonBorderShape(.capsule)
        .buttonSizing(.flexible)
        .tint(.brandRed)
        .scenePadding()
    }
}
