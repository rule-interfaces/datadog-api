public import Datadog_Types_1
public import Datadog_Types_21
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentStatusesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.IncidentStatusDataResponse]
        public var included: [Datadog.IncidentStatusIncludedItem]?

        public init(data: [Datadog.IncidentStatusDataResponse], included: [Datadog.IncidentStatusIncludedItem]? = nil) {
            self.data = data
            self.included = included
        }
    }
}
