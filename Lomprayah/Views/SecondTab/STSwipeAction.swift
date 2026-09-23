//
//  STSwipeAction.swift
//  Lomprayah
//
//  Created by Till Brügmann on 20.09.26.
//

import SwiftUI

struct STSwipeAction: ViewModifier {
    var isEnabled: Bool
    
    var action: () -> Void
    var onPresentationChanged: (Bool) -> Void
    
    func body(content: Content) -> some View {
        if isEnabled {
            content.swipeActions(edge: .trailing, allowsFullSwipe: false, content: {
                Button("Remove", systemImage: "xmark", role: .destructive, action: action)
            }, onPresentationChanged: onPresentationChanged)
            
        } else {
            content
        }
    }
}

extension View {
    @ViewBuilder
    func crossingSwipe(
    isEnabled: Bool, action: @escaping () -> Void,
    onPresentationChanged: @escaping (Bool) -> Void
    ) -> some View {
        modifier(STSwipeAction(
            isEnabled: isEnabled, action: action,
            onPresentationChanged: onPresentationChanged)
        )
    }
}
