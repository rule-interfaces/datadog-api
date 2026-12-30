public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringSuppressionsMeta: Hashable, Sendable, JSON.Coded {
        public var page: Datadog.SecurityMonitoringSuppressionsPageMeta?

        public init(page: Datadog.SecurityMonitoringSuppressionsPageMeta? = nil) {
            self.page = page
        }
    }
}
