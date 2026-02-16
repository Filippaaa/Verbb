import Foundation
import SwiftUI

class TranslationModeViewModel: ObservableObject {
    
    init(selectedVerbs: [Verb], nativeLanguage: Language, studyLanguage: Language) {
        self.verbList = selectedVerbs
        self.nativeLanguage = nativeLanguage
        self.studyLanguage = studyLanguage
        
        isLoading = true
        createGameList()
        Task.init {
            await createRoundList()
        }
      
    }
    
    var verbList: [Verb]
    private let nativeLanguage: Language
    private let studyLanguage: Language

    var gameList: [Verb] = []
    private var roundList: [[String]] = []
    var elementsInCurrentRound: Int = 0
    
    var falselyAnswered: [[String]] = []
    private var answeredCount: Int = 0
   
    @Published var isLoading: Bool = true
    @Published var error: Error? = nil
    
    var progress: Double {
        return Double(answeredCount)/Double(elementsInCurrentRound)
    }
    
    @Published var input = ""
    @Published var currentElement: [String] = []
    @Published var answerStatus: AnswerStatus = .notChecked
    @Published var showEndOfRoundView = false
    @Published var showEndOfGameView = false
    
    func createGameList(){
        gameList = verbList.shuffled()
    }
    
    @MainActor
    func createRoundList() async {

        let numberOfVerbsToFetch = max(0, min(10, gameList.count) - falselyAnswered.count)

        for _ in 0..<numberOfVerbsToFetch {
            guard let firstVerb = gameList.first else {
                return
            }
            do {
                let verbInNativeLanguage =  try await VerbService.fetch(verb: firstVerb, in: nativeLanguage)
                let element = [firstVerb.id,
                               verbInNativeLanguage.name,
                               firstVerb.name
                ]
                roundList.append(element)
                gameList.removeFirst()

            } catch {
                self.error = AppError.verb
            }
        }
        let randomIndex = Int.random(in: 0...roundList.count)
        roundList.insert(contentsOf: falselyAnswered, at: randomIndex)
        falselyAnswered.removeAll()
        elementsInCurrentRound = roundList.count
        currentElement = roundList.first ?? [""]
        isLoading = false
    }
    
    func checkAnswer() {

        let rightAnswer = roundList[0][2]
        
        if input.lowercased() == rightAnswer {
            answerStatus = .correct
            roundList.removeFirst()
            DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                self.display()
            }
        }
        else {
            answerStatus = .incorrect
            input = rightAnswer
            DispatchQueue.main.asyncAfter(deadline: .now() + 2){ [self] in
                self.falselyAnswered.append(roundList.first!)
                self.roundList.removeFirst()
                self.display()
            }
        }

    }
    
    func display() {
        answeredCount += 1
        input = ""
        answerStatus = .notChecked
        
        if roundList.isEmpty && falselyAnswered.isEmpty && gameList.isEmpty {
            showEndOfGameView = true
        }
        else if roundList.isEmpty && !falselyAnswered.isEmpty {
            showEndOfRoundView = true
        }
        else {
            currentElement = roundList.first ?? [""]
        }
    }
    

    
    func playAnotherRound() async {
        answeredCount = 0
        await createRoundList()
        showEndOfRoundView = false
    }
    
    func playAnotherGame() async {
        answeredCount = 0
        createGameList()
        await createRoundList()
        showEndOfGameView = false
    }
    
}
