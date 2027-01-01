import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReadinessGate: Hashable, Sendable, JSON.Coded {
        @Named("thresholdType")
        public var thresholdType: Datadog.ReadinessGate.ThresholdType

        public init(thresholdType: Datadog.ReadinessGate.ThresholdType) {
            self.thresholdType = thresholdType
        }
    }
}

extension Datadog.ReadinessGate.ThresholdType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ANY": .any
            case "ALL": .all
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .any: "ANY"
        case .all: "ALL"
        case .other(let value): value
        }
    }
}

extension Datadog.ReadinessGate {
    public enum ThresholdType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case any
        case all
        case other(String)
    }
}
