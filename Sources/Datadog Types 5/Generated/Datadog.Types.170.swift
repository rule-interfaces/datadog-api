public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorNotificationRuleFilterTags: Hashable, Sendable, JSON.Coded {
        public var tags: [String]

        public init(tags: [String]) {
            self.tags = tags
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorNotificationRuleFilterScope: Hashable, Sendable, JSON.Coded {
        public var scope: String

        public init(scope: String) {
            self.scope = scope
        }
    }
}
