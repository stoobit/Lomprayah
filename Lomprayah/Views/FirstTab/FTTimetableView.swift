//
//  FTTimetableView.swift
//  Lomprayah
//
//  Created by Till Brügmann on 18.09.26.
//

import SwiftUI
import QuickLook

struct FTTimetableView: View {
    @State private var selection: URL?
    
    var body: some View {
        Button(action: {
            selection = URL(string: "https://cdnm.heyzine.com/files/uploaded/15c14f82883e25cc5239e9dc9760b05fce1325b6-82.pdf")
        }) {
            Label("Timetables", systemImage: "calendar")
                .font(.headline)
                .padding(7)
        }
        .buttonStyle(.borderedProminent)
        .buttonBorderShape(.capsule)
        .buttonSizing(.flexible)
        .tint(.brandRed)
        .quickLookPreview($selection)
    }
}
