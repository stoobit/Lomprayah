//
//  STSwipeAction.swift
//  Lomprayah
//
//  Created by Till Brügmann on 20.09.26.
//

import SwiftUI

struct STSwipeAction: ViewModifier {
    var isEnabled: Bool
    
    func body(content: Content) -> some View {
        if isEnabled {
            content.swipeActions(edge: .trailing, allowsFullSwipe: false) {
                Button("Remove", systemImage: "xmark", role: .destructive) {
                    
                }
            }
        } else {
            content
        }
    }
}
