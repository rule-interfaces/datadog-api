public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SeverityModifierRuleSetAction: Hashable, Sendable, JSON.Coded {
        public var severity: Datadog.SeverityModifierRuleSetAction.Severity
        public let type: Datadog.SeverityModifierRuleSetAction.TypeValue
        public var description: String?

        public init(severity: Datadog.SeverityModifierRuleSetAction.Severity, description: String? = nil) {
            self.severity = severity
            self.description = description
            self.type = .set
        }

        private init(severity: Datadog.SeverityModifierRuleSetAction.Severity, type: Datadog.SeverityModifierRuleSetAction.TypeValue, description: String?) {
            self.severity = severity
            self.type = type
            self.description = description
        }
    }
}

extension Datadog.SeverityModifierRuleSetAction.Severity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "info_none": .infoNone
            case "low": .low
            case "medium": .medium
            case "high": .high
            case "critical": .critical
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .infoNone: "info_none"
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .critical: "critical"
        case .other(let value): value
        }
    }
}

extension Datadog.SeverityModifierRuleSetAction.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SeverityModifierRuleSetAction {
    public enum Severity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case infoNone
        case low
        case medium
        case high
        case critical
        case other(String)
    }
}

extension Datadog.SeverityModifierRuleSetAction {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case set
    }
}
