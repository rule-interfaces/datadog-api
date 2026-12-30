public import Coder
public import Datadog_Types_1
public import Datadog_Types_4
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentNotificationRuleAttributes: Hashable, Sendable, JSON.Coded {
        public var conditions: [Datadog.IncidentNotificationRuleConditionsItems]
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var enabled: Bool
        public var handles: [String]
        public var modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var trigger: String
        public var visibility: Datadog.IncidentNotificationRuleAttributes.Visibility
        public var renotifyOn: [String]?

        public init(
            conditions: [Datadog.IncidentNotificationRuleConditionsItems],
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            enabled: Bool,
            handles: [String],
            modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            trigger: String,
            visibility: Datadog.IncidentNotificationRuleAttributes.Visibility,
            renotifyOn: [String]? = nil
        ) {
            self.conditions = conditions
            self.created = created
            self.enabled = enabled
            self.handles = handles
            self.modified = modified
            self.trigger = trigger
            self.visibility = visibility
            self.renotifyOn = renotifyOn
        }
    }
}

extension Datadog.IncidentNotificationRuleAttributes.Visibility {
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

extension Datadog.IncidentNotificationRuleAttributes {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case organization
        case `private`
        case other(String)
    }
}
