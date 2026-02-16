import Foundation

struct Pronouns: Decodable, Sequence {
    let p1: [String]
    let p2: [String]
    let p3: [String]
    let p4: [String]
    let p5: [String]
    let p6: [String]
    
    func makeIterator() -> AnyIterator<[String]> {
            var index = 1
            let pronounArrays = [p1, p2, p3, p4, p5, p6]
            return AnyIterator {
                defer { index += 1 }
                return index < pronounArrays.count ? pronounArrays[index] : nil
            }
        }
    
    subscript(pronoun: Pronoun) -> String {
        switch pronoun {
        case .p1: return p1.randomElement()!
        case .p2: return p2.randomElement()!
        case .p3: return p3.randomElement()!
        case .p4: return p4.randomElement()!
        case .p5: return p5.randomElement()!
        case .p6: return p6.randomElement()!
        }
    }
}




