public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlakyTestPipelineStats: Hashable, Sendable, JSON.Coded {
        public var failedPipelines: Int64?
        public var totalLostTimeMs: Int64?

        public init(failedPipelines: Int64? = nil, totalLostTimeMs: Int64? = nil) {
            self.failedPipelines = failedPipelines
            self.totalLostTimeMs = totalLostTimeMs
        }
    }
}
