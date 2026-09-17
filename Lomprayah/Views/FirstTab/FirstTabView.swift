//
//  FirstTabView.swift
//  Lomprayah
//
//  Created by Till Brügmann on 17.09.26.
//

import SwiftUI

struct FirstTabView: View {
    @Environment(\.openURL) var openURL
    
    @State private var selectedTab: TabSelection = .fromBangkok
    enum TabSelection: Hashable { case fromBangkok, fromIslands }
    
    @State private var scrollOffset: CGFloat = 0
    @State private var imageWidth: CGFloat = 0
    
    var imageHeight: CGFloat {
        let imageHeight = imageWidth * 0.5625
        if scrollOffset >= 0 { return imageHeight }
        
        let deltaHeight = scrollOffset * 0.2
        return imageHeight - deltaHeight
    }
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack {
                    Image(.header)
                        .resizable()
                        .frame(width: imageWidth, height: imageHeight)
                        .offset(y: scrollOffset < 0 ? scrollOffset : 0)

                    VStack(spacing: 37) {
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
                        
                        VStack(spacing: 20) {
                            Picker("", selection: $selectedTab) {
                                Text("From Bangkok")
                                    .tag(TabSelection.fromBangkok)
                                
                                Text("From Islands")
                                    .tag(TabSelection.fromIslands)
                            }
                            .pickerStyle(.segmented)
                            
                            VStack(spacing: 1) {
                                ForEach(1..<6) { i in
                                    HStack(alignment: .top) {
                                        VStack(alignment: .leading) {
                                            Text("FROM")
                                                .foregroundStyle(Color.accent)
                                                .fontWeight(.semibold)
                                                .font(.caption)
                                            
                                            Text("Koh Tao")
                                                .font(.callout)
                                        }
                                        .frame(maxWidth: .infinity, alignment: .leading)
                                        
                                        VStack(alignment: .leading) {
                                            Text("TO")
                                                .foregroundStyle(Color.accent)
                                                .fontWeight(.semibold)
                                                .font(.caption)
                                            
                                            Text("Koh Phangan")
                                                .font(.callout)
                                        }
                                        .frame(maxWidth: .infinity, alignment: .leading)
                                        
                                        VStack(alignment: .leading) {
                                            Text("TIMES")
                                                .foregroundStyle(Color.accent)
                                                .fontWeight(.semibold)
                                                .font(.caption)
                                            
                                            ForEach(8..<19) { j in
                                                Text("08:00")
                                                    .monospacedDigit()
                                            }
                                            .font(.callout)
                                        }
                                        .padding(.horizontal, 5)
                                    }
                                    .padding()
                                    .frame(maxWidth: .infinity)
                                    .background(.background.secondary)
                                }
                            }
                            .clipShape(.rect(cornerRadius: 25))
                        }
                        
                        VStack(spacing: 20)  {
                            Text("Why travel with Lomprayah?")
                                .font(.title2.bold())
                           
                            VStack {
                                HStack {
                                    RoundedRectangle(cornerRadius: 25)
                                        .foregroundStyle(.background.secondary)
                                        .frame(height: 100)
                                        .overlay {
                                            Text("Easy Bookings")
                                                .font(.headline)
                                        }
                                    
                                    RoundedRectangle(cornerRadius: 25)
                                        .foregroundStyle(.background.secondary)
                                        .frame(height: 100)
                                        .overlay {
                                            Text("Vast Network")
                                                .font(.headline)
                                        }
                                }
                                
                                HStack {
                                    RoundedRectangle(cornerRadius: 25)
                                        .foregroundStyle(.background.secondary)
                                        .frame(height: 100)
                                        .overlay {
                                            Text("Promotions")
                                                .font(.headline)
                                        }
                                    
                                    RoundedRectangle(cornerRadius: 25)
                                        .foregroundStyle(.background.secondary)
                                        .frame(height: 100)
                                        .overlay {
                                            Text("Full-Journey Care")
                                                .font(.headline)
                                        }
                                }
                            }
                        }
                        
                        Button("Open Website") {
                            guard let url = URL(string: "https://lomprayah.com") else {
                                return
                            }
                            
                            openURL(url)
                        }
                        .underline()
                    }
                    .scenePadding()
                }
            }
            .scrollIndicators(.hidden)
            .background(.background.secondary)
            .ignoresSafeArea(.all, edges: .top)
            .onScrollGeometryChange(for: CGFloat.self) {
                return $0.contentOffset.y
            } action: { _, value in
                self.scrollOffset = value
            }
        }
        .onGeometryChange(for: CGFloat.self) {
            return $0.size.width
        } action: { value in
            self.imageWidth = value
        }
    }
}

#Preview {
    ContentView()
}
