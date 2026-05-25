import SwiftUI

struct MainView: View {
    var body: some View {
        Grid {
            GridRow {
                ContentView(title: CalcButton.clear.rawValue, type: .utility) {
                    print("Zero")
                }
                ContentView(title: "0", type: .utility) {
                    print("Zero")
                }
                ContentView(title: "0", type: .utility) {
                    print("Zero")
                }
                ContentView(title: "0", type: .utility) {
                    print("Zero")
                }
                .padding(12)
            }
            
        }    }
}

#Preview {
    MainView()
}


struct ContentView: View {
    let title: String
    let type: CalcButton.ButtonType
    let action: () -> Void
    
    
    var backgroundColor: Color {
        switch type {
            case .number:
                return .darkText
            case .equals:
                return .accentOrange
            case .operator_:
                return .accentOrange
            case .utility:
                return .utilityGray
        }
    }
    
    var foregroundColor: Color {
        switch type {
            case .number:
                return .utilityGray
            case .equals:
                return .utilityGray
            case .operator_:
                return .utilityGray
            case .utility:
                return .darkText
        }
    }
    
    var body: some View {
        Button(title) {
            action()
        }
        .font(.title)
        .bold()
        .frame(maxWidth: .infinity)
        .frame(height: 100)
        .background(backgroundColor)
        .foregroundColor(foregroundColor)
        .cornerRadius(24)
    }
}
