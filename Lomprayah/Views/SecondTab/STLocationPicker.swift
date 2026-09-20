//
//  STLocationPicker.swift
//  Lomprayah
//
//  Created by Till Brügmann on 20.09.26.
//

import SwiftUI

struct STLocationPicker: View {
    var label: LocalizedStringKey
    @Binding var selectedLocation: String
    
    @State private var isPresented: Bool = false
    
    var body: some View {
        Button(action: { isPresented.toggle() }) {
            VStack {
                Text(label)
                    .font(.footnote)
                    .foregroundStyle(Color.secondary)
                
                Text(location)
                    .fontWeight(.semibold)
                    .foregroundStyle(Color.primary)
            }
            .padding()
            .frame(maxWidth: .infinity)
            .background(.background.secondary)
        }
        .sheet(isPresented: $isPresented) {
            STLocationPickerView(onSelection: { _ in })
        }
    }
    
    var location: LocalizedStringKey {
        return selectedLocation.isEmpty ? "Select" : "\(selectedLocation)"
    }
}


fileprivate struct STLocationPickerView: View {
    @Environment(\.dismiss) private var dismiss
    var onSelection: (String) -> Void
    
    var body: some View {
        NavigationStack {
            List {
                Picker("", selection: .constant(true)) {
                    Text("Hello, World")
                }
                .labelsHidden()
                .pickerStyle(.inline)
            }
            .navigationTitle("Destination")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel", systemImage: "xmark") {
                        dismiss()
                    }
                }
            }
        }
    }
}
