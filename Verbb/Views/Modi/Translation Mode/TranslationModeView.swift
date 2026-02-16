import SwiftUI

struct TranslationModeView: View {

    init(selectedVerbs: [Verb], nativeLanguage: Language, studyLanguage: Language) {
        self._vm = StateObject(wrappedValue:
                                TranslationModeViewModel(
                                    selectedVerbs: selectedVerbs,
                                    nativeLanguage: nativeLanguage,
                                    studyLanguage: studyLanguage)
        )
    }
    
    @StateObject var vm: TranslationModeViewModel
    @State private var showAlert = false
    @Environment(\.dismiss) var dismiss

    
    var body: some View {
        if vm.isLoading || vm.error != nil {
           LoadingView()
                .onReceive(vm.$error){error in
                    if error != nil {
                        showAlert = true
                    }
                }
                .alert(isPresented: $showAlert, content: {
                    Alert(title: Text("Error"),
                          message: Text(vm.error?.localizedDescription ?? "Try again."),
                          dismissButton: .cancel(Text("Cancel"), action: { dismiss() }))
                })
        }
        else {
            VStack(alignment: .leading){

                HorizontalProgressbar(progress: vm.progress)
                
                Text(vm.currentElement[1])
                    .verb()
                    .padding(.top, 60)
                    
                Textbox(answerStatus: $vm.answerStatus, input: $vm.input, onCommit: {vm.checkAnswer()})
              
                
                Spacer()

            }
            .navigationBarHidden(true)
            .padding(.horizontal, spacing)
            .fullScreenCover(
                isPresented: $vm.showEndOfRoundView){
                    EndOfRoundView(
                        actionOne: vm.playAnotherRound,
                        totalCorrectlyAnswered: vm.verbList.count-vm.gameList.count-vm.falselyAnswered.count,
                        totalNumberOfVerbs: vm.verbList.count,
                        initialProgress: Double((vm.verbList.count-vm.gameList.count-vm.falselyAnswered.count)/10),
                        showContinueView: $vm.showEndOfRoundView, playmode: .translation)
            }
            .onReceive(vm.$error){error in
                    if error != nil {
                        showAlert = true
                    }
                }
                .alert(isPresented: $showAlert, content: {
                    Alert(title: Text("Error"),
                          message: Text(vm.error?.localizedDescription ?? "Try again."),
                          dismissButton: .cancel(Text("Cancel"), action: { dismiss() }))
                })
            .fullScreenCover(
                    isPresented: $vm.showEndOfGameView){
                        EndOfGameView(actionOne: 
                                        { await  vm.playAnotherGame()}, playmode: .translation )
                }
        }
    }
}

#Preview {
    TranslationModeView(selectedVerbs: Verb.SPANISH_MOCKVERB, nativeLanguage: .en, studyLanguage: .sp)
}



