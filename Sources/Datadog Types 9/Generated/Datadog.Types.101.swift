public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSManagedPolicyValidationResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AWSManagedPolicyValidationResponseAttributes
        public var id: String
        public let type: Datadog.AWSManagedPolicyValidationResponseData.TypeValue

        public init(attributes: Datadog.AWSManagedPolicyValidationResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .managedPolicyValidation
        }

        private init(attributes: Datadog.AWSManagedPolicyValidationResponseAttributes, id: String, type: Datadog.AWSManagedPolicyValidationResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.AWSManagedPolicyValidationResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AWSManagedPolicyValidationResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case managedPolicyValidation = "managed_policy_validation"
    }
}
