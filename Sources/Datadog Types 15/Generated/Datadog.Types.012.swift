public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TestOptimizationFlakyTestsManagementPoliciesGetRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.TestOptimizationFlakyTestsManagementPoliciesGetRequestAttributes
        public let type: Datadog.TestOptimizationFlakyTestsManagementPoliciesGetRequestData.TypeValue

        public init(attributes: Datadog.TestOptimizationFlakyTestsManagementPoliciesGetRequestAttributes) {
            self.attributes = attributes
            self.type = .testOptimizationGetFlakyTestsManagementPoliciesRequest
        }

        private init(attributes: Datadog.TestOptimizationFlakyTestsManagementPoliciesGetRequestAttributes, type: Datadog.TestOptimizationFlakyTestsManagementPoliciesGetRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.TestOptimizationFlakyTestsManagementPoliciesGetRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TestOptimizationFlakyTestsManagementPoliciesGetRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case testOptimizationGetFlakyTestsManagementPoliciesRequest = "test_optimization_get_flaky_tests_management_policies_request"
    }
}
