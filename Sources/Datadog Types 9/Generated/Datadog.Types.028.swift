public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSManagedPolicyValidationRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AWSManagedPolicyValidationRequestAttributes
        public let type: Datadog.AWSManagedPolicyValidationRequestData.TypeValue

        public init(attributes: Datadog.AWSManagedPolicyValidationRequestAttributes) {
            self.attributes = attributes
            self.type = .managedPolicyValidation
        }

        private init(attributes: Datadog.AWSManagedPolicyValidationRequestAttributes, type: Datadog.AWSManagedPolicyValidationRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.AWSManagedPolicyValidationRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AWSManagedPolicyValidationRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case managedPolicyValidation = "managed_policy_validation"
    }
}
