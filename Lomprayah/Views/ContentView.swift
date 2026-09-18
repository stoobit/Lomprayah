import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            Tab("Home", systemImage: "house") {
                FirstTabView()
            }
            
            Tab("Book Ferry", systemImage: "ferry") {
                SecondTabView()
            }
            
            Tab("My Bookings", systemImage: "mail.stack") {
                ThirdTabView()
            }
        }
//        .tabBarMinimizeBehavior(.onScrollDown)
//        .tabViewBottomAccessory(isEnabled: true) {
//            WeatherMiniView()
//        }
    }
}

#Preview {
    ContentView()
}
