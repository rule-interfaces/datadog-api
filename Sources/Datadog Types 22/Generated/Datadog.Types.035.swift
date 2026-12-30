public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SingleAggregatedDnsResponseArray: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.SingleAggregatedDnsResponseData]?

        public init(data: [Datadog.SingleAggregatedDnsResponseData]? = nil) {
            self.data = data
        }
    }
}
