import SwiftUI

struct FormsList: View {
    
    @EnvironmentObject var vm: HomeViewModel

    var body: some View {
        VStack(alignment: .leading) {
            ForEach(vm.modi, id: \.self) { modus in
                Text(modus)
                    .font(.system(size: 16))
                    .fontWeight(.medium)
                    .padding(.top, 8)
                    .padding(.bottom, -3)
                
                ForEach(vm.forms.filter{ $0.modus == modus }) { tense in
                    Button(action: {
                        vm.select(tense)
                    }, label: {
                        HStack{
                            Checkbox(isSelected: vm.selectedForms?.contains{ $0.id == tense.id } ?? false)
                            Text(tense.tense)
                                .font(.system(size: 16))
                                .foregroundStyle(Color.black)
                            Spacer()
                        }
                    })
                }
            }
        }
        .padding(spacing)
        .frame(maxWidth: custWidth)
        .background(Color.white)
        .cornerRadius(20)

    }
}

struct FormsList_Previews: PreviewProvider {
    static var previews: some View {
        let vm = HomeViewModel()
        FormsList()
            .environmentObject(vm)
    }
}
