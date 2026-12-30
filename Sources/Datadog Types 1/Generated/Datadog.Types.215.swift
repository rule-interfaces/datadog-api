public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllocationExposureRolloutStep: Hashable, Sendable, JSON.Coded {
        public var allocationExposureScheduleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var exposureRatio: Double
        public var groupedStepIndex: Int64
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var isPauseRecord: Bool
        public var orderPosition: Int64
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var intervalMs: Int64?

        public init(
            allocationExposureScheduleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            exposureRatio: Double,
            groupedStepIndex: Int64,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            isPauseRecord: Bool,
            orderPosition: Int64,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            intervalMs: Int64? = nil
        ) {
            self.allocationExposureScheduleId = allocationExposureScheduleId
            self.createdAt = createdAt
            self.exposureRatio = exposureRatio
            self.groupedStepIndex = groupedStepIndex
            self.id = id
            self.isPauseRecord = isPauseRecord
            self.orderPosition = orderPosition
            self.updatedAt = updatedAt
            self.intervalMs = intervalMs
        }
    }
}
