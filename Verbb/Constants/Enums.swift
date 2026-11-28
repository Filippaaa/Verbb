import Foundation
import SwiftUI

enum Pronoun: String, CaseIterable {
    case p1
    case p2
    case p3
    case p4
    case p5
    case p6
}

enum AnswerStatus: ShapeStyle {
    case notChecked
    case correct
    case incorrect
    
    var borderColor: Color {
        switch self {
        case .notChecked: return .middleGray
        case .correct: return .forestGreen
        case .incorrect: return .scarlet
        }
    }
    
    var borderWidth: CGFloat {
        return self == .notChecked ? 3 : 4
    }
}

enum Language: String, CaseIterable {
    case en = "English"
    case sp = "Spanish"
}

enum Playmodi: String, Identifiable, CaseIterable {
    var id : String { UUID().uuidString }
    case translation = "Translation"
    case shuffle = "Shuffle"
    case structured = "Structured"
    }

enum CurrentView {
    case searchVerb, selectTense, selectModus
}


enum AppError: Error {
    case verb
    case pronoun
    case conjugatedVerb
    
    var errorDescription: String? {
        switch self {
        case .verb:
            "There occured an error fetching a verb."
        case .pronoun:
            "There occured an error fetching the pronouns."
        case .conjugatedVerb:
            "There occured an error fetching a conjugated verb."
        }
    }
}

enum VerbError: Error {
    case url
    case decoding(Error)
    case verbNotFound
    
    var errorDescription: String? {
        switch self {
        case .url:
            return "There is an error with the url."
        case .verbNotFound:
            return "Couldn't find the Verb."
        case .decoding:
            return "Couldn't decode the Verb."
            
        }
    }
}

enum FormError: Error {
    case url
    case decoding(Error)
    
    var errorDescription: String? {
        switch self {
        case .url:
            return "There is an error with the url."
        case .decoding:
            return "Couldn't decode the Form."
            
        }
    }
}

enum ConjugatedVerbError: Error {
    case url
    case conjugatedVerbNotFound
    case decoding(Error)

    
    var errorDescription: String? {
        switch self {
        case .url:
            return "There is an error with the url."
        case .conjugatedVerbNotFound:
            return "Couldn't find the Conjugated Verb."
        case .decoding:
            return "Couldn't decode the Form."
            
        }
    }
}

enum PronounsError: Error {
    case url
    case decoding(Error)
    
    var errorDescription: String? {
        switch self {
        case .url:
            return "There is an error with the url."
        case .decoding:
            return "Couldn't decode the Pronouns."
            
        }
    }
}

