public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostmortemTemplateResponseRelationships: Hashable, Sendable, JSON.Coded {
        public var incidentType: Datadog.PostmortemTemplateIncidentTypeRelationship?
        public var lastModifiedByUser: Datadog.PostmortemTemplateUserRelationship?

        public init(incidentType: Datadog.PostmortemTemplateIncidentTypeRelationship? = nil, lastModifiedByUser: Datadog.PostmortemTemplateUserRelationship? = nil) {
            self.incidentType = incidentType
            self.lastModifiedByUser = lastModifiedByUser
        }
    }
}
