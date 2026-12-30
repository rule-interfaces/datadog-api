public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnCallNotificationRuleAttributes: Hashable, Sendable, JSON.Coded {
        public var category: Datadog.OnCallNotificationRuleAttributes.Category?
        public var channelSettings: Datadog.OnCallPhoneNotificationRuleSettings?
        public var delayMinutes: Int64?

        public init(category: Datadog.OnCallNotificationRuleAttributes.Category? = nil, channelSettings: Datadog.OnCallPhoneNotificationRuleSettings? = nil, delayMinutes: Int64? = nil) {
            self.category = category
            self.channelSettings = channelSettings
            self.delayMinutes = delayMinutes
        }
    }
}

extension Datadog.OnCallNotificationRuleAttributes.Category {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "high_urgency": .highUrgency
            case "low_urgency": .lowUrgency
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .highUrgency: "high_urgency"
        case .lowUrgency: "low_urgency"
        case .other(let value): value
        }
    }
}

extension Datadog.OnCallNotificationRuleAttributes {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case highUrgency
        case lowUrgency
        case other(String)
    }
}
