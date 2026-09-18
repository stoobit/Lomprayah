//
//  FTTimetableView.swift
//  Lomprayah
//
//  Created by Till Brügmann on 18.09.26.
//

import SwiftUI
import PDFKit

struct FTTimetableView: View {
    @State private var isPresented: Bool = false
    
    var body: some View {
        Button(action: { isPresented.toggle() }) {
            Text("Timetable")
                .font(.headline)
                .padding(7)
        }
        .buttonStyle(.borderedProminent)
        .buttonBorderShape(.capsule)
        .buttonSizing(.flexible)
        .tint(.brandRed)
        .fullScreenCover(isPresented: $isPresented) {
            PDFViewContainer(isPresented: $isPresented)
        }
    }
}

fileprivate struct PDFViewContainer: View {
    @Binding var isPresented: Bool
    
    var body: some View {
        NavigationStack {
            PDFViewRepresentable()
                .ignoresSafeArea()
                .toolbar {
                    ToolbarItem(placement: .cancellationAction) {
                        Button("Close", systemImage: "xmark") {
                            isPresented = false
                        }
                    }
                }
        }
    }
}

fileprivate struct PDFViewRepresentable: UIViewRepresentable {
    let url = URL(string: "https://cdnm.heyzine.com/files/uploaded/15c14f82883e25cc5239e9dc9760b05fce1325b6-82.pdf")
    
    func makeUIView(context: Context) -> some UIView {
        let view = PDFView()
        
        view.autoScales = true
        view.displayDirection = .vertical
        view.displayMode = .singlePageContinuous
        
        if let url = self.url {
            view.document = PDFDocument(url: url)
        }
        
        return view
    }
    
    func updateUIView(_ uiView: UIViewType, context: Context) {
        
    }
}
