public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamNotificationRuleAttributesServiceNow: Hashable, Sendable, JSON.Coded {
        public var templates: [String]?

        public init(templates: [String]? = nil) {
            self.templates = templates
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamNotificationRuleAttributesSlack: Hashable, Sendable, JSON.Coded {
        public var channel: String?
        public var workspace: String?

        public init(channel: String? = nil, workspace: String? = nil) {
            self.channel = channel
            self.workspace = workspace
        }
    }
}
