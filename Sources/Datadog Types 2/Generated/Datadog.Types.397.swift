public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompletionCondition: Hashable, Sendable, JSON.Coded {
        public var operand1: JSON
        public var `operator`: Datadog.CompletionCondition.Operator
        public var operand2: JSON?

        public init(operand1: JSON, operator: Datadog.CompletionCondition.Operator, operand2: JSON? = nil) {
            self.operand1 = operand1
            self.`operator` = `operator`
            self.operand2 = operand2
        }
    }
}

extension Datadog.CompletionCondition.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OPERATOR_EQUAL": .operatorEqual
            case "OPERATOR_NOT_EQUAL": .operatorNotEqual
            case "OPERATOR_GREATER_THAN": .operatorGreaterThan
            case "OPERATOR_LESS_THAN": .operatorLessThan
            case "OPERATOR_GREATER_THAN_OR_EQUAL_TO": .operatorGreaterThanOrEqualTo
            case "OPERATOR_LESS_THAN_OR_EQUAL_TO": .operatorLessThanOrEqualTo
            case "OPERATOR_CONTAINS": .operatorContains
            case "OPERATOR_DOES_NOT_CONTAIN": .operatorDoesNotContain
            case "OPERATOR_IS_NULL": .operatorIsNull
            case "OPERATOR_IS_NOT_NULL": .operatorIsNotNull
            case "OPERATOR_IS_EMPTY": .operatorIsEmpty
            case "OPERATOR_IS_NOT_EMPTY": .operatorIsNotEmpty
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .operatorEqual: "OPERATOR_EQUAL"
        case .operatorNotEqual: "OPERATOR_NOT_EQUAL"
        case .operatorGreaterThan: "OPERATOR_GREATER_THAN"
        case .operatorLessThan: "OPERATOR_LESS_THAN"
        case .operatorGreaterThanOrEqualTo: "OPERATOR_GREATER_THAN_OR_EQUAL_TO"
        case .operatorLessThanOrEqualTo: "OPERATOR_LESS_THAN_OR_EQUAL_TO"
        case .operatorContains: "OPERATOR_CONTAINS"
        case .operatorDoesNotContain: "OPERATOR_DOES_NOT_CONTAIN"
        case .operatorIsNull: "OPERATOR_IS_NULL"
        case .operatorIsNotNull: "OPERATOR_IS_NOT_NULL"
        case .operatorIsEmpty: "OPERATOR_IS_EMPTY"
        case .operatorIsNotEmpty: "OPERATOR_IS_NOT_EMPTY"
        case .other(let value): value
        }
    }
}

extension Datadog.CompletionCondition {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case operatorEqual
        case operatorNotEqual
        case operatorGreaterThan
        case operatorLessThan
        case operatorGreaterThanOrEqualTo
        case operatorLessThanOrEqualTo
        case operatorContains
        case operatorDoesNotContain
        case operatorIsNull
        case operatorIsNotNull
        case operatorIsEmpty
        case operatorIsNotEmpty
        case other(String)
    }
}
