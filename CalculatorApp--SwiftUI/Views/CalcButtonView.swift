import SwiftUI

struct CalcButtonView: View {
    let button: CalcButton
    let isActive: Bool
    let action: () -> Void
        
    private var backgroundColor: Color {
        switch button.buttonType {
        case .operator_:
            return isActive ? .white : Color("AccentOrange")
        case .equals:
            return Color("AccentOrange")
        case .utility:
            return Color("UtilityGray")
        case .number:
            return Color("NumberGray")
        }
    }
    
    private var foregroundColor: Color {
        switch button.buttonType {
        case .operator_:
            return isActive ? Color("AccentOrange") : .white
        case .equals:
            return .white
        case .utility:
            return Color("DarkText")
        case .number:
            return .white
        }
    }
    
    var body: some View {
        Button(action: {
            action()
        }) {
            ZStack {
                RoundedRectangle(cornerRadius: 28, style: .continuous)
                    .fill(backgroundColor)
                
                // Inner highlight
                RoundedRectangle(cornerRadius: 28, style: .continuous)
                    .fill(
                        LinearGradient(
                            colors: [Color.white.opacity(0.12), Color.clear],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                
                Text(button.rawValue)
                    .font(.system(size: button == .clear || button == .plusMinus || button == .percent ? 22 : 28, weight: .medium, design: .rounded))
                    .foregroundColor(foregroundColor)
            }
        }
    }
}

#Preview {
    CalcButtonView(button: .add, isActive: false, action: {
        print("Pressed")
    })
}
