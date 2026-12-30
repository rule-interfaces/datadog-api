public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationSecurityPolicyCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ApplicationSecurityPolicyCreateAttributes
        public let type: Datadog.ApplicationSecurityPolicyCreateData.TypeValue

        public init(attributes: Datadog.ApplicationSecurityPolicyCreateAttributes) {
            self.attributes = attributes
            self.type = .policy
        }

        private init(attributes: Datadog.ApplicationSecurityPolicyCreateAttributes, type: Datadog.ApplicationSecurityPolicyCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.ApplicationSecurityPolicyCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ApplicationSecurityPolicyCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case policy
    }
}
