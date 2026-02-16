import SwiftUI

class HomeViewModel: ObservableObject {
    
    init() {
        currentView = .searchVerb
        getVerbs()
        getForms()
    }

    @Published private(set) var currentView: CurrentView
    @Published  var nativeLanguage: Language = .en
    @Published  var studyLanguage: Language = .sp
    
    //SelectVerbView
    @Published var input = ""
    @Published var isTyping = false
    @Published var verbs: [Verb] = []
    @Published private(set) var selectedVerbs: [Verb] = [] { didSet { groupedTags = createGroupedTags(selectedVerbs) } }
    @Published var showSelectLanguageView: Bool = false
    var tags: [Verb] = []
    var groupedTags: [[Verb]] = [[Verb]]()
    
    //SelectTenseView
    @Published var forms: [Form] = []
    @Published var selectedForms: [Form]? = nil
    
    //SelectModusView
    @Published private(set) var selectedP: Playmodi? = nil
    @Published var isShowAlert = false
    @Published private(set) var allertTitle = ""
    @Published var allertMessage = ""
    @Published var letGameBegin = false
   

    func switchCurrentView(to currentView: CurrentView) {
        switch currentView {
        case .searchVerb:
                self.currentView = .searchVerb
            
        case .selectTense:
                self.currentView = .selectTense
            
        case .selectModus:
                self.currentView = .selectModus
            
        }
    }
    
    func reset() {
        currentView = .searchVerb
//        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
            self.input = ""
            self.selectedVerbs = []
            self.selectedForms = []
            self.selectedP = nil
//        }
    }

    //SelectVerbView
    func getVerbs() {
        do {
            verbs = try VerbService.fetchVerbs(language: studyLanguage)
        } catch let error {
            print("Error fetching verbs: \(error)")
        }
    }
    
    var filteredVerbs: [Verb] {
        let filteredArray = verbs.filter { verb in
            return verb.name.lowercased().starts(with: input.lowercased())
        }
        
        return Array(filteredArray.prefix(10))
    }
    

    
    func createGroupedTags(_ tags: [Verb]) -> [[Verb]] {
        
        var groupedTags: [[Verb]] = [[Verb]]()
        var tempTags: [Verb] = [Verb]()
        var width: CGFloat = 0
        
        for verb in tags {
           
            let label = UILabel()
            label.text = verb.name
            label.sizeToFit()
            
            let labelWidth = label.frame.size.width + 40
            
            if (width + labelWidth + 55) < custWidth {
                width += labelWidth
                tempTags.append(verb)
            }
            else {
                width = labelWidth
                groupedTags.append(tempTags)
                tempTags.removeAll()
                tempTags.append(verb)
            }
        }
        
        groupedTags.append(tempTags)
        return groupedTags
        
    }
    
    func remove(_ verb: Verb) {
        selectedVerbs.removeAll { $0 == verb }
        isTyping = false
    }
    
    func removeAllTags() {
        selectedVerbs.removeAll()
    }
    
    func select(_ verb: Verb) {
        
        if !selectedVerbs.contains(verb) {
            selectedVerbs.append(verb)
            input = ""
        }
        
    }

    //SelectTenseView
    func getForms() {
        do {
            forms = try FormService.fetchForms(for: studyLanguage)
        }
        catch {
            print("error")
        }
       
    }
    
    var modi: [String] {
        let uniqueModus = Array(Set(forms.map { $0.modus }))
        return uniqueModus.sorted { (modus1, modus2) -> Bool in
            guard let index1 = forms.firstIndex(where: { $0.modus == modus1 }),
                  let index2 = forms.firstIndex(where: { $0.modus == modus2 }) else {
                return false
            }
            return index1 < index2
        }
    }
    
    
    
    func select(_ form: Form) {
        if selectedForms == nil {
            selectedForms = [form]
        } else if let index = selectedForms?.firstIndex(where: { $0.id == form.id }) {
            selectedForms?.remove(at: index)
        } else {
            selectedForms?.append(form)
        }
    }
    
    
    func deselectAllForms() {
        selectedForms?.removeAll()
    }
    
    //SelectModusView
    func showAlert(_ playmode: Playmodi) {
        switch playmode {
            case .translation :
                allertTitle = "No verb selected"
                allertMessage = "You need to select at least one verb to play Translation Mode."

        case  .shuffle, .structured :
            if selectedVerbs.count < 1 {
                allertTitle = "No verb selected"
                allertMessage = "You need to select at least one verb to play \(playmode == .shuffle ? "Shuffle Mode" : "Structured Mode")."
            }
            else if selectedForms == nil {
                allertTitle = "No tense selected"
                allertMessage = "You need to select at least one tense to play \(playmode == .shuffle ? "Shuffle Mode" : "Structured Mode")."
            }
        }
        isShowAlert = true
    
    }
    
    func isDisabled(for playmode: Playmodi) -> Bool {
        switch playmode {
        case .translation:
            
            if selectedVerbs.count < 1 { return true }
            else { return false }
        
        case .shuffle, .structured:
            if selectedVerbs.count < 1 || selectedForms?.count ?? 0 < 1 {
                return true
            }
            else {
                return false
            }
        }

    }


}

