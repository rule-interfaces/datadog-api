public import Datadog_Types_1
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TestOptimizationFlakyTestsManagementPoliciesResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.TestOptimizationFlakyTestsManagementPoliciesData?

        public init(data: Datadog.TestOptimizationFlakyTestsManagementPoliciesData? = nil) {
            self.data = data
        }
    }
}
