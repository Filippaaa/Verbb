import Foundation

struct ConjugatedVerb: Identifiable, Decodable {
    let id: String
    
    let verb_id: String
    let tense_id: String
    
    let p1: String?
    let p2: String?
    let p3: String?
    let p4: String?
    let p5: String?
    let p6: String?
    
    subscript(pronoun: Pronoun) -> String? {
        switch pronoun {
        case .p1: return p1
        case .p2: return p2
        case .p3: return p3
        case .p4: return p4
        case .p5: return p5
        case .p6: return p6
        }
    }
    
}

