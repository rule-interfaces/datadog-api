public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringPaginatedSuppressionsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.SecurityMonitoringSuppression]?
        public var meta: Datadog.SecurityMonitoringSuppressionsMeta?

        public init(data: [Datadog.SecurityMonitoringSuppression]? = nil, meta: Datadog.SecurityMonitoringSuppressionsMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
