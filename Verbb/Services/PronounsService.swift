import Foundation

class PronounsService {
    
    static func fetchPronouns(for language: Language) throws -> Pronouns {
        
        let endpoint = EndpointService.constructEndpoint(for: language)
        
        guard let url = Bundle.main.url(forResource: "Data/pronouns\(endpoint)", withExtension: "json") else { throw PronounsError.url }
        do {
            let data = try Data(contentsOf: url)
            let decoder = JSONDecoder()
            let pronouns = try decoder.decode(Pronouns.self, from: data)
            return pronouns
            
        }
        catch {
            throw PronounsError.decoding(error)
        }
    }
}
