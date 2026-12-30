import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntityResponseDataRelationships: Hashable, Sendable, JSON.Coded {
        public var incidents: Datadog.EntityResponseDataRelationshipsIncidents?
        public var oncalls: Datadog.EntityResponseDataRelationshipsOncalls?
        @Named("rawSchema")
        public var rawSchema: Datadog.EntityResponseDataRelationshipsRawSchema?
        @Named("relatedEntities")
        public var relatedEntities: Datadog.EntityResponseDataRelationshipsRelatedEntities?
        public var schema: Datadog.EntityResponseDataRelationshipsSchema?

        public init(
            incidents: Datadog.EntityResponseDataRelationshipsIncidents? = nil,
            oncalls: Datadog.EntityResponseDataRelationshipsOncalls? = nil,
            rawSchema: Datadog.EntityResponseDataRelationshipsRawSchema? = nil,
            relatedEntities: Datadog.EntityResponseDataRelationshipsRelatedEntities? = nil,
            schema: Datadog.EntityResponseDataRelationshipsSchema? = nil
        ) {
            self.incidents = incidents
            self.oncalls = oncalls
            self.rawSchema = rawSchema
            self.relatedEntities = relatedEntities
            self.schema = schema
        }
    }
}
