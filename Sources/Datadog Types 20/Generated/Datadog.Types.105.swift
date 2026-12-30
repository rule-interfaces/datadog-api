public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DefaultInboxRulesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.DefaultInboxRuleDataResponse]

        public init(data: [Datadog.DefaultInboxRuleDataResponse]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DefaultInboxRuleResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.DefaultInboxRuleDataResponse

        public init(data: Datadog.DefaultInboxRuleDataResponse) {
            self.data = data
        }
    }
}
