public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostmortemTemplateCreateRelationships: Hashable, Sendable, JSON.Coded {
        public var incidentType: Datadog.PostmortemTemplateIncidentTypeRelationship?

        public init(incidentType: Datadog.PostmortemTemplateIncidentTypeRelationship? = nil) {
            self.incidentType = incidentType
        }
    }
}
