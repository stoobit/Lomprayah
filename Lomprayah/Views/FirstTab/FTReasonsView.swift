//
//  FTReasonsView.swift
//  Lomprayah
//
//  Created by Till Brügmann on 18.09.26.
//

import SwiftUI

struct FTReasonsView: View {
    var body: some View {
        VStack(spacing: 20)  {
            Text("Why travel with Lomprayah?")
                .font(.title2.bold())
           
            VStack {
                HStack {
                    ReasonView(title: "Easy Bookings", image: .bookings)
                    ReasonView(title: "Vast Network", image: .routes)
                }
                
                HStack {
                    ReasonView(title: "Promotions", image: .promotions)
                    ReasonView(title: "Full-Journey Care", image: .service)
                }
            }
        }
    }
}

fileprivate struct ReasonView: View {
    var title: String
    var image: ImageResource
    
    var body: some View {
        VStack {
            Image(image)
                .resizable()
                .frame(width: 75, height: 75)
            
            Text(title)
                .font(.callout.bold())
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(.background.secondary)
        .clipShape(.rect(cornerRadius: 25))
    }
}

#Preview {
    FTReasonsView()
}
