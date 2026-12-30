import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsBrowserTestResultShortResult: Hashable, Sendable, JSON.Coded {
        public var device: Datadog.SyntheticsDevice?
        public var duration: Double?
        @Named("errorCount")
        public var errorCount: Int64?
        @Named("stepCountCompleted")
        public var stepCountCompleted: Int64?
        @Named("stepCountTotal")
        public var stepCountTotal: Int64?

        public init(device: Datadog.SyntheticsDevice? = nil, duration: Double? = nil, errorCount: Int64? = nil, stepCountCompleted: Int64? = nil, stepCountTotal: Int64? = nil) {
            self.device = device
            self.duration = duration
            self.errorCount = errorCount
            self.stepCountCompleted = stepCountCompleted
            self.stepCountTotal = stepCountTotal
        }
    }
}
