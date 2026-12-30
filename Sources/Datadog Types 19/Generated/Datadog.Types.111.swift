public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TestOptimizationFlakyTestsManagementPoliciesUpdateRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var repositoryId: String
        public var attemptToFix: Datadog.TestOptimizationFlakyTestsManagementPoliciesAttemptToFix?
        public var disabled: Datadog.TestOptimizationFlakyTestsManagementPoliciesDisabled?
        public var quarantined: Datadog.TestOptimizationFlakyTestsManagementPoliciesQuarantined?

        public init(
            repositoryId: String,
            attemptToFix: Datadog.TestOptimizationFlakyTestsManagementPoliciesAttemptToFix? = nil,
            disabled: Datadog.TestOptimizationFlakyTestsManagementPoliciesDisabled? = nil,
            quarantined: Datadog.TestOptimizationFlakyTestsManagementPoliciesQuarantined? = nil
        ) {
            self.repositoryId = repositoryId
            self.attemptToFix = attemptToFix
            self.disabled = disabled
            self.quarantined = quarantined
        }
    }
}
