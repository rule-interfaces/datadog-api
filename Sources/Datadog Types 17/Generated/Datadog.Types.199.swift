public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_12
public import Datadog_Types_13
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentTypeRelationships: Hashable, Sendable, JSON.Coded {
        public var createdByUser: Datadog.RelationshipToUser?
        public var googleMeetConfiguration: Datadog.GoogleMeetConfigurationReference?
        public var lastModifiedByUser: Datadog.RelationshipToUser?
        public var microsoftTeamsConfiguration: Datadog.MicrosoftTeamsConfigurationReference?
        public var zoomConfiguration: Datadog.ZoomConfigurationReference?
        @Rest
        public var additional: [String: JSON]

        public init(
            createdByUser: Datadog.RelationshipToUser? = nil,
            googleMeetConfiguration: Datadog.GoogleMeetConfigurationReference? = nil,
            lastModifiedByUser: Datadog.RelationshipToUser? = nil,
            microsoftTeamsConfiguration: Datadog.MicrosoftTeamsConfigurationReference? = nil,
            zoomConfiguration: Datadog.ZoomConfigurationReference? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.createdByUser = createdByUser
            self.googleMeetConfiguration = googleMeetConfiguration
            self.lastModifiedByUser = lastModifiedByUser
            self.microsoftTeamsConfiguration = microsoftTeamsConfiguration
            self.zoomConfiguration = zoomConfiguration
            self.additional = additional
        }
    }
}
