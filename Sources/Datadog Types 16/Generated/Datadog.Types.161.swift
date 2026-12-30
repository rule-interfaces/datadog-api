import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationSecurityPolicyData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.ApplicationSecurityPolicyData.TypeValue.policy)
        public let type: Datadog.ApplicationSecurityPolicyData.TypeValue
        public var attributes: Datadog.ApplicationSecurityPolicyAttributes?
        public var id: String?
        public var meta: Datadog.ApplicationSecurityPolicyMetadata?

        public init(attributes: Datadog.ApplicationSecurityPolicyAttributes? = nil, id: String? = nil, meta: Datadog.ApplicationSecurityPolicyMetadata? = nil) {
            self.attributes = attributes
            self.id = id
            self.meta = meta
            self.type = .policy
        }

        private init(type: Datadog.ApplicationSecurityPolicyData.TypeValue, attributes: Datadog.ApplicationSecurityPolicyAttributes?, id: String?, meta: Datadog.ApplicationSecurityPolicyMetadata?) {
            self.type = type
            self.attributes = attributes
            self.id = id
            self.meta = meta
        }
    }
}

extension Datadog.ApplicationSecurityPolicyData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ApplicationSecurityPolicyData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case policy
    }
}
