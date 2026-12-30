public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsNetworkAssertionMultiNetworkHop: Hashable, Sendable, JSON.Coded {
        public var `operator`: Datadog.SyntheticsNetworkAssertionMultiNetworkHop.Operator
        public var property: Datadog.SyntheticsNetworkAssertionMultiNetworkHop.Property
        public var target: Double
        public let type: Datadog.SyntheticsNetworkAssertionMultiNetworkHop.TypeValue

        public init(operator: Datadog.SyntheticsNetworkAssertionMultiNetworkHop.Operator, property: Datadog.SyntheticsNetworkAssertionMultiNetworkHop.Property, target: Double) {
            self.`operator` = `operator`
            self.property = property
            self.target = target
            self.type = .multiNetworkHop
        }

        private init(
            operator: Datadog.SyntheticsNetworkAssertionMultiNetworkHop.Operator,
            property: Datadog.SyntheticsNetworkAssertionMultiNetworkHop.Property,
            target: Double,
            type: Datadog.SyntheticsNetworkAssertionMultiNetworkHop.TypeValue
        ) {
            self.`operator` = `operator`
            self.property = property
            self.target = target
            self.type = type
        }
    }
}

extension Datadog.SyntheticsNetworkAssertionMultiNetworkHop.Operator {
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

extension Datadog.SyntheticsNetworkAssertionMultiNetworkHop.Property {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "avg": .avg
            case "max": .max
            case "min": .min
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .avg: "avg"
        case .max: "max"
        case .min: "min"
        case .other(let value): value
        }
    }
}

extension Datadog.SyntheticsNetworkAssertionMultiNetworkHop.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SyntheticsNetworkAssertionMultiNetworkHop {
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

extension Datadog.SyntheticsNetworkAssertionMultiNetworkHop {
    public enum Property: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case avg
        case max
        case min
        case other(String)
    }
}

extension Datadog.SyntheticsNetworkAssertionMultiNetworkHop {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case multiNetworkHop
    }
}
