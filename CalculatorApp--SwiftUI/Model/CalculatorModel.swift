import Foundation

// MARK: - Calculator Button
enum CalcButton: String, CaseIterable {
    case zero = "0", one = "1", two = "2", three = "3", four = "4"
    case five = "5", six = "6", seven = "7", eight = "8", nine = "9"
    case decimal = "."
    case add = "+", subtract = "−", multiply = "×", divide = "÷"
    case equals = "="
    case clear = "AC"
    case plusMinus = "+/−"
    case percent = "%"
    
    var buttonType: ButtonType {
        switch self {
        case .add, .subtract, .multiply, .divide:
            return .operator_
        case .equals:
            return .equals
        case .clear, .plusMinus, .percent:
            return .utility
        default:
            return .number
        }
    }
    
    enum ButtonType {
        case number, `operator_`, equals, utility
    }
}

// MARK: - Calculator Operation
enum Operation {
    case add, subtract, multiply, divide
    
    func apply(_ lhs: Decimal, _ rhs: Decimal) -> Decimal {
        switch self {
        case .add:      return lhs + rhs
        case .subtract: return lhs - rhs
        case .multiply: return lhs * rhs
        case .divide:   return rhs == 0 ? 0 : lhs / rhs
        }
    }
    
    var symbol: String {
        switch self {
        case .add:      return "+"
        case .subtract: return "−"
        case .multiply: return "×"
        case .divide:   return "÷"
        }
    }
}

// MARK: - Calculator State
struct CalculatorState {
    var display: String = "0"
    var expression: String = ""
    var currentValue: Decimal = 0
    var previousValue: Decimal? = nil
    var pendingOperation: Operation? = nil
    var isNewEntry: Bool = true
    var hasDecimal: Bool = false
    var justCalculated: Bool = false
    var activeOperation: Operation? = nil
    var history: [HistoryEntry] = []
}

struct HistoryEntry: Identifiable {
    let id = UUID()
    let expression: String
    let result: String
    let date: Date = .now
}
