//
//  STSearchButton.swift
//  Lomprayah
//
//  Created by Till Brügmann on 20.09.26.
//

import SwiftUI

struct STSearchButton: View {
    @Bindable var query: QueryModel
    @State private var isPresented: Bool = false
    
    var body: some View {
        Button(action: { isPresented.toggle() }) {
            Label("Search", systemImage: "magnifyingglass")
                .font(.headline)
                .padding(7)
        }
        .buttonStyle(.glassProminent)
        .buttonBorderShape(.capsule)
        .buttonSizing(.flexible)
        .tint(.brandRed)
        .scenePadding()
        .navigationDestination(isPresented: $isPresented) {
            Text("Hi")
        }
    }
}
