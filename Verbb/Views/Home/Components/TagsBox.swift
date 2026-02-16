import SwiftUI

struct TagsBox: View {

    @EnvironmentObject var vm: HomeViewModel

    var body: some View {
        ScrollView {
            VStack(alignment: .center) {
                
                ForEach(vm.groupedTags, id: \.self) { tagGroup in
                    HStack {
                            ForEach(tagGroup, id: \.self) { verb in
                                
                                Tag(text: verb.name,
                                    action: {vm.remove(verb)}
                                )

                            }
                    }
                }
                
                Spacer()
            }
        }
    }
}

#Preview {
    TagsBox()
        .environmentObject(HomeViewModel())
}
