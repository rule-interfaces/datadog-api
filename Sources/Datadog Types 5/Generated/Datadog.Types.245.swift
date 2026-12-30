public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineAmazonS3GenericBatchSettings: Hashable, Sendable, JSON.Coded {
        public var batchSize: Int64?
        public var timeoutSecs: Int64?

        public init(batchSize: Int64? = nil, timeoutSecs: Int64? = nil) {
            self.batchSize = batchSize
            self.timeoutSecs = timeoutSecs
        }
    }
}
