public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsNetworkAssertionJitter: Hashable, Sendable, JSON.Coded {
        public var `operator`: Datadog.SyntheticsNetworkAssertionJitter.Operator
        public var target: Double
        public let type: Datadog.SyntheticsNetworkAssertionJitter.TypeValue

        public init(operator: Datadog.SyntheticsNetworkAssertionJitter.Operator, target: Double) {
            self.`operator` = `operator`
            self.target = target
            self.type = .jitter
        }

        private init(operator: Datadog.SyntheticsNetworkAssertionJitter.Operator, target: Double, type: Datadog.SyntheticsNetworkAssertionJitter.TypeValue) {
            self.`operator` = `operator`
            self.target = target
            self.type = type
        }
    }
}

extension Datadog.SyntheticsNetworkAssertionJitter.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "is": .`is`
            case "isNot": .isNot
            case "lessThan": .lessThan
            case "lessThanOrEqual": .lessThanOrEqual
            case "moreThan": .moreThan
            case "moreThanOrEqual": .moreThanOrEqual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`is`: "is"
        case .isNot: "isNot"
        case .lessThan: "lessThan"
        case .lessThanOrEqual: "lessThanOrEqual"
        case .moreThan: "moreThan"
        case .moreThanOrEqual: "moreThanOrEqual"
        case .other(let value): value
        }
    }
}

extension Datadog.SyntheticsNetworkAssertionJitter.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SyntheticsNetworkAssertionJitter {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case isNot
        case lessThan
        case lessThanOrEqual
        case moreThan
        case moreThanOrEqual
        case other(String)
    }
}

extension Datadog.SyntheticsNetworkAssertionJitter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case jitter
    }
}
