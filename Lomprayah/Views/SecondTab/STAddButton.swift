//
//  STAddButton.swift
//  Lomprayah
//
//  Created by Till Brügmann on 23.09.26.
//

import SwiftUI

struct STAddButton: View {
    @Bindable var query: QueryModel
    
    var body: some View {
        Button(action: {
            withAnimation(.bouncy) {
                query.crossings.append(.init(.other))
            }
        }) {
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
    }
}
