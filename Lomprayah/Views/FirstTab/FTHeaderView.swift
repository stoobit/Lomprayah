//
//  FTHeaderView.swift
//  Lomprayah
//
//  Created by Till Brügmann on 18.09.26.
//

import SwiftUI

struct FTHeaderImageView: View {
    var width: CGFloat
    var height: CGFloat
    
    var body: some View {
        Image(.header)
            .resizable()
            .frame(width: width, height: height)
    }
}

struct FTHeaderTextView: View {
    var body: some View {
        VStack {
            Text(attributedString)
                .environment(\.dynamicTypeSize, .medium)
            
            HStack {
                VStack { Divider() }
                
                Text("Since 1996".uppercased())
                    .font(.caption2)
                    .fontWeight(.thin)
                    .foregroundStyle(Color.secondary)
                
                VStack { Divider() }
            }
            .frame(maxWidth: .infinity)
        }
    }
    
    var attributedString: AttributedString {
        var attributedString1 = AttributedString("Lomprayah".uppercased())
        attributedString1.font = .largeTitle.bold().italic()
        attributedString1.foregroundColor = .brandBlue
        
        var attributedString2 = AttributedString("High Speed Catamaran".uppercased())
        attributedString2.font = .body.bold().italic()
        attributedString2.foregroundColor = .brandRed
        
        return attributedString1 + AttributedString("\n") + attributedString2
    }
}


#Preview {
    ContentView()
}
