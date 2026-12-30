public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentSearchResponseFacetsData: Hashable, Sendable, JSON.Coded {
        public var commander: [Datadog.IncidentSearchResponseUserFacetData]?
        public var createdBy: [Datadog.IncidentSearchResponseUserFacetData]?
        public var fields: [Datadog.IncidentSearchResponsePropertyFieldFacetData]?
        public var impact: [Datadog.IncidentSearchResponseFieldFacetData]?
        public var lastModifiedBy: [Datadog.IncidentSearchResponseUserFacetData]?
        public var postmortem: [Datadog.IncidentSearchResponseFieldFacetData]?
        public var responder: [Datadog.IncidentSearchResponseUserFacetData]?
        public var severity: [Datadog.IncidentSearchResponseFieldFacetData]?
        public var state: [Datadog.IncidentSearchResponseFieldFacetData]?
        public var timeToRepair: [Datadog.IncidentSearchResponseNumericFacetData]?
        public var timeToResolve: [Datadog.IncidentSearchResponseNumericFacetData]?

        public init(
            commander: [Datadog.IncidentSearchResponseUserFacetData]? = nil,
            createdBy: [Datadog.IncidentSearchResponseUserFacetData]? = nil,
            fields: [Datadog.IncidentSearchResponsePropertyFieldFacetData]? = nil,
            impact: [Datadog.IncidentSearchResponseFieldFacetData]? = nil,
            lastModifiedBy: [Datadog.IncidentSearchResponseUserFacetData]? = nil,
            postmortem: [Datadog.IncidentSearchResponseFieldFacetData]? = nil,
            responder: [Datadog.IncidentSearchResponseUserFacetData]? = nil,
            severity: [Datadog.IncidentSearchResponseFieldFacetData]? = nil,
            state: [Datadog.IncidentSearchResponseFieldFacetData]? = nil,
            timeToRepair: [Datadog.IncidentSearchResponseNumericFacetData]? = nil,
            timeToResolve: [Datadog.IncidentSearchResponseNumericFacetData]? = nil
        ) {
            self.commander = commander
            self.createdBy = createdBy
            self.fields = fields
            self.impact = impact
            self.lastModifiedBy = lastModifiedBy
            self.postmortem = postmortem
            self.responder = responder
            self.severity = severity
            self.state = state
            self.timeToRepair = timeToRepair
            self.timeToResolve = timeToResolve
        }
    }
}
