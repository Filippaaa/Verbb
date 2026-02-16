import Foundation

class FormService {
    static func fetchForms(for language: Language) throws -> [Form] {
        
        let endpoint = EndpointService.constructEndpoint(for: language)
        
        guard let url = Bundle.main.url(forResource: "Data/forms\(endpoint)", withExtension: "json") else { throw FormError.url }
        do {
            let data = try Data(contentsOf: url) 
            let decoder = JSONDecoder()
            let forms = try decoder.decode([Form].self, from: data)
            return forms
        }
        catch {
            print("Error decoding JSON: \(error)")
            throw FormError.decoding(error)
        }
    }
    
}
