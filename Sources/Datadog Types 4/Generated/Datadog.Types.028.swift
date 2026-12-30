public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentGoogleChatConfigurationPatchDataAttributesRequest: Hashable, Sendable, JSON.Coded {
        public var domainId: String?
        public var spaceNameTemplate: String?
        public var spaceTargetAudienceId: String?
        public var spaceTimeZone: String?

        public init(domainId: String? = nil, spaceNameTemplate: String? = nil, spaceTargetAudienceId: String? = nil, spaceTimeZone: String? = nil) {
            self.domainId = domainId
            self.spaceNameTemplate = spaceNameTemplate
            self.spaceTargetAudienceId = spaceTargetAudienceId
            self.spaceTimeZone = spaceTimeZone
        }
    }
}
