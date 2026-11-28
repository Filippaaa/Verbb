import SwiftUI

struct ShuffleModeView: View {
        
    init(selectedVerbs: [Verb], selectedForms: [Form], studyLanguage: Language, nativeLanguage: Language) {
        self._vm = StateObject(wrappedValue:
                                ShuffleModeViewModel(
                                    selectedVerbs: selectedVerbs,
                                    selectedForms: selectedForms,
                                    nativeLanguage: nativeLanguage,
                                    studyLanguage: studyLanguage))
    }
    
    @StateObject var vm: ShuffleModeViewModel
    @Environment(\.dismiss) var dismiss
    @State private var showAlert = false
    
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
        else{
            VStack(alignment: .leading, spacing: 1){

                        
                HorizontalProgressbar(progress: vm.progress)

                Text(vm.currentElement[0])
                    .verb()
                    .padding(.top, 60)
                

           
                Text("\(vm.currentElement[1]) - \(vm.currentElement[2])")
                        .tense()
                        .padding(.bottom, 34)
                    
                TextBoxWithPronoun(answerStatus: $vm.answerStatus, input: $vm.input, pronoun: vm.currentElement[3], onCommit: { vm.checkAnswer() })

                
                Spacer()

            }
            .navigationBarHidden(true)
            .padding(.horizontal, spacing)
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
           .fullScreenCover(isPresented: $vm.showEndOfRoundView) {
               EndOfRoundView(
                   actionOne: {
                       await vm.playAnotherRound()
                   },
                   totalCorrectlyAnswered: vm.verbList.count * 6 * vm.formList.count - vm.gameList.count - vm.falselyAnswered.count,
                   totalNumberOfVerbs: vm.verbList.count * 6 * vm.formList.count,
                   initialProgress: Double(vm.verbList.count * 6 * vm.formList.count - vm.gameList.count - vm.falselyAnswered.count) / 10,
                   showContinueView: $vm.showEndOfRoundView,
                   playmode: .shuffle
               )
            }
            .fullScreenCover(isPresented: $vm.showEndOfGameView) {
                EndOfGameView(actionOne: vm.playAnotherGame, playmode: .shuffle)
            }
        }
    }
}


