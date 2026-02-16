import SwiftUI

struct SelectModusView: View {
    
    @EnvironmentObject var vm: HomeViewModel
    @State var disabled = false
    
    var body: some View {
     
      
            VStack(alignment: .leading){
                
                Text("Select playmode")
                    .headline()
                    .padding(.top, 100)

                Spacer()

                VStack(spacing: 16) {
                    
                    NavigationLink{
                            TranslationModeView(
                                selectedVerbs: vm.selectedVerbs,
                                nativeLanguage: vm.nativeLanguage,
                                studyLanguage: vm.studyLanguage)
                            .onDisappear{vm.reset()}
                    } label: {
                        QuaternaryButton(text: "Translation Mode")
                        
                    }
                    .disabled(vm.isDisabled(for: .translation))
                    .onTapGesture{
                        vm.showAlert(.translation)
                    }
                    .alert(isPresented: $vm.isShowAlert) {
                        Alert(
                            title: Text(vm.allertTitle),
                            message: Text(vm.allertMessage)
                        )
                    }
                    

                    NavigationLink {
                            if vm.selectedForms != nil{
                                ShuffleModeView(
                                    selectedVerbs: vm.selectedVerbs,
                                    selectedForms: vm.selectedForms!,
                                    studyLanguage: vm.studyLanguage,
                                    nativeLanguage: vm.nativeLanguage)
                                .onDisappear{vm.reset()}
                            }
                    } label: {
                        QuaternaryButton(text: "Shuffle Mode")
                    }
                    .disabled(vm.isDisabled(for: .shuffle))
                    .onTapGesture{
                        vm.showAlert(.shuffle)
                    }
                    .alert(isPresented: $vm.isShowAlert) {
                        Alert(
                            title: Text(vm.allertTitle),
                            message: Text(vm.allertMessage)
                        )
                    }
                    
                    NavigationLink {
                        if vm.selectedForms != nil{
                            StructuredModeView(
                                selectedVerbs: vm.selectedVerbs,
                                selectedForms: vm.selectedForms!,
                                nativeLanguage: vm.nativeLanguage,
                                studyLanguage: vm.studyLanguage)
                            .onDisappear{vm.reset()}
                        }
                    } label: {
                        QuaternaryButton(text: "Structured Mode")
                    }
                    .disabled(vm.isDisabled(for: .structured))
                    .onTapGesture{
                        vm.showAlert(.structured)
                    }
                    .alert(isPresented: $vm.isShowAlert) {
                        Alert(
                            title: Text(vm.allertTitle),
                            message: Text(vm.allertMessage)
                        )
                    }
                  
                    
                }
                
                Spacer()
                
                SecondaryButton(text: "Back", action: { vm.switchCurrentView(to: .selectTense) })
                    .padding(.bottom, 30)
            }
            .edgesIgnoringSafeArea([.top, .bottom])
            }
    }
    
    
#Preview {
    SelectModusView()
        .environmentObject(HomeViewModel())
}

