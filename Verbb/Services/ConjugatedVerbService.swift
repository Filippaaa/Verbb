import Foundation

class ConjugatedVerbService {
    
    static func fetchConjugatedVerb(verb: Verb, form: Form, language: Language) throws -> ConjugatedVerb {
        
        let endpoint = EndpointService.constructEndpoint(for: language)
        
        guard let url = Bundle.main.url(forResource: "Data/conjugated_verb\(endpoint)", withExtension: "json" ) else { print("--------Error: 1")
            throw ConjugatedVerbError.url }

        
        do{
            let data = try Data(contentsOf: url)
            let decoder = JSONDecoder()
            let allConjugatedVerbs = try decoder.decode([ConjugatedVerb].self, from: data)
            if let conjugatedVerb = allConjugatedVerbs.first(where: { $0.verb_id == verb.id && $0.tense_id == form.id }) {
                return conjugatedVerb
               
            }
            else {
                print("--------Error: ConjugatedVerb Decoding")
                throw ConjugatedVerbError.conjugatedVerbNotFound
            }
            
        }
        catch{
            print("--------Error: ConjugatedVerb url")
            throw ConjugatedVerbError.decoding(error)
        }
        
    }
}
