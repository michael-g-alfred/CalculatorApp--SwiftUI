import Foundation
import Observation

@Observable
final class CalculatorViewModel {
    
    // MARK: - State
    private(set) var state = CalculatorState()
    
    // MARK: - Computed
    var display: String { state.display }
    var expression: String { state.expression }
    var history: [HistoryEntry] { state.history }
    var activeOperation: Operation? { state.activeOperation }
    
    var displayFontSize: Double {
        let count = state.display.count
        if count <= 6  { return 80 }
        if count <= 9  { return 60 }
        if count <= 12 { return 46 }
        return 36
    }
    
    // MARK: - Input Handling
    func tap(_ button: CalcButton) {
        switch button {
        case .clear:    clear()
        case .plusMinus: toggleSign()
        case .percent:  applyPercent()
        case .add:      setOperation(.add)
        case .subtract: setOperation(.subtract)
        case .multiply: setOperation(.multiply)
        case .divide:   setOperation(.divide)
        case .equals:   calculate()
        case .decimal:  addDecimal()
        default:        appendDigit(button.rawValue)
        }
    }
    
    // MARK: - Private Logic
    private func appendDigit(_ digit: String) {
        if state.justCalculated {
            state = CalculatorState()
            state.justCalculated = false
        }
        if state.isNewEntry {
            state.display = digit == "0" ? "0" : digit
            state.isNewEntry = false
        } else {
            if state.display == "0" && digit != "." {
                state.display = digit
            } else if state.display.count < 12 {
                state.display += digit
            }
        }
        state.currentValue = Decimal(string: state.display) ?? 0
    }
    
    private func addDecimal() {
        if state.justCalculated {
            state = CalculatorState()
            state.display = "0."
            state.isNewEntry = false
            state.hasDecimal = true
            state.currentValue = 0
            return
        }
        if state.isNewEntry {
            state.display = "0."
            state.isNewEntry = false
            state.hasDecimal = true
            return
        }
        guard !state.hasDecimal else { return }
        state.display += "."
        state.hasDecimal = true
    }
    
    private func setOperation(_ op: Operation) {
        if state.pendingOperation != nil && !state.isNewEntry {
            let expr = state.expression
            performPendingOperation()
            state.expression = expr
        }
        state.previousValue = state.currentValue
        state.pendingOperation = op
        state.activeOperation = op
        state.isNewEntry = true
        state.hasDecimal = false
        state.justCalculated = false
        
        let lhsStr = formatDecimal(state.currentValue)
        state.expression = "\(lhsStr) \(op.symbol)"
    }
    
    private func calculate() {
        guard let op = state.pendingOperation,
              let prev = state.previousValue else { return }
        
        let rhs = state.currentValue
        let result = op.apply(prev, rhs)
        
        let lhsStr = formatDecimal(prev)
        let rhsStr = formatDecimal(rhs)
        let fullExpr = "\(lhsStr) \(op.symbol) \(rhsStr)"
        let resultStr = formatDecimal(result)
        
        state.history.insert(HistoryEntry(expression: fullExpr, result: resultStr), at: 0)
        if state.history.count > 50 { state.history = Array(state.history.prefix(50)) }
        
        state.currentValue = result
        state.display = resultStr
        state.expression = fullExpr + " ="
        state.pendingOperation = nil
        state.previousValue = nil
        state.activeOperation = nil
        state.isNewEntry = true
        state.hasDecimal = resultStr.contains(".")
        state.justCalculated = true
    }
    
    private func performPendingOperation() {
        guard let op = state.pendingOperation, let prev = state.previousValue else { return }
        let result = op.apply(prev, state.currentValue)
        state.currentValue = result
        state.display = formatDecimal(result)
        state.previousValue = result
        state.isNewEntry = true
        state.hasDecimal = false
    }
    
    private func clear() {
        state = CalculatorState()
    }
    
    private func toggleSign() {
        guard state.display != "0" else { return }
        if state.display.hasPrefix("-") {
            state.display.removeFirst()
        } else {
            state.display = "-" + state.display
        }
        state.currentValue = Decimal(string: state.display) ?? 0
    }
    
    private func applyPercent() {
        let val = state.currentValue / 100
        state.currentValue = val
        state.display = formatDecimal(val)
    }
    
    // MARK: - Formatting
    private func formatDecimal(_ value: Decimal) -> String {
        let nsDecimal = value as NSDecimalNumber
        let double = nsDecimal.doubleValue
        
        if double.isNaN || double.isInfinite { return "Error" }
        
        if value == Decimal(Int(exactly: nsDecimal) ?? 0) {
            let intVal = nsDecimal.intValue
            if abs(double) >= 1_000_000_000_000 { return formatScientific(double) }
            let formatter = NumberFormatter()
            formatter.numberStyle = .decimal
            formatter.groupingSeparator = ","
            formatter.maximumFractionDigits = 0
            return formatter.string(from: nsDecimal) ?? "\(intVal)"
        }
        
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.minimumFractionDigits = 0
        formatter.maximumFractionDigits = 8
        formatter.groupingSeparator = ""
        return formatter.string(from: nsDecimal) ?? "\(double)"
    }
    
    private func formatScientific(_ value: Double) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .scientific
        formatter.maximumFractionDigits = 3
        return formatter.string(from: NSNumber(value: value)) ?? "\(value)"
    }
    
    func clearHistory() {
        state.history.removeAll()
    }
}
