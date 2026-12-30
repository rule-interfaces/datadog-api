public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsPublicProtocolResponseDataAttributesExposureScheduleRolloutStepsItems: Hashable, Sendable, JSON.Coded {
        public var exposureRatio: Double?
        public var groupedStepIndex: Int64?
        public var intervalMs: Int64?
        public var isPauseRecord: Bool?
        public var orderPosition: Int64?

        public init(exposureRatio: Double? = nil, groupedStepIndex: Int64? = nil, intervalMs: Int64? = nil, isPauseRecord: Bool? = nil, orderPosition: Int64? = nil) {
            self.exposureRatio = exposureRatio
            self.groupedStepIndex = groupedStepIndex
            self.intervalMs = intervalMs
            self.isPauseRecord = isPauseRecord
            self.orderPosition = orderPosition
        }
    }
}
