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
            VStack(alignment: .center, spacing: 0) {
                Text("Lomprayah".uppercased())
                    .foregroundStyle(Color.brandBlue)
                    .font(.largeTitle)
                    .italic()
                    .bold()
                
                Text("High Speed Catamaran".uppercased())
                    .foregroundStyle(Color.brandRed)
                    .italic()
                    .bold()
                    .padding(.top, -15)
            }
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
}


#Preview {
    ContentView()
}
