import SwiftUI

struct DropDownList: View {
    
    @EnvironmentObject var vm: HomeViewModel
    
    var body: some View {
        
        List(vm.filteredVerbs, id: \.self) { verb in

            Button(verb.name){
                vm.select(verb)
            }
            .listRowSeparator(.hidden)
        }
        .buttonStyle(PlainButtonStyle())
        .frame(height: CGFloat(vm.filteredVerbs.count)*44)
        .listStyle(.plain)
        .cornerRadius(20)
        .frame(width: custWidth)
        
    }
}


#Preview {
    DropDownList()
        .environmentObject(HomeViewModel())
}
