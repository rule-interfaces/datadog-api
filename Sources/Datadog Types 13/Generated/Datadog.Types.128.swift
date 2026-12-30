public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostmortemTemplateIncidentTypeRelationship: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.PostmortemTemplateIncidentTypeRelationshipData

        public init(data: Datadog.PostmortemTemplateIncidentTypeRelationshipData) {
            self.data = data
        }
    }
}
