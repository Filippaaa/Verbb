import SwiftUI

struct LanguageDropDownList: View {
    
    let title: String
    @Binding var placeholder: Language
    @State var dropDownCollapsed: Bool = true
    
    var body: some View {
        VStack(alignment: .leading){
            Text(title)
                .footnote()
            HStack {
                Text(placeholder.rawValue)
                    .fontWeight(.semibold)
                    .foregroundStyle(.black)
                Spacer()
                Image(systemName: dropDownCollapsed ? "chevron.down" : "chevron.up")
                    .fontWeight(.black)
                 
            }
            .background(.white)
            .foregroundStyle(Color.middleGray)
            .padding()
            .frame(minWidth: 0, maxWidth: .infinity, alignment: .leading)
            .onTapGesture {
                withAnimation {
                    self.dropDownCollapsed.toggle()
                }
            }
            .background(
                RoundedRectangle(cornerRadius: 10)
                    .stroke(Color.middleGray, lineWidth: 2)
            )
            if !dropDownCollapsed {
                 
                List(Language.allCases, id: \.self) { language in
                        
                    Button(language.rawValue){
                            withAnimation {
                                placeholder = language
                                self.dropDownCollapsed.toggle()
                            }
                        }
                        .listRowSeparator(.hidden)
                        
                    }
                    .padding(.vertical, 4)
                    .buttonStyle(PlainButtonStyle())
                    .frame(minWidth: 0, maxWidth: .infinity, alignment: .leading)
                    .frame(maxHeight: 100)
                    .listStyle(.plain)
                    .overlay(
                        RoundedRectangle(cornerRadius: 10)
                            .stroke(Color.middleGray, lineWidth: 2)
                    )
                }
        }
    }
}
