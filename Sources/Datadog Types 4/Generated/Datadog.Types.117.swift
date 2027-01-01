public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentGoogleChatConfigurationDataAttributesResponse: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var domainId: String
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var spaceNameTemplate: String
        public var spaceTargetAudienceId: String
        public var spaceTimeZone: String

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            domainId: String,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            spaceNameTemplate: String,
            spaceTargetAudienceId: String,
            spaceTimeZone: String
        ) {
            self.createdAt = createdAt
            self.domainId = domainId
            self.modifiedAt = modifiedAt
            self.spaceNameTemplate = spaceNameTemplate
            self.spaceTargetAudienceId = spaceTargetAudienceId
            self.spaceTimeZone = spaceTimeZone
        }
    }
}
