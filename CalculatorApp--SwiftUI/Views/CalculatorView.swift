import SwiftUI

struct CalculatorView: View {
    @State private var viewModel = CalculatorViewModel()
    @State private var showHistory = false
    @State private var displayScale: CGFloat = 1.0
    
    private let buttonRows: [[CalcButton]] = [
        [.clear, .plusMinus, .percent, .divide],
        [.seven, .eight, .nine, .multiply],
        [.four, .five, .six, .subtract],
        [.one, .two, .three, .add],
        [.zero, .decimal, .equals]
    ]
    
    var body: some View {
        NavigationStack {
            GeometryReader { geo in
                ZStack {
                        // Background
                    Color("Background")
                        .ignoresSafeArea()
                    
                        // Subtle radial glow at top
                    RadialGradient(
                        colors: [Color("AccentOrange").opacity(0.125), Color.clear],
                        center: .topTrailing,
                        startRadius: 0,
                        endRadius: geo.size.width * 0.8
                    )
                    .ignoresSafeArea()
                    
                    VStack(spacing: 0) {
                        
                        Spacer(minLength: 0)
                        
                            // Display
                        displayArea
                            .padding(.horizontal, 24)
                            .padding(.bottom, 32)
                        
                            // Buttons
                        buttonGrid(width: geo.size.width)
                            .padding(.horizontal, 16)
                            .padding(.bottom, geo.safeAreaInsets.bottom + 16)
                    }
                }
            }
            .toolbar(content: {
                ToolbarItem(placement: .topBarTrailing) {
                    topBar
                }
            })
            .preferredColorScheme(.dark)
            .sheet(isPresented: $showHistory) {
                HistoryView(history: viewModel.history, onClear: viewModel.clearHistory)
            }
        }
    }
    
    // MARK: - Top Bar
    private var topBar: some View {
            Button {
                showHistory = true
            } label: {
                ZStack {
                    Image(systemName: "clock.fill")
                    
                    if !viewModel.history.isEmpty {
                        Circle()
                            .fill(Color("AccentOrange"))
                            .frame(width: 10, height: 10)
                            .offset(x: 10, y: -10)
                    }
                }
        }
    }
    
    // MARK: - Display Area
    private var displayArea: some View {
        VStack(alignment: .trailing, spacing: 4) {
            // Expression
            Text(viewModel.expression.isEmpty ? " " : viewModel.expression)
                .font(.system(size: 20, weight: .regular, design: .rounded))
                .foregroundColor(.white.opacity(0.4))
                .lineLimit(1)
                .minimumScaleFactor(0.6)
                .frame(maxWidth: .infinity, alignment: .trailing)
                .contentTransition(.numericText())
                .contentToolbar(for: .tabViewSidebar) {
                    topBar
                }
            // Main display
            Text(viewModel.display)
                .font(.system(size: viewModel.displayFontSize, weight: .light, design: .monospaced))
                .foregroundColor(.white)
                .lineLimit(1)
                .minimumScaleFactor(0.4)
                .frame(maxWidth: .infinity, alignment: .trailing)
                .contentTransition(.numericText())
        }
    }
    
    // MARK: - Button Grid
    private func buttonGrid(width: CGFloat) -> some View {
        let spacing: CGFloat = 4
        let cols: CGFloat = 4
        let btnSize = (width - 32 - spacing * (cols - 1)) / cols
        
        return VStack(spacing: spacing) {
            ForEach(buttonRows, id: \.self) { row in
                HStack(spacing: spacing) {
                    ForEach(row, id: \.self) { button in
                        let w = button == .zero ? btnSize * 2 + spacing : btnSize
                        CalcButtonView(
                            button: button,
                            isActive: viewModel.activeOperation?.symbol == button.rawValue ||
                                      (button == .add      && viewModel.activeOperation == .add) ||
                                      (button == .subtract && viewModel.activeOperation == .subtract) ||
                                      (button == .multiply && viewModel.activeOperation == .multiply) ||
                                      (button == .divide   && viewModel.activeOperation == .divide)
                        ) {
                            withAnimation(.spring(response: 0.2, dampingFraction: 0.7)) {
                                viewModel.tap(button)
                            }
                        }
                        .frame(width: w, height: btnSize)
                    }
                }
            }
        }
    }
}

#Preview {
    CalculatorView()
}
