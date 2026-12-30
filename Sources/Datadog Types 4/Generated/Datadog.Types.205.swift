public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueImpactErrorCounts: Hashable, Sendable, JSON.Coded {
        public var apm: Int64
        public var llmobs: Int64
        public var logs: Int64
        public var rum: Int64

        public init(apm: Int64, llmobs: Int64, logs: Int64, rum: Int64) {
            self.apm = apm
            self.llmobs = llmobs
            self.logs = logs
            self.rum = rum
        }
    }
}
