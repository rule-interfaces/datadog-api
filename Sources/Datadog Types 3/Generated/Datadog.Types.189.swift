public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExposureRolloutStepRequest: Hashable, Sendable, JSON.Coded {
        public var exposureRatio: Double
        public var groupedStepIndex: Int64
        public var isPauseRecord: Bool
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var intervalMs: Int64?

        public init(exposureRatio: Double, groupedStepIndex: Int64, isPauseRecord: Bool, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, intervalMs: Int64? = nil) {
            self.exposureRatio = exposureRatio
            self.groupedStepIndex = groupedStepIndex
            self.isPauseRecord = isPauseRecord
            self.id = id
            self.intervalMs = intervalMs
        }
    }
}
