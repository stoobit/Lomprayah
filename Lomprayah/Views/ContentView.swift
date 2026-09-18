import SwiftUI

struct ContentView: View {
    @State private var selectedTab: Tab = .second
    
    var body: some View {
        TabView(selection: $selectedTab) {
            SwiftUI::Tab("Home", systemImage: "house", value: .first) {
                FirstTabView()
            }
            
            SwiftUI::Tab("Book Ferry", systemImage: "ferry", value: .second) {
                SecondTabView()
            }
            
            SwiftUI::Tab("My Bookings", systemImage: "mail.stack", value: .third) {
                ThirdTabView()
            }
        }
//        .tabBarMinimizeBehavior(.onScrollDown)
//        .tabViewBottomAccessory(isEnabled: true) {
//            WeatherMiniView()
//        }
    }
    
    enum Tab: Hashable {
        case first, second, third
    }
}

#Preview {
    ContentView()
}
