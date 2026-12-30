public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArbitraryRuleStatusResponseArray: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.ArbitraryRuleStatusResponseData]

        public init(data: [Datadog.ArbitraryRuleStatusResponseData]) {
            self.data = data
        }
    }
}
