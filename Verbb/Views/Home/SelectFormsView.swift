import SwiftUI

struct SelectFormsView: View {
    
    @EnvironmentObject var vm: HomeViewModel
    
    var body: some View {
        ZStack{
            ScrollView{
                VStack(alignment: .leading){
                    
                    Text("Select a tense")
                        .headline()
                        .padding(.top, 100)
                    
                    FormsList()

                    
                }
            }
            .scrollIndicators(.never)
            VStack{
                Spacer()
                DoubleButtonBar(text1: "Back", text2: "Next", action1: {vm.switchCurrentView(to: .searchVerb)}, action2: {vm.switchCurrentView(to: .selectModus)}, disabled: false)
                    .padding(.bottom, 30)
            }
        }
    }
    
}
    
#Preview {

    SelectFormsView()
        .environmentObject(HomeViewModel())
        
}
