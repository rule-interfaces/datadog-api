public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrunedTraceAttributes: Hashable, Sendable, JSON.Coded {
        public var isTruncated: Bool
        public var sizeBytes: Int32
        public var summarizedTrace: Datadog.SummarizedTrace

        public init(isTruncated: Bool, sizeBytes: Int32, summarizedTrace: Datadog.SummarizedTrace) {
            self.isTruncated = isTruncated
            self.sizeBytes = sizeBytes
            self.summarizedTrace = summarizedTrace
        }
    }
}
