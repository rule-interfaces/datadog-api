public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SeverityOverrideSet: Hashable, Sendable, JSON.Coded {
        public let action: Datadog.SeverityOverrideSet.Action
        public var value: Datadog.SeverityOverrideSet.Value
        public var description: String?

        public init(value: Datadog.SeverityOverrideSet.Value, description: String? = nil) {
            self.value = value
            self.description = description
            self.action = .set
        }

        private init(action: Datadog.SeverityOverrideSet.Action, value: Datadog.SeverityOverrideSet.Value, description: String?) {
            self.action = action
            self.value = value
            self.description = description
        }
    }
}

extension Datadog.SeverityOverrideSet.Action {
    public var description: String { rawValue }
}

extension Datadog.SeverityOverrideSet.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "critical": .critical
            case "high": .high
            case "medium": .medium
            case "low": .low
            case "info": .info
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .critical: "critical"
        case .high: "high"
        case .medium: "medium"
        case .low: "low"
        case .info: "info"
        case .other(let value): value
        }
    }
}

extension Datadog.SeverityOverrideSet {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case set
    }
}

extension Datadog.SeverityOverrideSet {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case critical
        case high
        case medium
        case low
        case info
        case other(String)
    }
}
