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
                VStack {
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
                        }
                    }
                }
                .scenePadding()
            }
            .scrollIndicators(.hidden)
            .background(.background.secondary)
            .navigationTitle("Book Ferry")
        }
    }
    
    var crossings: [QueryModel.CrossingModel] {
        query.tripType == .multiDestination ? query.crossings : [query.crossings[0]]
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
