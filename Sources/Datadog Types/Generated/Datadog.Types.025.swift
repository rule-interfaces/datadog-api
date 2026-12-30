public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentSearchResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IncidentSearchResponseData
        public var included: [Datadog.IncidentResponseIncludedItem]?
        public var meta: Datadog.IncidentSearchResponseMeta?

        public init(data: Datadog.IncidentSearchResponseData, included: [Datadog.IncidentResponseIncludedItem]? = nil, meta: Datadog.IncidentSearchResponseMeta? = nil) {
            self.data = data
            self.included = included
            self.meta = meta
        }
    }
}
