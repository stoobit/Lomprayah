//
//  TTWalletButtonView.swift
//  Lomprayah
//
//  Created by Till Brügmann on 18.09.26.
//

import SwiftUI
import PassKit

struct TTWalletButtonView: View {
    @State private var selectedPass: PKPass?
    
    var body: some View {
        AddPassToWalletButton(action: openPass)
            .frame(height: 50)
            .clipShape(.capsule)
            .sheet(item: $selectedPass) { pass in
                AddPassViewControllerRepresentable(pass: pass)
            }
    }
    
    private func openPass() {
        if let url = Bundle.main.url(forResource: "pass", withExtension: "pkpass"),
           let data = try? Data(contentsOf: url)
        {
            selectedPass = try? PKPass(data: data)
        }
    }
}

extension PKPass: @retroactive Identifiable {  }

fileprivate struct AddPassViewControllerRepresentable: UIViewControllerRepresentable {
    let pass: PKPass

    func makeUIViewController(context: Context) -> PKAddPassesViewController {
        guard let controller = PKAddPassesViewController(pass: pass) else {
            return PKAddPassesViewController()
        }
        
        return controller
    }

    func updateUIViewController(_ uiViewController: PKAddPassesViewController, context: Context) {
        
    }
}

#Preview {
    TTWalletButtonView()
}
