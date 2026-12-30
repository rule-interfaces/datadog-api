public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TestOptimizationFlakyTestsManagementPoliciesDisabled: Hashable, Sendable, JSON.Coded {
        public var autoDisableRule: Datadog.TestOptimizationFlakyTestsManagementPoliciesAutoDisableRule?
        public var branchRule: Datadog.TestOptimizationFlakyTestsManagementPoliciesBranchRule?
        public var enabled: Bool?
        public var failureRateRule: Datadog.TestOptimizationFlakyTestsManagementPoliciesDisabledFailureRateRule?

        public init(
            autoDisableRule: Datadog.TestOptimizationFlakyTestsManagementPoliciesAutoDisableRule? = nil,
            branchRule: Datadog.TestOptimizationFlakyTestsManagementPoliciesBranchRule? = nil,
            enabled: Bool? = nil,
            failureRateRule: Datadog.TestOptimizationFlakyTestsManagementPoliciesDisabledFailureRateRule? = nil
        ) {
            self.autoDisableRule = autoDisableRule
            self.branchRule = branchRule
            self.enabled = enabled
            self.failureRateRule = failureRateRule
        }
    }
}
