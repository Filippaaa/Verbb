import SwiftUI

struct HomeView: View {
    
    @EnvironmentObject var vm: HomeViewModel
    
    @State private var path: [Int] = []
    var body: some View {

        NavigationView {
     
            ZStack{
                BackgroundView()
  
                if vm.currentView == .searchVerb {
                    SearchVerbsView()
                } else if vm.currentView == .selectTense {
                    SelectFormsView()
                     
                } else if vm.currentView == .selectModus {
                    SelectModusView()
                }
            }
            .ignoresSafeArea()
            .navigationBarTitle("")
            .navigationBarHidden(true)
            .frame(minWidth: 0, maxWidth: .infinity, minHeight: 0, maxHeight: .infinity)
            .toolbar(vm.selectedVerbs != [] ? .hidden : .visible, for: .tabBar)
            .fullScreenCover(isPresented: $vm.showSelectLanguageView) {
                SelectLanguageView(vm: vm)
            }
        }
    }
}
#Preview {
   HomeView()
        .environmentObject(HomeViewModel())
}

