public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorNotificationRuleDynamicRecipients: Hashable, Sendable, JSON.Coded {
        public var fallbackRecipients: [String]
        public var type: Datadog.MonitorNotificationRuleDynamicRecipients.TypeValue
        public var channelTypes: [Datadog.MonitorNotificationRuleDynamicRecipients.ChannelTypes]?

        public init(
            fallbackRecipients: [String],
            type: Datadog.MonitorNotificationRuleDynamicRecipients.TypeValue,
            channelTypes: [Datadog.MonitorNotificationRuleDynamicRecipients.ChannelTypes]? = nil
        ) {
            self.fallbackRecipients = fallbackRecipients
            self.type = type
            self.channelTypes = channelTypes
        }
    }
}

extension Datadog.MonitorNotificationRuleDynamicRecipients.ChannelTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "slack": .slack
            case "email": .email
            case "microsoft-teams": .microsoftTeams
            case "pagerduty": .pagerduty
            case "servicenow": .servicenow
            case "oncall": .oncall
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .slack: "slack"
        case .email: "email"
        case .microsoftTeams: "microsoft-teams"
        case .pagerduty: "pagerduty"
        case .servicenow: "servicenow"
        case .oncall: "oncall"
        case .other(let value): value
        }
    }
}

extension Datadog.MonitorNotificationRuleDynamicRecipients.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "team": .team
            case "service": .service
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .team: "team"
        case .service: "service"
        case .other(let value): value
        }
    }
}

extension Datadog.MonitorNotificationRuleDynamicRecipients {
    public enum ChannelTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case slack
        case email
        case microsoftTeams
        case pagerduty
        case servicenow
        case oncall
        case other(String)
    }
}

extension Datadog.MonitorNotificationRuleDynamicRecipients {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case team
        case service
        case other(String)
    }
}
