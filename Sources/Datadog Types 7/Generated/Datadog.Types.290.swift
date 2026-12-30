import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringRuleHealthLogCount: Hashable, Sendable, JSON.Coded {
        @Named("coveredDate")
        public var coveredDate: String
        @Named("logCount")
        public var logCount: Int64

        public init(coveredDate: String, logCount: Int64) {
            self.coveredDate = coveredDate
            self.logCount = logCount
        }
    }
}
