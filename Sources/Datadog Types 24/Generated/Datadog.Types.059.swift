public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_21
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.IncidentResponseData]
        public var included: [Datadog.IncidentResponseIncludedItem]?
        public var meta: Datadog.IncidentResponseMeta?

        public init(data: [Datadog.IncidentResponseData], included: [Datadog.IncidentResponseIncludedItem]? = nil, meta: Datadog.IncidentResponseMeta? = nil) {
            self.data = data
            self.included = included
            self.meta = meta
        }
    }
}
