public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TestOptimizationFlakyTestsManagementPoliciesQuarantined: Hashable, Sendable, JSON.Coded {
        public var autoQuarantineRule: Datadog.TestOptimizationFlakyTestsManagementPoliciesAutoQuarantineRule?
        public var branchRule: Datadog.TestOptimizationFlakyTestsManagementPoliciesBranchRule?
        public var enabled: Bool?
        public var failureRateRule: Datadog.TestOptimizationFlakyTestsManagementPoliciesQuarantinedFailureRateRule?

        public init(
            autoQuarantineRule: Datadog.TestOptimizationFlakyTestsManagementPoliciesAutoQuarantineRule? = nil,
            branchRule: Datadog.TestOptimizationFlakyTestsManagementPoliciesBranchRule? = nil,
            enabled: Bool? = nil,
            failureRateRule: Datadog.TestOptimizationFlakyTestsManagementPoliciesQuarantinedFailureRateRule? = nil
        ) {
            self.autoQuarantineRule = autoQuarantineRule
            self.branchRule = branchRule
            self.enabled = enabled
            self.failureRateRule = failureRateRule
        }
    }
}
