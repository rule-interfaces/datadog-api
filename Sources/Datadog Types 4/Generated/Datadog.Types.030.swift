public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentGoogleMeetConfigurationPatchDataAttributesRequest: Hashable, Sendable, JSON.Coded {
        public var allowManualMeetingCreation: Bool?
        public var autoSummarize: Bool?

        public init(allowManualMeetingCreation: Bool? = nil, autoSummarize: Bool? = nil) {
            self.allowManualMeetingCreation = allowManualMeetingCreation
            self.autoSummarize = autoSummarize
        }
    }
}
