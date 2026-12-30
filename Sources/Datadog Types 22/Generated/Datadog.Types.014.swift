public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TestOptimizationFlakyTestsManagementPoliciesUpdateRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.TestOptimizationFlakyTestsManagementPoliciesUpdateRequestAttributes
        public let type: Datadog.TestOptimizationFlakyTestsManagementPoliciesUpdateRequestData.TypeValue

        public init(attributes: Datadog.TestOptimizationFlakyTestsManagementPoliciesUpdateRequestAttributes) {
            self.attributes = attributes
            self.type = .testOptimizationUpdateFlakyTestsManagementPoliciesRequest
        }

        private init(attributes: Datadog.TestOptimizationFlakyTestsManagementPoliciesUpdateRequestAttributes, type: Datadog.TestOptimizationFlakyTestsManagementPoliciesUpdateRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.TestOptimizationFlakyTestsManagementPoliciesUpdateRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TestOptimizationFlakyTestsManagementPoliciesUpdateRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case testOptimizationUpdateFlakyTestsManagementPoliciesRequest = "test_optimization_update_flaky_tests_management_policies_request"
    }
}
