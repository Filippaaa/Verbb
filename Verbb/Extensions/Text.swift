import SwiftUI
//FIXME: fonts
extension Text {
    func title() -> some View {
        self
            .font(.system(size: 34, weight: .bold))
            .foregroundStyle(Color.white)
    }
    
    func headline() -> some View {
        self
            .font(.system(size: 20, weight: .semibold))
            .foregroundStyle(Color.white)
    }
    
    func verb() -> some View {
        self.font(.system(size: 26, weight: .medium))
    }

    func tense() -> some View {
        self
            .font(.system(size: 18))
            .foregroundStyle(Color.darkGray)
    }
    
    func footnote() -> some View {
        self
            .font(.system(size: 12, weight: .light))
        
    }
    
}
