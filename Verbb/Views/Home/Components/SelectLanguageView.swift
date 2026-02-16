import SwiftUI

struct SelectLanguageView: View {
    
    @ObservedObject var vm: HomeViewModel
    @Environment(\.dismiss) var dismiss
    
    @State private var initialNativeLang: Language
    @State private var initialThirdLang: Language
    
    init(vm: HomeViewModel) {
        self.vm = vm
        _initialNativeLang = State(initialValue: vm.nativeLanguage)
        _initialThirdLang = State(initialValue: vm.studyLanguage)
    }
    
    var body: some View {
        VStack(spacing: 14){
          
            Image(systemName: "xmark")
                .foregroundColor(.middleGray)
                .fontWeight(.semibold)
                .padding(7)
                .frame(maxWidth: .infinity, alignment: .trailing)
                .onTapGesture {
                    dismiss()
                }
               
            LanguageDropDownList(title: "Native Language", placeholder: $vm.nativeLanguage)
            
            LanguageDropDownList(title: "Third Language", placeholder: $vm.studyLanguage)
                    
            Button(action: {
               
               dismiss()
               
            }, label: {
                QuinaryButton(text: "Update", disabled: vm.nativeLanguage == vm.studyLanguage || vm.nativeLanguage == initialNativeLang && vm.studyLanguage == initialThirdLang )
            })
                
            
        
            Spacer()
        }
        .padding(20)
    }
}

#Preview {
    SelectLanguageView(vm: HomeViewModel())
}
