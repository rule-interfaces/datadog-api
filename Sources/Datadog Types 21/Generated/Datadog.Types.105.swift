public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HourlyUsageResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.HourlyUsage]?
        public var meta: Datadog.HourlyUsageMetadata?

        public init(data: [Datadog.HourlyUsage]? = nil, meta: Datadog.HourlyUsageMetadata? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
