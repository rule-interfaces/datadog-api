public import Coder
public import Datadog_Types_1
public import Datadog_Types_6
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllocationExposureSchedule: Hashable, Sendable, JSON.Coded {
        public var allocationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var guardrailTriggers: [Datadog.AllocationExposureGuardrailTrigger]
        public var rolloutOptions: Datadog.RolloutOptions
        public var rolloutSteps: [Datadog.AllocationExposureRolloutStep]
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var absoluteStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var controlVariantId: String?
        public var guardrailTriggeredAction: String?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            allocationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            guardrailTriggers: [Datadog.AllocationExposureGuardrailTrigger],
            rolloutOptions: Datadog.RolloutOptions,
            rolloutSteps: [Datadog.AllocationExposureRolloutStep],
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            absoluteStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            controlVariantId: String? = nil,
            guardrailTriggeredAction: String? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.allocationId = allocationId
            self.createdAt = createdAt
            self.guardrailTriggers = guardrailTriggers
            self.rolloutOptions = rolloutOptions
            self.rolloutSteps = rolloutSteps
            self.updatedAt = updatedAt
            self.absoluteStartTime = absoluteStartTime
            self.controlVariantId = controlVariantId
            self.guardrailTriggeredAction = guardrailTriggeredAction
            self.id = id
        }
    }
}
