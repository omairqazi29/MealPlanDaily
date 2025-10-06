import SwiftUI
struct ContentView: View {
    @State private var breakfast = ""
    @State private var lunch = ""
    @State private var dinner = ""
    
    var body: some View {
        ZStack {
            LinearGradient(gradient: Gradient(colors: [Color.green.opacity(0.6), Color.yellow.opacity(0.6)]), startPoint: .topLeading, endPoint: .bottomTrailing).ignoresSafeArea()
            VStack(spacing: 25) {
                Text("🍽️ Meal Plan Daily").font(.system(size: 36, weight: .bold)).foregroundColor(.white).padding(.top, 50)
                VStack(spacing: 20) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Breakfast").foregroundColor(.white).font(.headline)
                        TextField("Plan breakfast", text: $breakfast).padding().background(Color.white.opacity(0.9)).cornerRadius(10)
                    }
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Lunch").foregroundColor(.white).font(.headline)
                        TextField("Plan lunch", text: $lunch).padding().background(Color.white.opacity(0.9)).cornerRadius(10)
                    }
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Dinner").foregroundColor(.white).font(.headline)
                        TextField("Plan dinner", text: $dinner).padding().background(Color.white.opacity(0.9)).cornerRadius(10)
                    }
                }.padding(.horizontal)
                if !breakfast.isEmpty || !lunch.isEmpty || !dinner.isEmpty {
                    VStack(spacing: 10) {
                        Text("Today's Plan").font(.headline).foregroundColor(.white)
                        if !breakfast.isEmpty { Text("🌅 \(breakfast)").foregroundColor(.white) }
                        if !lunch.isEmpty { Text("☀️ \(lunch)").foregroundColor(.white) }
                        if !dinner.isEmpty { Text("🌙 \(dinner)").foregroundColor(.white) }
                    }.padding().background(Color.white.opacity(0.2)).cornerRadius(15).padding(.horizontal)
                }
                Spacer()
            }
        }
    }
}
#Preview { ContentView() }
