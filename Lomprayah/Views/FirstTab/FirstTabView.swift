//
//  FirstTabView.swift
//  Lomprayah
//
//  Created by Till Brügmann on 17.09.26.
//

import SwiftUI

struct FirstTabView: View {
    @State private var scrollOffset: CGFloat = 0
    
    @State private var selectedTab: TabSelection = .fromBangkok
    enum TabSelection: Hashable { case fromBangkok, fromIslands }
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack {
                    Image(.header)
                        .resizable()
                        .scaledToFit()
                        .offset(y: scrollOffset < 0 ? scrollOffset : 0)
                    
                    VStack(spacing: 35) {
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
                        
                        VStack {
                            Picker("", selection: $selectedTab) {
                                Text("From Bangkok")
                                    .tag(TabSelection.fromBangkok)
                                
                                Text("From Islands")
                                    .tag(TabSelection.fromIslands)
                            }
                            .pickerStyle(.segmented)
                        }
                    }
                    .scenePadding()
                }
            }
            .background(.background.secondary)
            .ignoresSafeArea(.all, edges: .top)
            .onScrollGeometryChange(for: CGFloat.self) {
                return $0.contentOffset.y
            } action: { _, value in
                self.scrollOffset = value
            }
        }
    }
}

#Preview {
    ContentView()
}
