import SwiftUI

struct StructuredModeView: View {
    
    init(selectedVerbs: [Verb], selectedForms: [Form], nativeLanguage: Language, studyLanguage: Language) {
        self._vm = StateObject(wrappedValue: StructuredModeViewModel(
            selectedVerbs: selectedVerbs,
            selectedForms: selectedForms, 
            nativeLanguage: nativeLanguage,
            studyLanguage: studyLanguage))
    }
    
    @StateObject var vm: StructuredModeViewModel
    @Environment(\.dismiss) var dismiss
    @State private var showAlert = false
   
    var body: some View {
        if vm.isLoading || vm.error != nil  {
            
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
            
        } else {
            VStack(alignment: .leading, spacing: 10){

                        
                HorizontalProgressbar(progress: vm.progress)

                Text(vm.currentVFPC[0])
                    .verb()
                    .padding(.top, 54)
                
                
                Text("\(vm.currentVFPC[1]) - \(vm.currentVFPC[2])")
                        .tense()
                        .padding(.bottom, 24)
                
                if vm.currentVFPC.indices.contains(3) {
                    TextBoxWithPronoun(answerStatus: $vm.answerStatus[0], input: $vm.answers[0], pronoun: vm.currentVFPC[3], onCommit: {})
                        .onSubmit {
                            vm.checkAnswers()
                        }
                }
                if vm.currentVFPC.indices.contains(5) {
                    TextBoxWithPronoun(answerStatus: $vm.answerStatus[1], input: $vm.answers[1], pronoun: vm.currentVFPC[5], onCommit: {})
                        .onSubmit {
                            vm.checkAnswers()
                        }
                }
                if vm.currentVFPC.indices.contains(7) {
                    TextBoxWithPronoun(answerStatus: $vm.answerStatus[2], input: $vm.answers[2], pronoun: vm.currentVFPC[7], onCommit: {})
                        .onSubmit {
                            vm.checkAnswers()
                        }
                }
                if vm.currentVFPC.indices.contains(9) {
                    TextBoxWithPronoun(answerStatus: $vm.answerStatus[3], input: $vm.answers[3], pronoun: vm.currentVFPC[9], onCommit: {})
                        .onSubmit {
                            vm.checkAnswers()
                        }
                }
                
                if vm.currentVFPC.indices.contains(11) {
                    TextBoxWithPronoun(answerStatus: $vm.answerStatus[4], input: $vm.answers[4], pronoun: vm.currentVFPC[11], onCommit: {})
                        .onSubmit {
                            vm.checkAnswers()
                        }
                }
                if vm.currentVFPC.indices.contains(13) {
                    TextBoxWithPronoun(answerStatus: $vm.answerStatus[5], input: $vm.answers[5], pronoun: vm.currentVFPC[13], onCommit: {})
                        .onSubmit {
                            vm.checkAnswers()
                        }
                }
                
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
                    actionOne: vm.playAnotherRound,
                    totalCorrectlyAnswered: vm.verbList.count*vm.formList.count-vm.gameList.count-vm.falselyAnswered.count,
                    totalNumberOfVerbs: vm.verbList.count*vm.formList.count,
                    initialProgress: Double((vm.verbList.count*vm.formList.count-vm.gameList.count-vm.falselyAnswered.count)/10),
                    showContinueView: $vm.showEndOfRoundView,
                    playmode: .structured)
            }
            .fullScreenCover(isPresented: $vm.showEndOfGameView) {
                EndOfGameView(actionOne: vm.playAnotherGame, playmode: .structured)
                   
            }
        }

  
    }
}
