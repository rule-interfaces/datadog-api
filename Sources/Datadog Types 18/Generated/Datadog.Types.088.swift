public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonthlyUsageAttributionResponse: Hashable, Sendable, JSON.Coded {
        public var metadata: Datadog.MonthlyUsageAttributionMetadata?
        public var usage: [Datadog.MonthlyUsageAttributionBody]?

        public init(metadata: Datadog.MonthlyUsageAttributionMetadata? = nil, usage: [Datadog.MonthlyUsageAttributionBody]? = nil) {
            self.metadata = metadata
            self.usage = usage
        }
    }
}
