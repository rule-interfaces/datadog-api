public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentNotificationRuleCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var conditions: [Datadog.IncidentNotificationRuleConditionsItems]
        public var handles: [String]
        public var trigger: String
        public var enabled: Bool?
        public var renotifyOn: [String]?
        public var visibility: Datadog.IncidentNotificationRuleCreateAttributes.Visibility?

        public init(
            conditions: [Datadog.IncidentNotificationRuleConditionsItems],
            handles: [String],
            trigger: String,
            enabled: Bool? = nil,
            renotifyOn: [String]? = nil,
            visibility: Datadog.IncidentNotificationRuleCreateAttributes.Visibility? = nil
        ) {
            self.conditions = conditions
            self.handles = handles
            self.trigger = trigger
            self.enabled = enabled
            self.renotifyOn = renotifyOn
            self.visibility = visibility
        }
    }
}

extension Datadog.IncidentNotificationRuleCreateAttributes.Visibility {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "organization": .organization
            case "private": .`private`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .organization: "organization"
        case .`private`: "private"
        case .other(let value): value
        }
    }
}

extension Datadog.IncidentNotificationRuleCreateAttributes {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case organization
        case `private`
        case other(String)
    }
}
