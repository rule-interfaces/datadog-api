public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct FleetConfigPolicyV2ReconciliationSummary: Hashable, Sendable, JSON.Coded {
        public var countsPerStatus: [String: Int64]
        public var highLevelStatus: String
        public var jobId: String
        public var startTimeUnix: Int64
        public var endTimeUnix: Int64?

        public init(countsPerStatus: [String: Int64], highLevelStatus: String, jobId: String, startTimeUnix: Int64, endTimeUnix: Int64? = nil) {
            self.countsPerStatus = countsPerStatus
            self.highLevelStatus = highLevelStatus
            self.jobId = jobId
            self.startTimeUnix = startTimeUnix
            self.endTimeUnix = endTimeUnix
        }
    }
}
