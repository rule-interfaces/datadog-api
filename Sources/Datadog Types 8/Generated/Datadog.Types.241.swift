public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsNetworkAssertionPacketLossPercentage: Hashable, Sendable, JSON.Coded {
        public var `operator`: Datadog.SyntheticsNetworkAssertionPacketLossPercentage.Operator
        public var target: Double
        public let type: Datadog.SyntheticsNetworkAssertionPacketLossPercentage.TypeValue

        public init(operator: Datadog.SyntheticsNetworkAssertionPacketLossPercentage.Operator, target: Double) {
            self.`operator` = `operator`
            self.target = target
            self.type = .packetLossPercentage
        }

        private init(operator: Datadog.SyntheticsNetworkAssertionPacketLossPercentage.Operator, target: Double, type: Datadog.SyntheticsNetworkAssertionPacketLossPercentage.TypeValue) {
            self.`operator` = `operator`
            self.target = target
            self.type = type
        }
    }
}

extension Datadog.SyntheticsNetworkAssertionPacketLossPercentage.Operator {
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

extension Datadog.SyntheticsNetworkAssertionPacketLossPercentage.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SyntheticsNetworkAssertionPacketLossPercentage {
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

extension Datadog.SyntheticsNetworkAssertionPacketLossPercentage {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case packetLossPercentage
    }
}
