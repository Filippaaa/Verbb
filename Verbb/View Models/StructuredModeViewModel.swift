import Foundation
import SwiftUI

class StructuredModeViewModel: ObservableObject {
    
    init(selectedVerbs: [Verb], selectedForms: [Form], nativeLanguage: Language, studyLanguage: Language) {
        self.verbList = selectedVerbs
        self.formList = selectedForms
        self.nativeLanguage = nativeLanguage
        self.studyLanguage = studyLanguage
        
        isLoading = true
        Task.init {
            try await self.getPronouns()
            await self.createGameList()
            await self.createRoundList()
            await self.display()
        }
    }
    
    var verbList: [Verb]
    var formList: [Form]
    private var pronounList: Pronouns?
    private let nativeLanguage: Language
    private let studyLanguage: Language
    
    var gameList: [(verb: Verb, form: Form)] = []
    private var roundList: [[String]] = []
    var falselyAnswered: [[String]] = []
    private var answeredCount: Int = 0
    var elementsInCurrentRound: Int = 0
    
    @Published var answerP1 = ""
    @Published var answerP2 = ""
    @Published var answerP3 = ""
    @Published var answerP4 = ""
    @Published var answerP5 = ""
    @Published var answerP6 = ""
    
    @Published var isLoading = true
    
    @Published var currentVFPC: [String] = []
    @Published var answerStatus: [AnswerStatus] = [.notChecked, .notChecked, .notChecked, .notChecked, .notChecked, .notChecked]
    @Published var answers = ["", "", "", "", "", ""]
    
    @Published var error: Error?
    @Published var showEndOfRoundView = false
    @Published var showEndOfGameView = false
    
    var progress: Double {
        return Double(answeredCount)/Double(elementsInCurrentRound)
    }
    
    @MainActor
    func getPronouns() throws {
        do {
            pronounList = try PronounsService.fetchPronouns(for: studyLanguage)
        }
        catch{
            self.error = AppError.pronoun
        }
    }
    
    @MainActor
    func createGameList() {
        
        var provisionalGameList: [(verb: Verb, form: Form)] = []
        
        for verb in verbList {
            for form in formList {
                let combination = (verb: verb, form: form)
                provisionalGameList.append(combination)
            }
        }
        gameList = provisionalGameList.shuffled()
        
    }
    
    @MainActor
    func createRoundList() async {
        
        guard let pronounList = pronounList else { return }
        let numberOfConjugatedVerbsToFetch = min(gameList.count, 10 - falselyAnswered.count)
        
        for _ in 0..<numberOfConjugatedVerbsToFetch {
            guard let element = gameList.first else { return }
            
            do {
                let conjugatedVerb = try ConjugatedVerbService.fetchConjugatedVerb(verb: element.verb, form: element.form, language: studyLanguage)
                
                var roundElement: [String] = []
                roundElement.append(element.verb.name)
                roundElement.append(element.form.modus)
                roundElement.append(element.form.tense)
                
                for pronoun in Pronoun.allCases {
                    let conjugatedVerb = conjugatedVerb[pronoun]
                    if conjugatedVerb != nil {
                        roundElement.append(pronounList[pronoun])
                        roundElement.append(conjugatedVerb!)
                    }
                }
                roundList.append(roundElement)
                gameList.removeFirst()
            } catch {
                self.error = AppError.conjugatedVerb
            }
        }
        let randomIndex = Int.random(in: 0...roundList.count)
        roundList.insert(contentsOf: falselyAnswered, at: randomIndex)
        falselyAnswered.removeAll()
        elementsInCurrentRound = roundList.count
    }
    @MainActor
    func display() {
        answers = Array(repeating: "", count: 6)
        answerStatus = Array(repeating: .notChecked, count: 6)
        
        if roundList.isEmpty && falselyAnswered.isEmpty && gameList.isEmpty {
            showEndOfGameView = true
        }
        else if roundList.isEmpty && !falselyAnswered.isEmpty {
            showEndOfRoundView = true
        }
        else {
            currentVFPC = roundList.first ?? [""]
        }
        isLoading = false
    }
    
    @MainActor
    func checkAnswers() {
        var correctlyAnsweredIndices: [Int] = []
        var allCorrect = true
        
        for i in 0..<(currentVFPC.count-3)/2 {
            let currentVFPCIndex = 4 + (i * 2)
            if answers[i] == currentVFPC[currentVFPCIndex] {
                answerStatus[i] = .correct
                correctlyAnsweredIndices.append(currentVFPCIndex)
            } else {
                answerStatus[i] = .incorrect
                answers[i] = currentVFPC[currentVFPCIndex]
                allCorrect = false
            }
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
            if allCorrect {
                self.roundList.removeFirst()
            } else {
                for correctlyAnsweredIndex in correctlyAnsweredIndices {
                    self.currentVFPC[correctlyAnsweredIndex] = ""
                    self.currentVFPC[correctlyAnsweredIndex - 1] = ""
                }
                self.currentVFPC.removeAll{ $0 == "" }
                self.falselyAnswered.append(self.currentVFPC)
                self.roundList.removeFirst()
            }
            self.answeredCount += 1
            self.display()
            
        }
    }
    
    @MainActor
    func playAnotherRound() async {
        answeredCount = 0
        await createRoundList()
        self.display()
        self.showEndOfRoundView = false
    }
    
    @MainActor
    func playAnotherGame() async {
        answeredCount = 0
        createGameList()
        await createRoundList()
        self.display()
        self.showEndOfGameView = false
    }
    
}
