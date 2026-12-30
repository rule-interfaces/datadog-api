public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_21
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaintenanceArray: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.MaintenanceData]
        public var included: [Datadog.DegradationIncluded]?
        public var meta: Datadog.PaginationMeta?

        public init(data: [Datadog.MaintenanceData], included: [Datadog.DegradationIncluded]? = nil, meta: Datadog.PaginationMeta? = nil) {
            self.data = data
            self.included = included
            self.meta = meta
        }
    }
}
