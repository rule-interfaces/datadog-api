public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateRuleResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CreateRuleResponseData?

        public init(data: Datadog.CreateRuleResponseData? = nil) {
            self.data = data
        }
    }
}
