public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationSecurityPolicyUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ApplicationSecurityPolicyUpdateAttributes
        public let type: Datadog.ApplicationSecurityPolicyUpdateData.TypeValue

        public init(attributes: Datadog.ApplicationSecurityPolicyUpdateAttributes) {
            self.attributes = attributes
            self.type = .policy
        }

        private init(attributes: Datadog.ApplicationSecurityPolicyUpdateAttributes, type: Datadog.ApplicationSecurityPolicyUpdateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.ApplicationSecurityPolicyUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ApplicationSecurityPolicyUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case policy
    }
}
