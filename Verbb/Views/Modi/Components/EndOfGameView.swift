import SwiftUI

struct EndOfGameView: View {
    
    @State var counter = 0
    let actionOne: () async -> Void
    let playmode: Playmodi
    
    var body: some View {
        VStack{
            Spacer()
            Text("Congratulations!")
                .font(.system(size: 40, weight: .bold))
            Text("You just completed \(playmode == .translation ? "translating" : "conjugating") all verbs.")
                .font(.system(size: 20, weight: .regular))
                .padding(.top, 10)
            Spacer()
            Text("Play Again.")
                .foregroundColor(.white)
                .frame(width: custWidth, height: 54)
                .background(Color.lilac)
                .cornerRadius(50)
                .shadow(color: Color.middleGray, radius: 6, x: -1, y: 3)
                .onTapGesture {
                    Task {
                        await actionOne()
                    }
                }
//            SecondaryButton(text: "Take me back", action: {})

        }
        .confettiCannon(counter: $counter, num: 180, confettis: [.shape(.slimRectangle)], colors: [.yellow], confettiSize: 14)
        .onAppear{
            counter += 1
        }
    }
    
}

#Preview {
    EndOfGameView(actionOne: {}, playmode: .translation)
}
