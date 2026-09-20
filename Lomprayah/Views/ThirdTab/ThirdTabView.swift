//
//  ThirdTabView.swift
//  Lomprayah
//
//  Created by Till Brügmann on 17.09.26.
//

import SwiftUI

struct ThirdTabView: View {
    var body: some View {
        VStack {
           TTWalletButtonView()
        }
        .scenePadding()
    }
}

#Preview {
    ThirdTabView()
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
