public import Coder
public import Datadog_Types_1
public import Datadog_Types_3
public import Datadog_Types_6
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExposureScheduleRequest: Hashable, Sendable, JSON.Coded {
        public var rolloutOptions: Datadog.RolloutOptionsRequest
        public var rolloutSteps: [Datadog.ExposureRolloutStepRequest]
        public var absoluteStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var controlVariantId: String?
        public var controlVariantKey: String?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            rolloutOptions: Datadog.RolloutOptionsRequest,
            rolloutSteps: [Datadog.ExposureRolloutStepRequest],
            absoluteStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            controlVariantId: String? = nil,
            controlVariantKey: String? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.rolloutOptions = rolloutOptions
            self.rolloutSteps = rolloutSteps
            self.absoluteStartTime = absoluteStartTime
            self.controlVariantId = controlVariantId
            self.controlVariantKey = controlVariantKey
            self.id = id
        }
    }
}
