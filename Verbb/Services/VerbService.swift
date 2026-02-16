import Foundation

class VerbService {
    
    static func fetch(verb: Verb, in language: Language) async throws -> Verb {
        
        let endpoint = EndpointService.constructEndpoint(for: language)
        
        guard let url = Bundle.main.url(forResource: "Data/verb\(endpoint)", withExtension: "json") else { throw VerbError.url }
        do {
            let data = try Data(contentsOf: url)
            let decoder = JSONDecoder()
            let allVerbs = try decoder.decode([Verb].self, from: data)
            if let verb = allVerbs.first(where: { $0.id == verb.id }) {
                return verb
            } else {
                print("Error: decoding Verb")
                throw VerbError.verbNotFound
            }
        }
        catch {
            print("Error: Verb url")
            throw VerbError.decoding(error)
        }
    }
    
    static func fetchVerbs(language: Language) throws -> [Verb] {
        
        let endpoint = EndpointService.constructEndpoint(for: language)
  
        guard let url = Bundle.main.url(forResource: "Data/verb\(endpoint)", withExtension: "json") else { throw VerbError.url }
       
        do {
            let data = try Data(contentsOf: url)
            let decoder = JSONDecoder()
            let verbs = try decoder.decode([Verb].self, from: data)
            return verbs
            } 
        catch {
            throw VerbError.decoding(error)
        }
    }


}
