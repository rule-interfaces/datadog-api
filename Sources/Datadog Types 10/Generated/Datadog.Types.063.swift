public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateStatusPageEmailAccessPolicyRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CreateStatusPageEmailAccessPolicyRequestDataAttributes
        public let type: Datadog.CreateStatusPageEmailAccessPolicyRequestData.TypeValue

        public init(attributes: Datadog.CreateStatusPageEmailAccessPolicyRequestDataAttributes) {
            self.attributes = attributes
            self.type = .emailAccessPolicies
        }

        private init(attributes: Datadog.CreateStatusPageEmailAccessPolicyRequestDataAttributes, type: Datadog.CreateStatusPageEmailAccessPolicyRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.CreateStatusPageEmailAccessPolicyRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CreateStatusPageEmailAccessPolicyRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case emailAccessPolicies = "email_access_policies"
    }
}
