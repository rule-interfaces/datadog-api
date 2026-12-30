public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllocationExposureGuardrailTrigger: Hashable, Sendable, JSON.Coded {
        public var allocationExposureScheduleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var flaggingVariantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var metricId: String
        public var triggeredAction: String
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            allocationExposureScheduleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            flaggingVariantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            metricId: String,
            triggeredAction: String,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.allocationExposureScheduleId = allocationExposureScheduleId
            self.createdAt = createdAt
            self.flaggingVariantId = flaggingVariantId
            self.id = id
            self.metricId = metricId
            self.triggeredAction = triggeredAction
            self.updatedAt = updatedAt
        }
    }
}
