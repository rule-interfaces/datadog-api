public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TestOptimizationFlakyTestsManagementPoliciesQuarantinedFailureRateRule: Hashable, Sendable, JSON.Coded {
        public var branches: [String]?
        public var enabled: Bool?
        public var minRuns: Int64?
        public var threshold: Double?

        public init(branches: [String]? = nil, enabled: Bool? = nil, minRuns: Int64? = nil, threshold: Double? = nil) {
            self.branches = branches
            self.enabled = enabled
            self.minRuns = minRuns
            self.threshold = threshold
        }
    }
}
