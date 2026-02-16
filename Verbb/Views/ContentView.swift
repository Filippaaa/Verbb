import SwiftUI

struct ContentView: View {
    
    @StateObject var vm =  HomeViewModel()
    
    var body: some View {
       HomeView()
            .environmentObject(vm)
    }
}

#Preview {
    ContentView()
}


