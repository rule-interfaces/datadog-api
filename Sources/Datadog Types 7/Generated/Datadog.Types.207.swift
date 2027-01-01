public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SeverityModifierRuleShiftAction: Hashable, Sendable, JSON.Coded {
        public var severityDelta: Datadog.SeverityModifierRuleShiftAction.SeverityDelta
        public let type: Datadog.SeverityModifierRuleShiftAction.TypeValue
        public var description: String?

        public init(severityDelta: Datadog.SeverityModifierRuleShiftAction.SeverityDelta, description: String? = nil) {
            self.severityDelta = severityDelta
            self.description = description
            self.type = .shift
        }

        private init(severityDelta: Datadog.SeverityModifierRuleShiftAction.SeverityDelta, type: Datadog.SeverityModifierRuleShiftAction.TypeValue, description: String?) {
            self.severityDelta = severityDelta
            self.type = type
            self.description = description
        }
    }
}

extension Datadog.SeverityModifierRuleShiftAction.SeverityDelta {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "up_one": .upOne
            case "down_one": .downOne
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .upOne: "up_one"
        case .downOne: "down_one"
        case .other(let value): value
        }
    }
}

extension Datadog.SeverityModifierRuleShiftAction.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SeverityModifierRuleShiftAction {
    public enum SeverityDelta: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case upOne
        case downOne
        case other(String)
    }
}

extension Datadog.SeverityModifierRuleShiftAction {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case shift
    }
}
