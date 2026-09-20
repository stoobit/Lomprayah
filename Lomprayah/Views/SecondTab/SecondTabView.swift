//
//  SecondTabView.swift
//  Lomprayah
//
//  Created by Till Brügmann on 17.09.26.
//

import SwiftUI

struct SecondTabView: View {
    @State private var query: QueryModel = .init()
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    Picker("", selection: $query.tripType.animation(.bouncy)) {
                        ForEach(QueryModel.TripType.allCases) { type in
                            Text(type.rawValue)
                                .tag(type)
                        }
                    }
                    .pickerStyle(.segmented)
                    .labelsHidden()
                    
                    VStack(spacing: 1) {
                        Stepper(value: $query.passengers.adult.animation(), in: 0...100) {
                            HStack {
                                Image(systemName: "person.fill")
                                    .foregroundStyle(Color.accent)
                                    .imageScale(.large)
                                
                                VStack(alignment: .leading) {
                                    Text("^[\(query.passengers.adult) Adult](inflect: true)")
                                        .monospacedDigit()
                                        .contentTransition(.numericText())
                                    
                                    Text("Age 11+")
                                        .foregroundStyle(Color.secondary)
                                        .font(.footnote)
                                }
                            }
                        }
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(.background.secondary)
                        
                        Stepper(value: $query.passengers.child.animation(), in: 0...100) {
                            HStack {
                                Image(systemName: "person.fill")
                                    .foregroundStyle(Color.accent)
                                    .imageScale(.large)
                                
                                VStack(alignment: .leading) {
                                    Text("^[\(query.passengers.child) Child](inflect: true)")
                                        .monospacedDigit()
                                        .contentTransition(.numericText())
                                    
                                    Text("Age 2 - 10")
                                        .foregroundStyle(Color.secondary)
                                        .font(.footnote)
                                }
                            }
                        }
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(.background.secondary)
                    }
                    .clipShape(.rect(cornerRadius: 25))
                    
                    ForEach(crossings) { crossing in
                        @Bindable var crossing = crossing
                        
                        VStack(spacing: 1) {
                            HStack(spacing: 1) {
                                VStack {
                                    Text("FROM")
                                        .font(.footnote)
                                        .foregroundStyle(Color.secondary)
                                    
                                    Text("Koh Samui")
                                        .fontWeight(.semibold)
                                }
                                .padding()
                                .frame(maxWidth: .infinity)
                                .background(.background.secondary)
                                
                                VStack {
                                    Text("TO")
                                        .font(.footnote)
                                        .foregroundStyle(Color.secondary)
                                    
                                    Text("Koh Phangan")
                                        .fontWeight(.semibold)
                                }
                                .padding()
                                .frame(maxWidth: .infinity)
                                .background(.background.secondary)
                            }
                            .overlay {
                                let singleArrow: Bool = crossing.type != .primary || query.tripType != .roundTrip
                                Image(systemName: singleArrow ? "arrow.right" : "arrow.left.arrow.right")
                                    .contentTransition(.symbolEffect(.replace.downUp.byLayer, options: .nonRepeating))
                                    .foregroundStyle(Color.secondary)
                                    .imageScale(.small)
                                    .padding(5)
                                    .background(in: Circle())
                                    .backgroundStyle(.background.secondary)
                                    .scaleEffect(x: 1, y: -1)
                            }
                            
                            DatePicker(selection: $crossing.date, displayedComponents: .date) {
                                HStack {
                                    Image(systemName: "calendar")
                                        .foregroundStyle(Color.accent)
                                        .imageScale(.large)
                                    
                                    Text("Depature Date")
                                        .monospacedDigit()
                                        .contentTransition(.numericText())
                                }
                            }
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(.background.secondary)
                            
                            if query.tripType == .roundTrip {
                                DatePicker(selection: $query.crossings[1].date, displayedComponents: .date) {
                                    HStack {
                                        Image(systemName: "calendar")
                                            .foregroundStyle(Color.accent)
                                            .imageScale(.large)
                                        
                                        Text("Return Date")
                                            .monospacedDigit()
                                            .contentTransition(.numericText())
                                    }
                                }
                                .padding()
                                .frame(maxWidth: .infinity)
                                .background(.background.secondary)
                            }
                        }
                        .clipShape(.rect(cornerRadius: 25))
                        .transition(
                            .asymmetric(
                                insertion: .push(from: .bottom),
                                removal: .push(from: .top)
                            )
                        )
                        .modifier(STSwipeAction(isEnabled: crossing.type == .other))
                    }
                }
                .scenePadding()
            }
            .swipeActionsContainer()
            .scrollIndicators(.hidden)
            .navigationTitle("Book Ferry")
            .background(.background.secondary)
            .scrollEdgeEffectStyle(.soft, for: .bottom)
            .safeAreaBar(edge: .bottom) {
                Button(action: {  }) {
                    Text("Search")
                        .font(.headline)
                        .padding(7)
                }
                .buttonStyle(.glassProminent)
                .buttonBorderShape(.capsule)
                .buttonSizing(.flexible)
                .tint(.brandRed)
                .scenePadding()
            }
        }
        .onAppear(perform: { query.crossings.append(.init(.other)) })
    }
    
    var crossings: [QueryModel.CrossingModel] {
        query.tripType == .multiDestination ? query.crossings : [query.crossings[0]]
    }
}

struct STSwipeAction: ViewModifier {
    var isEnabled: Bool
    
    func body(content: Content) -> some View {
        if isEnabled {
            content
                .swipeActions(edge: .trailing, allowsFullSwipe: false) {
                    Button("Remove", systemImage: "xmark", role: .destructive) {
                        
                    }
                }
        } else {
            content
        }
    }
}

#Preview {
    ContentView()
}


//VStack {
//    VStack { }
//        .frame(maxWidth: .infinity)
//        .frame(height: height, alignment: .bottom)
//        .glassEffect(
//            .regular, in: .rect
//        )
//        .background {
//            Image(.header)
//                .resizable()
//                .scaledToFill()
//                .frame(height: height)
//            
//        }
//    
//    Spacer()
//    
//    
//}
//.frame(maxWidth: .infinity, maxHeight: .infinity)
//.background(.background.secondary)
//.ignoresSafeArea()
