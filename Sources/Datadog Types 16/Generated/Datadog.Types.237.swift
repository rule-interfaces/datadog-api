public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttachmentDataRelationships: Hashable, Sendable, JSON.Coded {
        public var incident: Datadog.RelationshipToIncident?
        public var lastModifiedByUser: Datadog.RelationshipToUser?

        public init(incident: Datadog.RelationshipToIncident? = nil, lastModifiedByUser: Datadog.RelationshipToUser? = nil) {
            self.incident = incident
            self.lastModifiedByUser = lastModifiedByUser
        }
    }
}
