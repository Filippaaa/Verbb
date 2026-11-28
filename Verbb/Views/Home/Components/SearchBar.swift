import SwiftUI

struct Searchbar: View {
    
    @EnvironmentObject var vm: HomeViewModel
    
    var body: some View {
        VStack(alignment: .leading){
            Image("Logo")
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(height: 70)
                .clipped()
            
            RoundedRectangle(cornerRadius: 300)
                .frame(width: custWidth, height: 70)
                .foregroundColor(.white)
                .overlay(
                    HStack{
                        Image(systemName: "magnifyingglass")
                            .foregroundColor(.middleGray)
                            .font(.system(size: 24))
                        
                        TextField("", text: $vm.input)
                            .textInputAutocapitalization(.none)
                            
                        
                    }
                        .padding(.horizontal,16)
                )
        }
        
    }
}

#Preview {
    Searchbar()
        .environmentObject(HomeViewModel())
}
