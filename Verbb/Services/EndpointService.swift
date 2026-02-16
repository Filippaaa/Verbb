import Foundation

class EndpointService {
     static func constructEndpoint(for language: Language) -> String {
            var endpoint = ""
            
            switch language {
            case .en:
                endpoint += "_en"
            case .sp:
                endpoint += "_sp"
            }
            return endpoint
        }
}
