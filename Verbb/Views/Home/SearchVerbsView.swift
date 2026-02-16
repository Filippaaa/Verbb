import SwiftUI

struct SearchVerbsView: View {

    @EnvironmentObject var vm: HomeViewModel

    var body: some View {

        VStack{
            TagsBox()
                .padding(.top,  280)
            
            if !vm.selectedVerbs.isEmpty {
                
                DoubleButtonBar(text1: "Delete All", text2: "Next", action1: {vm.removeAllTags(); vm.deselectAllForms()}, 
                    action2: {vm.switchCurrentView(to: .selectTense)},
                    disabled: vm.selectedVerbs.count < 1)
                    .padding(.bottom, 30)
                    .transition(.move(edge: .trailing))
                
            }
//            else {
//                HStack{
//                    Spacer()
//                    Image(systemName: "globe")
//                        .padding(30)
//                        .font(.system(size: 34))
//                        .foregroundStyle(Color.gray)
//                        .onTapGesture {
//                            vm.showSelectLanguageView = true
//                        }
//                }
//            }
         
        }

        VStack{
                Searchbar()
                

            if !vm.input.isEmpty {
                    DropDownList()
            }

        Spacer()

        }
        .padding(.top, 100)
        Spacer()

    }
}


#Preview {
    SearchVerbsView()
        .environmentObject(HomeViewModel())
}
