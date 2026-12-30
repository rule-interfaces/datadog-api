public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiCustomRuleResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AiCustomRuleResponseData

        public init(data: Datadog.AiCustomRuleResponseData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomRuleRevisionsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.CustomRuleRevision]?

        public init(data: [Datadog.CustomRuleRevision]? = nil) {
            self.data = data
        }
    }
}
