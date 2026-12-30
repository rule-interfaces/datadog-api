public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentGoogleMeetConfigurationDataAttributesResponse: Hashable, Sendable, JSON.Coded {
        public var allowManualMeetingCreation: Bool
        public var autoSummarize: Bool
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(allowManualMeetingCreation: Bool, autoSummarize: Bool, modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.allowManualMeetingCreation = allowManualMeetingCreation
            self.autoSummarize = autoSummarize
            self.modifiedAt = modifiedAt
            self.createdAt = createdAt
        }
    }
}
