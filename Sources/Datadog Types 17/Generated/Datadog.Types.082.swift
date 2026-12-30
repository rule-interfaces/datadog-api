public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HourlyUsageAttributionResponse: Hashable, Sendable, JSON.Coded {
        public var metadata: Datadog.HourlyUsageAttributionMetadata?
        public var usage: [Datadog.HourlyUsageAttributionBody]?

        public init(metadata: Datadog.HourlyUsageAttributionMetadata? = nil, usage: [Datadog.HourlyUsageAttributionBody]? = nil) {
            self.metadata = metadata
            self.usage = usage
        }
    }
}
