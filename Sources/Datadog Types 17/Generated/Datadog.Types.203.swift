public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentImportResponseRelationships: Hashable, Sendable, JSON.Coded {
        public var attachments: Datadog.RelationshipToIncidentAttachment?
        public var commanderUser: Datadog.NullableRelationshipToUser?
        public var createdByUser: Datadog.RelationshipToUser?
        public var declaredByUser: Datadog.RelationshipToUser?
        public var impacts: Datadog.RelationshipToIncidentImpacts?
        public var incidentType: Datadog.RelationshipToIncidentType?
        public var integrations: Datadog.RelationshipToIncidentIntegrationMetadatas?
        public var lastModifiedByUser: Datadog.RelationshipToUser?
        public var responders: Datadog.RelationshipToIncidentResponders?
        public var userDefinedFields: Datadog.RelationshipToIncidentUserDefinedFields?

        public init(
            attachments: Datadog.RelationshipToIncidentAttachment? = nil,
            commanderUser: Datadog.NullableRelationshipToUser? = nil,
            createdByUser: Datadog.RelationshipToUser? = nil,
            declaredByUser: Datadog.RelationshipToUser? = nil,
            impacts: Datadog.RelationshipToIncidentImpacts? = nil,
            incidentType: Datadog.RelationshipToIncidentType? = nil,
            integrations: Datadog.RelationshipToIncidentIntegrationMetadatas? = nil,
            lastModifiedByUser: Datadog.RelationshipToUser? = nil,
            responders: Datadog.RelationshipToIncidentResponders? = nil,
            userDefinedFields: Datadog.RelationshipToIncidentUserDefinedFields? = nil
        ) {
            self.attachments = attachments
            self.commanderUser = commanderUser
            self.createdByUser = createdByUser
            self.declaredByUser = declaredByUser
            self.impacts = impacts
            self.incidentType = incidentType
            self.integrations = integrations
            self.lastModifiedByUser = lastModifiedByUser
            self.responders = responders
            self.userDefinedFields = userDefinedFields
        }
    }
}
