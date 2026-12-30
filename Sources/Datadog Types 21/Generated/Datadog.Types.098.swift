public import Datadog_Types_1
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotificationRulesListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.NotificationRule]?

        public init(data: [Datadog.NotificationRule]? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotificationRuleResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.NotificationRule?

        public init(data: Datadog.NotificationRule? = nil) {
            self.data = data
        }
    }
}
