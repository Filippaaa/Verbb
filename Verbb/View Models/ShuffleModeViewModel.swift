import Foundation
import SwiftUI

class ShuffleModeViewModel: ObservableObject {

    init(selectedVerbs: [Verb], selectedForms: [Form], nativeLanguage: Language, studyLanguage: Language) {
        self.verbList = selectedVerbs
        self.formList = selectedForms
        self.nativeLanguage = nativeLanguage
        self.studyLanguage = studyLanguage
        
        isLoading = true
        Task.init {
            try await self.getPronouns()
            self.createGameList()
            await self.createRoundList()
            display()
        }
    }
    
    var verbList: [Verb]
    var formList: [Form]
    var pronounList: Pronouns?

    private let nativeLanguage: Language
    private let studyLanguage: Language
    

    var gameList: [(verb: Verb, form: Form, pronoun: Pronoun)] = []
    private var roundList: [[String]] = []
    var falselyAnswered: [[String]] = []
    private var answeredCount: Int = 0
    var elementsInCurrentRound: Int = 0
    
    @Published var isLoading = true
    @Published var input = ""
    @Published var currentElement: [String] = []
    @Published var answerStatus: AnswerStatus = .notChecked
    
    @Published var showEndOfRoundView = false
    @Published var showEndOfGameView = false
    @Published var error: Error? = nil
    
    var progress: Double {
        return Double(answeredCount)/Double(elementsInCurrentRound)
    }
    


    @MainActor
    func getPronouns() throws {
        do {
            pronounList = try PronounsService.fetchPronouns(for: studyLanguage)
        }
        catch{
            print("--------Error: 2")
            self.error = AppError.pronoun
        }
    }
    
    func createGameList() {
        
        let pronouns = Pronoun.allCases
        var provisionalGameList: [(verb: Verb, form: Form, pronoun: Pronoun)] = []
        
        for verb in verbList {
            for form in formList {
                for pronoun in pronouns {
                    let combination = (verb: verb, form: form, pronoun: pronoun)
                    provisionalGameList.append(combination)
                }
            }
        }
        gameList = provisionalGameList.shuffled()
    }
    
    @MainActor
    func createRoundList() async {

        guard let pronounList = pronounList else { return }
        let numberOfConjugatedVerbsToFetch = min(gameList.count, 10-falselyAnswered.count)


        for _ in 0..<numberOfConjugatedVerbsToFetch {
            guard let element = gameList.first else { return }
            
            do {
                let conjugatedVerb = try ConjugatedVerbService.fetchConjugatedVerb(verb: element.verb, form: element.form, language: studyLanguage)
               
                    let element = [
                        element.verb.name,
                        element.form.modus,
                        element.form.tense,
                        pronounList[element.pronoun],
                        conjugatedVerb[element.pronoun] ?? ""
                    ]
                
                roundList.append(element)
                gameList.removeFirst()
            } catch {
                print("--------Error: 3")
                self.error = AppError.conjugatedVerb
            }
        }
        let randomIndex = Int.random(in: 0...roundList.count)
        roundList.insert(contentsOf: falselyAnswered, at: randomIndex)
        falselyAnswered.removeAll()
        elementsInCurrentRound = roundList.count
    
    }

    func display() {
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
        isLoading = false
    }
    
    func checkAnswer() {

        let rightAnswer = roundList[0][4]
        
        if input.lowercased() == rightAnswer {
            answerStatus = .correct
            roundList.removeFirst()
            DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                self.display()
                self.answeredCount += 1
            }
        }
        else {
            answerStatus = .incorrect
            input = rightAnswer
            DispatchQueue.main.asyncAfter(deadline: .now() + 2){ [self] in
                self.falselyAnswered.append(roundList.first!)
                self.roundList.removeFirst()
                self.display()
                self.answeredCount += 1
            }
        }

    }

    
    func playAnotherRound() async {
        answeredCount = 0
        await createRoundList()
        DispatchQueue.main.sync {
            display()
            self.showEndOfRoundView = false
        }
    }
    
    func playAnotherGame() async {
        answeredCount = 0
        createGameList()
        await createRoundList()
        DispatchQueue.main.sync {
            display()
            self.showEndOfGameView = false
        }
    }
    
}
