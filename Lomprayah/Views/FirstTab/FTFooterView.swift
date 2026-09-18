//
//  FTFooterView.swift
//  Lomprayah
//
//  Created by Till Brügmann on 18.09.26.
//

import SwiftUI

struct FTFooterView: View {
    @Environment(\.openURL) private var openURL
    
    var body: some View {
        Button("Open Website") {
            guard let url = URL(string: "https://lomprayah.com") else {
                return
            }
            
            openURL(url)
        }
        .underline()
    }
}

#Preview {
    FTFooterView()
}
