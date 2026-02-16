import SwiftUI
struct TextBoxWithPronoun: View {
    
    @Binding var answerStatus: AnswerStatus
    @Binding var input: String
    let pronoun: String
    let onCommit: () -> Void

    var body: some View {
        RoundedRectangle(cornerRadius: 10)
            .stroke(answerStatus.borderColor, lineWidth: answerStatus.borderWidth)
            .frame(maxWidth: .infinity)
            .frame(height: 70)
            .foregroundColor(.white)
            .cornerRadius(10)
            .overlay(
                HStack{
                    Text(pronoun)
                    TextField("", text: $input)
                        .textInputAutocapitalization(.never)
                        .padding(.horizontal, 6)
                        .autocorrectionDisabled()
                        .onSubmit() {
                            onCommit()
                        }
                        
                }
                .padding(.horizontal, 16)
            )
    }
}
