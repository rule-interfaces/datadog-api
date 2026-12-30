import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntityRelationships: Hashable, Sendable, JSON.Coded {
        public var incidents: Datadog.EntityToIncidents?
        public var oncall: Datadog.EntityToOncalls?
        @Named("rawSchema")
        public var rawSchema: Datadog.EntityToRawSchema?
        @Named("relatedEntities")
        public var relatedEntities: Datadog.EntityToRelatedEntities?
        public var schema: Datadog.EntityToSchema?

        public init(
            incidents: Datadog.EntityToIncidents? = nil,
            oncall: Datadog.EntityToOncalls? = nil,
            rawSchema: Datadog.EntityToRawSchema? = nil,
            relatedEntities: Datadog.EntityToRelatedEntities? = nil,
            schema: Datadog.EntityToSchema? = nil
        ) {
            self.incidents = incidents
            self.oncall = oncall
            self.rawSchema = rawSchema
            self.relatedEntities = relatedEntities
            self.schema = schema
        }
    }
}
