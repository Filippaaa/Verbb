import SwiftUI

struct Textbox: View {
   
    @Binding var answerStatus: AnswerStatus
    @Binding var input: String
    let onCommit: (() -> Void)?
    
    
    var body: some View {

        TextField("", text: $input)
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 10)
                    .stroke(answerStatus.borderColor, lineWidth: answerStatus.borderWidth)
                    .frame(maxWidth: .infinity)
                    .frame(height: 70)
                    .foregroundColor(.white)
                    .cornerRadius(10)
                    .textInputAutocapitalization(.never)
            )
            .onSubmit() {
                onCommit?()
            }
      

//        TextField(text: $input) {
//            RoundedRectangle(cornerRadius: 10)
//                .stroke(.blue, lineWidth: answerStatus.borderWidth)
//                .frame(maxWidth: .infinity)
//                .frame(height: 70)
//                    .foregroundColor(.white)
//                    .cornerRadius(10)
//        }
//        RoundedRectangle(cornerRadius: 10)
//            .stroke(answerStatus.borderColor, lineWidth: answerStatus.borderWidth)
//            .frame(maxWidth: .infinity)
//            .frame(height: 70)
//                .foregroundColor(.white)
//                .cornerRadius(10)
//                .overlay(
//                    TextField("", text: $input, onCommit: onCommit ?? {} )
//                        .textInputAutocapitalization(.never)
//                        .padding()
//                        .autocorrectionDisabled()
//                )
        
    }
}

#Preview {
    Textbox(answerStatus: .constant(.correct), input: .constant("adf"), onCommit: {})
}

