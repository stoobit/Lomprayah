//
//  FirstTabView.swift
//  Lomprayah
//
//  Created by Till Brügmann on 17.09.26.
//

import SwiftUI

struct FirstTabView: View {
    @Environment(\.scenePhase) private var scenePhase
    @State private var refreshID: UUID = UUID()
    
    @State private var manager = FirstTabManager()
    typealias Tab = FirstTabManager.TabType
    
    @State private var scrollOffset: CGFloat = 0
    @State private var imageWidth: CGFloat = 0
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack {
                    FTHeaderImageView(width: imageWidth, height: imageHeight)
                        .clipShape(ConcentricRectangle(corners: .concentric, isUniform: false))
                        .backgroundExtensionEffect()
                        .offset(y: scrollOffset < 0 ? scrollOffset : 0)
                    
                    VStack(spacing: 37) {
                        FTHeaderTextView()
                        
                        VStack(spacing: 20) {
                            if manager.isSuccessful == true {
                                VStack(spacing: 20) {
                                    Picker("", selection: $manager.selectedTab.animation()) {
                                        Text("From Bangkok")
                                            .tag(Tab.fromBangkok)
                                        
                                        Text("From Islands")
                                            .tag(Tab.fromIslands)
                                    }
                                    .pickerStyle(.segmented)
                                    .labelsHidden()
                                    
                                    FTTableView(schedule: schedule)
                                }
                            }
                            
                            FTTimetableView()
                        }
                        
                        FTReasonsView()
                        FTFooterView()
                    }
                    .scenePadding()
                }
            }
            .animation(.default, value: manager.isSuccessful)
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
        .onChange(of: scenePhase) {
            if scenePhase == .active {
                self.refreshID = UUID()
            }
        }
        .task(id: refreshID) {
            manager.isSuccessful = await manager.fetchRecommendations()
            await manager.fetchPDF()
        }
    }
    
    private var imageHeight: CGFloat {
        let imageHeight = imageWidth * 0.5625
        if scrollOffset >= 0 { return imageHeight }
        
        let deltaHeight = scrollOffset * 0.2
        return imageHeight - deltaHeight
    }
    
    private var schedule: [RecommendedModel] {
        return manager.tabs[manager.selectedTab] ?? []
    }
}

#Preview {
    ContentView()
}
