public import Datadog_Types_1
public import Datadog_Types_17
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentSearchResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var facets: Datadog.IncidentSearchResponseFacetsData
        public var incidents: [Datadog.IncidentSearchResponseIncidentsData]
        public var total: Int32

        public init(facets: Datadog.IncidentSearchResponseFacetsData, incidents: [Datadog.IncidentSearchResponseIncidentsData], total: Int32) {
            self.facets = facets
            self.incidents = incidents
            self.total = total
        }
    }
}
