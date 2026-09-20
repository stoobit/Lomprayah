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
            Label("Timetable", systemImage: "calendar")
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
    func makeUIView(context: Context) -> some UIView {
        let view = PDFView()
        
        view.autoScales = true
        view.displayDirection = .vertical
        view.displayMode = .singlePageContinuous
        
        view.document = PDFDocument(url: FirstTabManager.url)
        return view
    }
    
    func updateUIView(_ uiView: UIViewType, context: Context) {
        
    }
}
