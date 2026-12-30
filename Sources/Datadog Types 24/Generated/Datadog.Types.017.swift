public import Datadog_Types_1
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArbitraryRuleResponseArray: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.ArbitraryRuleResponseData]
        public var meta: Datadog.ArbitraryRuleResponseArrayMeta?

        public init(data: [Datadog.ArbitraryRuleResponseData], meta: Datadog.ArbitraryRuleResponseArrayMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
