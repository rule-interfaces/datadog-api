public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InboxRuleResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.InboxRuleDataResponse

        public init(data: Datadog.InboxRuleDataResponse) {
            self.data = data
        }
    }
}
